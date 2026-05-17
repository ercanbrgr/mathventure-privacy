package com.mathventure.game.ui

import android.os.Bundle
import android.widget.Button
import android.widget.TextView
import androidx.appcompat.app.AppCompatActivity
import com.mathventure.game.R
import com.mathventure.game.utils.SoundManager

class MultiplayerActivity : AppCompatActivity() {
    
    private lateinit var soundManager: SoundManager
    
    private lateinit var tvStatus: TextView
    private lateinit var btnCreateRoom: Button
    private lateinit var btnJoinRoom: Button
    private lateinit var btnBack: Button
    
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_multiplayer)
        
        soundManager = SoundManager.getInstance(this)
        
        initViews()
        setupListeners()
    }
    
    private fun initViews() {
        tvStatus = findViewById(R.id.tvMultiplayerStatus)
        btnCreateRoom = findViewById(R.id.btnCreateRoom)
        btnJoinRoom = findViewById(R.id.btnJoinRoom)
        btnBack = findViewById(R.id.btnBack)
    }
    
    private fun setupListeners() {
        btnCreateRoom.setOnClickListener {
            soundManager.playSound(SoundManager.SOUND_CLICK)
            tvStatus.text = "Oda oluşturuluyor..."
        }
        
        btnJoinRoom.setOnClickListener {
            soundManager.playSound(SoundManager.SOUND_CLICK)
            tvStatus.text = "Oda aranıyor..."
        }
        
        btnBack.setOnClickListener {
            finish()
        }
    }
}
