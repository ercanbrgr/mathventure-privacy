package com.mathventure.game.ui

import android.content.Intent
import android.os.Bundle
import android.widget.Button
import android.widget.ImageButton
import android.widget.TextView
import androidx.appcompat.app.AppCompatActivity
import androidx.lifecycle.lifecycleScope
import com.mathventure.game.R
import com.mathventure.game.data.GameDatabase
import com.mathventure.game.model.Player
import com.mathventure.game.utils.PreferencesManager
import com.mathventure.game.utils.SoundManager
import kotlinx.coroutines.launch

class MainActivity : AppCompatActivity() {
    
    private lateinit var database: GameDatabase
    private lateinit var prefs: PreferencesManager
    private lateinit var soundManager: SoundManager
    private var currentPlayer: Player? = null
    
    private lateinit var tvPlayerName: TextView
    private lateinit var tvLevel: TextView
    private lateinit var tvStars: TextView
    private lateinit var tvCoins: TextView
    private lateinit var btnPlay: Button
    private lateinit var btnCustomize: Button
    private lateinit var btnAchievements: Button
    private lateinit var btnMultiplayer: Button
    private lateinit var btnParent: ImageButton
    private lateinit var btnSettings: ImageButton
    
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_main)
        
        database = GameDatabase.getDatabase(this)
        prefs = PreferencesManager.getInstance(this)
        soundManager = SoundManager.getInstance(this)
        
        initViews()
        setupListeners()
        loadPlayerData()
    }
    
    private fun initViews() {
        tvPlayerName = findViewById(R.id.tvPlayerName)
        tvLevel = findViewById(R.id.tvLevel)
        tvStars = findViewById(R.id.tvStars)
        tvCoins = findViewById(R.id.tvCoins)
        btnPlay = findViewById(R.id.btnPlay)
        btnCustomize = findViewById(R.id.btnCustomize)
        btnAchievements = findViewById(R.id.btnAchievements)
        btnMultiplayer = findViewById(R.id.btnMultiplayer)
        btnParent = findViewById(R.id.btnParent)
        btnSettings = findViewById(R.id.btnSettings)
    }
    
    private fun setupListeners() {
        btnPlay.setOnClickListener {
            soundManager.playSound(SoundManager.SOUND_CLICK)
            startActivity(Intent(this, MapActivity::class.java))
        }
        
        btnCustomize.setOnClickListener {
            soundManager.playSound(SoundManager.SOUND_CLICK)
            startActivity(Intent(this, AvatarCustomizeActivity::class.java))
        }
        
        btnAchievements.setOnClickListener {
            soundManager.playSound(SoundManager.SOUND_CLICK)
            startActivity(Intent(this, AchievementsActivity::class.java))
        }
        
        btnMultiplayer.setOnClickListener {
            soundManager.playSound(SoundManager.SOUND_CLICK)
            startActivity(Intent(this, MultiplayerActivity::class.java))
        }
        
        btnParent.setOnClickListener {
            soundManager.playSound(SoundManager.SOUND_CLICK)
            startActivity(Intent(this, ParentPanelActivity::class.java))
        }
    }
    
    private fun loadPlayerData() {
        lifecycleScope.launch {
            database.playerDao().getPlayer().collect { player ->
                player?.let {
                    currentPlayer = it
                    updateUI(it)
                }
            }
        }
    }
    
    private fun updateUI(player: Player) {
        tvPlayerName.text = player.name
        tvLevel.text = "Seviye ${player.currentLevel}"
        tvStars.text = "${player.totalStars}"
        tvCoins.text = "${player.coins}"
    }
    
    override fun onResume() {
        super.onResume()
        loadPlayerData()
    }
}
