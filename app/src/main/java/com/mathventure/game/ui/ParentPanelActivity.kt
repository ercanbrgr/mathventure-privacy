package com.mathventure.game.ui

import android.os.Bundle
import android.widget.Button
import android.widget.EditText
import android.widget.TextView
import androidx.appcompat.app.AlertDialog
import androidx.appcompat.app.AppCompatActivity
import androidx.lifecycle.lifecycleScope
import com.mathventure.game.R
import com.mathventure.game.data.GameDatabase
import com.mathventure.game.utils.PreferencesManager
import kotlinx.coroutines.launch

class ParentPanelActivity : AppCompatActivity() {
    
    private lateinit var database: GameDatabase
    private lateinit var prefs: PreferencesManager
    
    private lateinit var tvTotalQuestions: TextView
    private lateinit var tvCorrectAnswers: TextView
    private lateinit var tvPlayTime: TextView
    private lateinit var tvCurrentLevel: TextView
    private lateinit var btnChangePin: Button
    private lateinit var btnResetProgress: Button
    private lateinit var btnBack: Button
    
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        
        database = GameDatabase.getDatabase(this)
        prefs = PreferencesManager.getInstance(this)
        
        if (!verifyParentPin()) {
            finish()
            return
        }
        
        setContentView(R.layout.activity_parent_panel)
        
        initViews()
        setupListeners()
        loadStatistics()
    }
    
    private fun verifyParentPin(): Boolean {
        val inputEditText = EditText(this)
        inputEditText.inputType = android.text.InputType.TYPE_CLASS_NUMBER or
                android.text.InputType.TYPE_NUMBER_VARIATION_PASSWORD
        
        var isVerified = false
        
        AlertDialog.Builder(this)
            .setTitle("Ebeveyn PIN")
            .setMessage("Devam etmek için PIN kodunu girin")
            .setView(inputEditText)
            .setPositiveButton("Tamam") { _, _ ->
                if (inputEditText.text.toString() == prefs.parentPinCode) {
                    isVerified = true
                } else {
                    finish()
                }
            }
            .setNegativeButton("İptal") { _, _ ->
                finish()
            }
            .setCancelable(false)
            .show()
        
        return isVerified
    }
    
    private fun initViews() {
        tvTotalQuestions = findViewById(R.id.tvTotalQuestions)
        tvCorrectAnswers = findViewById(R.id.tvCorrectAnswers)
        tvPlayTime = findViewById(R.id.tvPlayTime)
        tvCurrentLevel = findViewById(R.id.tvCurrentLevel)
        btnChangePin = findViewById(R.id.btnChangePin)
        btnResetProgress = findViewById(R.id.btnResetProgress)
        btnBack = findViewById(R.id.btnBack)
    }
    
    private fun setupListeners() {
        btnChangePin.setOnClickListener {
            showChangePinDialog()
        }
        
        btnResetProgress.setOnClickListener {
            showResetProgressDialog()
        }
        
        btnBack.setOnClickListener {
            finish()
        }
    }
    
    private fun loadStatistics() {
        lifecycleScope.launch {
            val player = database.playerDao().getPlayerSync()
            player?.let {
                tvTotalQuestions.text = "${it.totalCorrectAnswers}"
                tvCorrectAnswers.text = "${it.totalCorrectAnswers}"
                tvPlayTime.text = "${it.totalPlayTime / 60000} dakika"
                tvCurrentLevel.text = "Seviye ${it.currentLevel}"
            }
        }
    }
    
    private fun showChangePinDialog() {
        val inputEditText = EditText(this)
        inputEditText.inputType = android.text.InputType.TYPE_CLASS_NUMBER or
                android.text.InputType.TYPE_NUMBER_VARIATION_PASSWORD
        
        AlertDialog.Builder(this)
            .setTitle("Yeni PIN Kodu")
            .setMessage("4 haneli yeni PIN kodunu girin")
            .setView(inputEditText)
            .setPositiveButton("Kaydet") { _, _ ->
                val newPin = inputEditText.text.toString()
                if (newPin.length == 4) {
                    prefs.parentPinCode = newPin
                    AlertDialog.Builder(this)
                        .setMessage("PIN kodu güncellendi")
                        .setPositiveButton("Tamam", null)
                        .show()
                }
            }
            .setNegativeButton("İptal", null)
            .show()
    }
    
    private fun showResetProgressDialog() {
        AlertDialog.Builder(this)
            .setTitle("İlerlemeyi Sıfırla")
            .setMessage("Tüm ilerleme sıfırlanacak. Emin misiniz?")
            .setPositiveButton("Evet") { _, _ ->
                lifecycleScope.launch {
                    val player = database.playerDao().getPlayerSync()
                    player?.let {
                        it.currentLevel = 1
                        it.totalStars = 0
                        it.coins = 0
                        it.highestMapNode = 0
                        it.totalCorrectAnswers = 0
                        it.totalPlayTime = 0
                        database.playerDao().updatePlayer(it)
                        loadStatistics()
                    }
                }
            }
            .setNegativeButton("Hayır", null)
            .show()
    }
}
