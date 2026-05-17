package com.mathventure.game.ui

import android.animation.ObjectAnimator
import android.os.Bundle
import android.os.CountDownTimer
import android.view.View
import android.widget.Button
import android.widget.ProgressBar
import android.widget.TextView
import androidx.appcompat.app.AlertDialog
import androidx.appcompat.app.AppCompatActivity
import androidx.lifecycle.lifecycleScope
import com.mathventure.game.R
import com.mathventure.game.data.GameDatabase
import com.mathventure.game.data.QuestionGenerator
import com.mathventure.game.model.MapNode
import com.mathventure.game.model.Question
import com.mathventure.game.utils.MapGenerator
import com.mathventure.game.utils.PreferencesManager
import com.mathventure.game.utils.SoundManager
import kotlinx.coroutines.launch

class QuestionActivity : AppCompatActivity() {
    
    private lateinit var database: GameDatabase
    private lateinit var prefs: PreferencesManager
    private lateinit var soundManager: SoundManager
    private lateinit var questionGenerator: QuestionGenerator
    
    private lateinit var tvQuestionNumber: TextView
    private lateinit var tvQuestion: TextView
    private lateinit var tvTimer: TextView
    private lateinit var progressBar: ProgressBar
    private lateinit var btnOption1: Button
    private lateinit var btnOption2: Button
    private lateinit var btnOption3: Button
    private lateinit var btnOption4: Button
    
    private var nodeId: Int = 0
    private var currentNode: MapNode? = null
    private var currentQuestionIndex = 0
    private var correctAnswers = 0
    private var currentQuestion: Question? = null
    private var timer: CountDownTimer? = null
    
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_question)
        
        database = GameDatabase.getDatabase(this)
        prefs = PreferencesManager.getInstance(this)
        soundManager = SoundManager.getInstance(this)
        questionGenerator = QuestionGenerator()
        
        nodeId = intent.getIntExtra("NODE_ID", 1)
        currentNode = MapGenerator.generateMapNodes().find { it.id == nodeId }
        
        initViews()
        loadNextQuestion()
    }
    
    private fun initViews() {
        tvQuestionNumber = findViewById(R.id.tvQuestionNumber)
        tvQuestion = findViewById(R.id.tvQuestion)
        tvTimer = findViewById(R.id.tvTimer)
        progressBar = findViewById(R.id.progressBar)
        btnOption1 = findViewById(R.id.btnOption1)
        btnOption2 = findViewById(R.id.btnOption2)
        btnOption3 = findViewById(R.id.btnOption3)
        btnOption4 = findViewById(R.id.btnOption4)
        
        btnOption1.setOnClickListener { checkAnswer(btnOption1) }
        btnOption2.setOnClickListener { checkAnswer(btnOption2) }
        btnOption3.setOnClickListener { checkAnswer(btnOption3) }
        btnOption4.setOnClickListener { checkAnswer(btnOption4) }
    }
    
    private fun loadNextQuestion() {
        currentNode?.let { node ->
            if (currentQuestionIndex >= node.questionsCount) {
                showResultDialog()
                return
            }
            
            currentQuestionIndex++
            tvQuestionNumber.text = "Soru $currentQuestionIndex/${node.questionsCount}"
            
            lifecycleScope.launch {
                val player = database.playerDao().getPlayerSync()
                player?.let {
                    currentQuestion = questionGenerator.generateQuestion(it.currentLevel, node.difficulty)
                    displayQuestion(currentQuestion!!)
                    startTimer()
                }
            }
        }
    }
    
    private fun displayQuestion(question: Question) {
        tvQuestion.text = question.getQuestionText()
        
        val buttons = listOf(btnOption1, btnOption2, btnOption3, btnOption4)
        buttons.forEachIndexed { index, button ->
            button.text = question.options[index].toString()
            button.isEnabled = true
            button.setBackgroundResource(R.drawable.btn_option_normal)
        }
    }
    
    private fun startTimer() {
        timer?.cancel()
        
        val totalTime = 30000L
        progressBar.max = 100
        progressBar.progress = 100
        
        timer = object : CountDownTimer(totalTime, 100) {
            override fun onTick(millisUntilFinished: Long) {
                val progress = (millisUntilFinished * 100 / totalTime).toInt()
                progressBar.progress = progress
                tvTimer.text = "${millisUntilFinished / 1000}s"
            }
            
            override fun onFinish() {
                tvTimer.text = "0s"
                showWrongAnswer()
                loadNextQuestion()
            }
        }.start()
    }
    
    private fun checkAnswer(button: Button) {
        timer?.cancel()
        
        val selectedAnswer = button.text.toString().toInt()
        val isCorrect = selectedAnswer == currentQuestion?.correctAnswer
        
        listOf(btnOption1, btnOption2, btnOption3, btnOption4).forEach { it.isEnabled = false }
        
        if (isCorrect) {
            button.setBackgroundResource(R.drawable.btn_option_correct)
            soundManager.playSound(SoundManager.SOUND_CORRECT)
            correctAnswers++
            
            animateButton(button)
        } else {
            button.setBackgroundResource(R.drawable.btn_option_wrong)
            soundManager.playSound(SoundManager.SOUND_WRONG)
            
            showCorrectAnswer()
        }
        
        button.postDelayed({ loadNextQuestion() }, 1500)
    }
    
    private fun showCorrectAnswer() {
        val buttons = listOf(btnOption1, btnOption2, btnOption3, btnOption4)
        buttons.forEach { button ->
            if (button.text.toString().toInt() == currentQuestion?.correctAnswer) {
                button.setBackgroundResource(R.drawable.btn_option_correct)
            }
        }
    }
    
    private fun showWrongAnswer() {
        soundManager.playSound(SoundManager.SOUND_WRONG)
    }
    
    private fun animateButton(button: Button) {
        val scaleX = ObjectAnimator.ofFloat(button, "scaleX", 1f, 1.2f, 1f)
        val scaleY = ObjectAnimator.ofFloat(button, "scaleY", 1f, 1.2f, 1f)
        scaleX.duration = 300
        scaleY.duration = 300
        scaleX.start()
        scaleY.start()
    }
    
    private fun showResultDialog() {
        currentNode?.let { node ->
            val starsEarned = calculateStars(correctAnswers, node.questionsCount)
            val coinsEarned = node.coinReward * starsEarned / 3
            
            lifecycleScope.launch {
                val player = database.playerDao().getPlayerSync()
                player?.let {
                    database.playerDao().addReward(it.id, starsEarned, coinsEarned)
                    
                    if (node.id > it.highestMapNode) {
                        it.highestMapNode = node.id
                        database.playerDao().updatePlayer(it)
                    }
                    
                    it.totalCorrectAnswers += correctAnswers
                    database.playerDao().updatePlayer(it)
                }
            }
            
            AlertDialog.Builder(this)
                .setTitle("Tebrikler!")
                .setMessage("Doğru Cevap: $correctAnswers/${node.questionsCount}\n⭐ $starsEarned Yıldız\n💰 $coinsEarned Altın")
                .setPositiveButton("Tamam") { _, _ ->
                    finish()
                }
                .setCancelable(false)
                .show()
        }
    }
    
    private fun calculateStars(correct: Int, total: Int): Int {
        val percentage = (correct.toFloat() / total) * 100
        return when {
            percentage >= 90 -> 3
            percentage >= 70 -> 2
            percentage >= 50 -> 1
            else -> 0
        }
    }
    
    override fun onDestroy() {
        super.onDestroy()
        timer?.cancel()
    }
}
