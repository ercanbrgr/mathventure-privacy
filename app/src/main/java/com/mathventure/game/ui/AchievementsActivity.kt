package com.mathventure.game.ui

import android.os.Bundle
import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import android.widget.ImageView
import android.widget.ProgressBar
import android.widget.TextView
import androidx.appcompat.app.AppCompatActivity
import androidx.lifecycle.lifecycleScope
import androidx.recyclerview.widget.LinearLayoutManager
import androidx.recyclerview.widget.RecyclerView
import com.mathventure.game.R
import com.mathventure.game.data.GameDatabase
import com.mathventure.game.model.Achievement
import kotlinx.coroutines.launch

class AchievementsActivity : AppCompatActivity() {
    
    private lateinit var database: GameDatabase
    private lateinit var recyclerView: RecyclerView
    private lateinit var adapter: AchievementAdapter
    
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_achievements)
        
        database = GameDatabase.getDatabase(this)
        
        recyclerView = findViewById(R.id.recyclerViewAchievements)
        recyclerView.layoutManager = LinearLayoutManager(this)
        
        loadAchievements()
        
        findViewById<View>(R.id.btnBack).setOnClickListener {
            finish()
        }
    }
    
    private fun loadAchievements() {
        lifecycleScope.launch {
            database.achievementDao().getAllAchievements().collect { achievements ->
                adapter = AchievementAdapter(achievements)
                recyclerView.adapter = adapter
            }
        }
    }
}

class AchievementAdapter(private val achievements: List<Achievement>) :
    RecyclerView.Adapter<AchievementAdapter.ViewHolder>() {
    
    class ViewHolder(view: View) : RecyclerView.ViewHolder(view) {
        val ivIcon: ImageView = view.findViewById(R.id.ivAchievementIcon)
        val tvTitle: TextView = view.findViewById(R.id.tvAchievementTitle)
        val tvDescription: TextView = view.findViewById(R.id.tvAchievementDescription)
        val progressBar: ProgressBar = view.findViewById(R.id.progressBarAchievement)
        val tvProgress: TextView = view.findViewById(R.id.tvAchievementProgress)
    }
    
    override fun onCreateViewHolder(parent: ViewGroup, viewType: Int): ViewHolder {
        val view = LayoutInflater.from(parent.context)
            .inflate(R.layout.item_achievement, parent, false)
        return ViewHolder(view)
    }
    
    override fun onBindViewHolder(holder: ViewHolder, position: Int) {
        val achievement = achievements[position]
        
        holder.tvTitle.text = achievement.title
        holder.tvDescription.text = achievement.description
        holder.progressBar.max = achievement.requirement
        holder.progressBar.progress = achievement.progress
        holder.tvProgress.text = "${achievement.progress}/${achievement.requirement}"
        
        if (achievement.isUnlocked) {
            holder.itemView.alpha = 1.0f
            holder.ivIcon.setColorFilter(android.graphics.Color.parseColor("#FFD700"))
        } else {
            holder.itemView.alpha = 0.5f
            holder.ivIcon.setColorFilter(android.graphics.Color.GRAY)
        }
    }
    
    override fun getItemCount() = achievements.size
}
