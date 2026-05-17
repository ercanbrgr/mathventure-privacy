package com.mathventure.game.model

data class MapNode(
    val id: Int,
    val x: Float,
    val y: Float,
    val questionsCount: Int = 5,
    val difficulty: DifficultyLevel,
    val starReward: Int = 3,
    val coinReward: Int = 10,
    val isUnlocked: Boolean = false,
    val isCompleted: Boolean = false,
    val starsEarned: Int = 0
)

data class MapPath(
    val fromNode: Int,
    val toNode: Int
)
