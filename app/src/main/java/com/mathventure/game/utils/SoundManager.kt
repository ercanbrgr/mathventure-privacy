package com.mathventure.game.utils

import android.content.Context
import android.media.AudioAttributes
import android.media.MediaPlayer
import android.media.SoundPool

class SoundManager private constructor(private val context: Context) {
    
    private var mediaPlayer: MediaPlayer? = null
    private lateinit var soundPool: SoundPool
    private val soundMap = mutableMapOf<String, Int>()
    
    private var isMusicEnabled = true
    private var isSoundEnabled = true
    
    init {
        setupSoundPool()
    }
    
    private fun setupSoundPool() {
        val audioAttributes = AudioAttributes.Builder()
            .setUsage(AudioAttributes.USAGE_GAME)
            .setContentType(AudioAttributes.CONTENT_TYPE_SONIFICATION)
            .build()
            
        soundPool = SoundPool.Builder()
            .setMaxStreams(5)
            .setAudioAttributes(audioAttributes)
            .build()
    }
    
    fun playBackgroundMusic(resId: Int, loop: Boolean = true) {
        if (!isMusicEnabled) return
        
        stopBackgroundMusic()
        
        mediaPlayer = MediaPlayer.create(context, resId).apply {
            isLooping = loop
            setVolume(0.5f, 0.5f)
            start()
        }
    }
    
    fun stopBackgroundMusic() {
        mediaPlayer?.apply {
            if (isPlaying) stop()
            release()
        }
        mediaPlayer = null
    }
    
    fun pauseBackgroundMusic() {
        mediaPlayer?.pause()
    }
    
    fun resumeBackgroundMusic() {
        if (isMusicEnabled) {
            mediaPlayer?.start()
        }
    }
    
    fun loadSound(key: String, resId: Int) {
        val soundId = soundPool.load(context, resId, 1)
        soundMap[key] = soundId
    }
    
    fun playSound(key: String) {
        if (!isSoundEnabled) return
        
        soundMap[key]?.let { soundId ->
            soundPool.play(soundId, 1f, 1f, 1, 0, 1f)
        }
    }
    
    fun setMusicEnabled(enabled: Boolean) {
        isMusicEnabled = enabled
        if (!enabled) {
            pauseBackgroundMusic()
        } else {
            resumeBackgroundMusic()
        }
    }
    
    fun setSoundEnabled(enabled: Boolean) {
        isSoundEnabled = enabled
    }
    
    fun release() {
        stopBackgroundMusic()
        soundPool.release()
    }
    
    companion object {
        @Volatile
        private var INSTANCE: SoundManager? = null
        
        fun getInstance(context: Context): SoundManager {
            return INSTANCE ?: synchronized(this) {
                val instance = SoundManager(context.applicationContext)
                INSTANCE = instance
                instance
            }
        }
        
        const val SOUND_CLICK = "click"
        const val SOUND_CORRECT = "correct"
        const val SOUND_WRONG = "wrong"
        const val SOUND_STAR = "star"
        const val SOUND_COIN = "coin"
        const val SOUND_ACHIEVEMENT = "achievement"
    }
}
