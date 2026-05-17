package com.mathventure.game.ui

import android.content.Intent
import android.os.Bundle
import android.os.Handler
import android.os.Looper
import androidx.appcompat.app.AppCompatActivity
import androidx.lifecycle.lifecycleScope
import com.mathventure.game.R
import com.mathventure.game.data.GameDatabase
import com.mathventure.game.model.Achievement
import com.mathventure.game.model.AchievementTypes
import com.mathventure.game.model.Player
import com.mathventure.game.utils.PreferencesManager
import kotlinx.coroutines.launch

class SplashActivity : AppCompatActivity() {
    
    private lateinit var database: GameDatabase
    private lateinit var prefs: PreferencesManager
    
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_splash)
        
        database = GameDatabase.getDatabase(this)
        prefs = PreferencesManager.getInstance(this)
        
        lifecycleScope.launch {
            initializeGame()
            
            Handler(Looper.getMainLooper()).postDelayed({
                startActivity(Intent(this@SplashActivity, MainActivity::class.java))
                finish()
            }, 2000)
        }
    }
    
    private suspend fun initializeGame() {
        if (prefs.isFirstLaunch) {
            val player = Player(name = "Kahraman")
            val playerId = database.playerDao().insertPlayer(player)
            prefs.currentPlayerId = playerId
            
            initializeAchievements()
            
            prefs.isFirstLaunch = false
        }
    }
    
    private suspend fun initializeAchievements() {
        val achievements = listOf(
            Achievement(AchievementTypes.FIRST_QUESTION, "İlk Adım", "İlk soruyu çöz", 0, 1),
            Achievement(AchievementTypes.QUESTIONS_10, "Öğrenci", "10 soru çöz", 0, 10),
            Achievement(AchievementTypes.QUESTIONS_50, "Bilge", "50 soru çöz", 0, 50),
            Achievement(AchievementTypes.QUESTIONS_100, "Usta", "100 soru çöz", 0, 100),
            Achievement(AchievementTypes.PERFECT_LEVEL, "Mükemmel", "Bir seviyeyi tam puanla bitir", 0, 1),
            Achievement(AchievementTypes.LEVEL_5, "Maceraperest", "5. seviyeye ulaş", 0, 5),
            Achievement(AchievementTypes.LEVEL_10, "Kahraman", "10. seviyeye ulaş", 0, 10),
            Achievement(AchievementTypes.STARS_50, "Yıldız Toplayıcı", "50 yıldız topla", 0, 50),
            Achievement(AchievementTypes.STARS_100, "Yıldız Ustası", "100 yıldız topla", 0, 100),
            Achievement(AchievementTypes.COLLECTOR, "Koleksiyoncu", "1000 altın topla", 0, 1000)
        )
        
        database.achievementDao().insertAll(achievements)
    }
}
