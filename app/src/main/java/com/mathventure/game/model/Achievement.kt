package com.mathventure.game.model

import androidx.room.Entity
import androidx.room.PrimaryKey

@Entity(tableName = "achievements")
data class Achievement(
    @PrimaryKey
    val id: String,
    val title: String,
    val description: String,
    val iconResId: Int = 0,
    val requirement: Int,
    var progress: Int = 0,
    var isUnlocked: Boolean = false,
    var unlockedAt: Long? = null
)

object AchievementTypes {
    const val FIRST_QUESTION = "first_question"
    const val QUESTIONS_10 = "questions_10"
    const val QUESTIONS_50 = "questions_50"
    const val QUESTIONS_100 = "questions_100"
    const val PERFECT_LEVEL = "perfect_level"
    const val LEVEL_5 = "level_5"
    const val LEVEL_10 = "level_10"
    const val STARS_50 = "stars_50"
    const val STARS_100 = "stars_100"
    const val COLLECTOR = "collector"
}
