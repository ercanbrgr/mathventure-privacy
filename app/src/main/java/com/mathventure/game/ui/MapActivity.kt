package com.mathventure.game.ui

import android.content.Intent
import android.os.Bundle
import android.widget.ImageButton
import android.widget.TextView
import androidx.appcompat.app.AppCompatActivity
import androidx.lifecycle.lifecycleScope
import com.mathventure.game.R
import com.mathventure.game.data.GameDatabase
import com.mathventure.game.model.Player
import com.mathventure.game.utils.MapGenerator
import com.mathventure.game.utils.PreferencesManager
import com.mathventure.game.utils.SoundManager
import kotlinx.coroutines.launch

class MapActivity : AppCompatActivity() {
    
    private lateinit var database: GameDatabase
    private lateinit var prefs: PreferencesManager
    private lateinit var soundManager: SoundManager
    private var currentPlayer: Player? = null
    
    private lateinit var mapView: MapView
    private lateinit var tvStars: TextView
    private lateinit var tvCoins: TextView
    private lateinit var btnBack: ImageButton
    
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_map)
        
        database = GameDatabase.getDatabase(this)
        prefs = PreferencesManager.getInstance(this)
        soundManager = SoundManager.getInstance(this)
        
        initViews()
        loadPlayerData()
    }
    
    private fun initViews() {
        mapView = findViewById(R.id.mapView)
        tvStars = findViewById(R.id.tvStars)
        tvCoins = findViewById(R.id.tvCoins)
        btnBack = findViewById(R.id.btnBack)
        
        btnBack.setOnClickListener {
            finish()
        }
        
        val nodes = MapGenerator.generateMapNodes()
        val paths = MapGenerator.generateMapPaths()
        
        mapView.setMapData(nodes, paths)
        mapView.setOnNodeClickListener { node ->
            if (node.isUnlocked) {
                soundManager.playSound(SoundManager.SOUND_CLICK)
                startQuestionActivity(node.id)
            }
        }
    }
    
    private fun loadPlayerData() {
        lifecycleScope.launch {
            currentPlayer = database.playerDao().getPlayerSync()
            currentPlayer?.let { player ->
                tvStars.text = "${player.totalStars}"
                tvCoins.text = "${player.coins}"
                
                mapView.updateUnlockedNodes(player.highestMapNode)
            }
        }
    }
    
    private fun startQuestionActivity(nodeId: Int) {
        val intent = Intent(this, QuestionActivity::class.java).apply {
            putExtra("NODE_ID", nodeId)
        }
        startActivity(intent)
    }
    
    override fun onResume() {
        super.onResume()
        loadPlayerData()
    }
}
