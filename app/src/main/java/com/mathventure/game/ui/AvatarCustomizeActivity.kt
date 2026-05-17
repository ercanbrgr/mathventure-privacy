package com.mathventure.game.ui

import android.os.Bundle
import android.widget.Button
import android.widget.ImageButton
import android.widget.ImageView
import android.widget.TextView
import androidx.appcompat.app.AppCompatActivity
import androidx.lifecycle.lifecycleScope
import com.mathventure.game.R
import com.mathventure.game.data.GameDatabase
import com.mathventure.game.model.Player
import com.mathventure.game.utils.PreferencesManager
import com.mathventure.game.utils.SoundManager
import kotlinx.coroutines.launch

class AvatarCustomizeActivity : AppCompatActivity() {
    
    private lateinit var database: GameDatabase
    private lateinit var prefs: PreferencesManager
    private lateinit var soundManager: SoundManager
    private var currentPlayer: Player? = null
    
    private lateinit var ivAvatar: ImageView
    private lateinit var tvCoins: TextView
    private lateinit var btnPrevSkin: ImageButton
    private lateinit var btnNextSkin: ImageButton
    private lateinit var btnPrevHat: ImageButton
    private lateinit var btnNextHat: ImageButton
    private lateinit var btnPrevAccessory: ImageButton
    private lateinit var btnNextAccessory: ImageButton
    private lateinit var btnSave: Button
    private lateinit var btnBack: Button
    
    private var selectedSkin = 0
    private var selectedHat = 0
    private var selectedAccessory = 0
    
    private val skinCount = 6
    private val hatCount = 5
    private val accessoryCount = 5
    
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_avatar_customize)
        
        database = GameDatabase.getDatabase(this)
        prefs = PreferencesManager.getInstance(this)
        soundManager = SoundManager.getInstance(this)
        
        initViews()
        setupListeners()
        loadPlayerData()
    }
    
    private fun initViews() {
        ivAvatar = findViewById(R.id.ivAvatar)
        tvCoins = findViewById(R.id.tvCoins)
        btnPrevSkin = findViewById(R.id.btnPrevSkin)
        btnNextSkin = findViewById(R.id.btnNextSkin)
        btnPrevHat = findViewById(R.id.btnPrevHat)
        btnNextHat = findViewById(R.id.btnNextHat)
        btnPrevAccessory = findViewById(R.id.btnPrevAccessory)
        btnNextAccessory = findViewById(R.id.btnNextAccessory)
        btnSave = findViewById(R.id.btnSave)
        btnBack = findViewById(R.id.btnBack)
    }
    
    private fun setupListeners() {
        btnPrevSkin.setOnClickListener {
            soundManager.playSound(SoundManager.SOUND_CLICK)
            selectedSkin = (selectedSkin - 1 + skinCount) % skinCount
            updateAvatarPreview()
        }
        
        btnNextSkin.setOnClickListener {
            soundManager.playSound(SoundManager.SOUND_CLICK)
            selectedSkin = (selectedSkin + 1) % skinCount
            updateAvatarPreview()
        }
        
        btnPrevHat.setOnClickListener {
            soundManager.playSound(SoundManager.SOUND_CLICK)
            selectedHat = (selectedHat - 1 + hatCount) % hatCount
            updateAvatarPreview()
        }
        
        btnNextHat.setOnClickListener {
            soundManager.playSound(SoundManager.SOUND_CLICK)
            selectedHat = (selectedHat + 1) % hatCount
            updateAvatarPreview()
        }
        
        btnPrevAccessory.setOnClickListener {
            soundManager.playSound(SoundManager.SOUND_CLICK)
            selectedAccessory = (selectedAccessory - 1 + accessoryCount) % accessoryCount
            updateAvatarPreview()
        }
        
        btnNextAccessory.setOnClickListener {
            soundManager.playSound(SoundManager.SOUND_CLICK)
            selectedAccessory = (selectedAccessory + 1) % accessoryCount
            updateAvatarPreview()
        }
        
        btnSave.setOnClickListener {
            saveAvatarCustomization()
        }
        
        btnBack.setOnClickListener {
            finish()
        }
    }
    
    private fun loadPlayerData() {
        lifecycleScope.launch {
            currentPlayer = database.playerDao().getPlayerSync()
            currentPlayer?.let { player ->
                selectedSkin = player.avatarSkin
                selectedHat = player.avatarHat
                selectedAccessory = player.avatarAccessory
                tvCoins.text = "${player.coins}"
                updateAvatarPreview()
            }
        }
    }
    
    private fun updateAvatarPreview() {
        val avatarResources = arrayOf(
            R.drawable.avatar_skin_0,
            R.drawable.avatar_skin_1,
            R.drawable.avatar_skin_2,
            R.drawable.avatar_skin_3,
            R.drawable.avatar_skin_4,
            R.drawable.avatar_skin_5
        )
        
        ivAvatar.setImageResource(avatarResources[selectedSkin])
    }
    
    private fun saveAvatarCustomization() {
        lifecycleScope.launch {
            currentPlayer?.let { player ->
                player.avatarSkin = selectedSkin
                player.avatarHat = selectedHat
                player.avatarAccessory = selectedAccessory
                database.playerDao().updatePlayer(player)
                
                soundManager.playSound(SoundManager.SOUND_COIN)
                finish()
            }
        }
    }
}
