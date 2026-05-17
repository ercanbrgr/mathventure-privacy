package com.mathventure.game.model

import androidx.room.Entity
import androidx.room.PrimaryKey

@Entity(tableName = "players")
data class Player(
    @PrimaryKey(autoGenerate = true)
    val id: Long = 0,
    var name: String = "Kahraman",
    var currentLevel: Int = 1,
    var totalStars: Int = 0,
    var coins: Int = 0,
    var avatarSkin: Int = 0,
    var avatarHat: Int = 0,
    var avatarAccessory: Int = 0,
    var highestMapNode: Int = 0,
    var totalCorrectAnswers: Int = 0,
    var totalPlayTime: Long = 0,
    var createdAt: Long = System.currentTimeMillis()
)
