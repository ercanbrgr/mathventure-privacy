package com.mathventure.game.utils

import com.mathventure.game.model.DifficultyLevel
import com.mathventure.game.model.MapNode
import com.mathventure.game.model.MapPath

object MapGenerator {
    
    fun generateMapNodes(): List<MapNode> {
        return listOf(
            MapNode(1, 0.2f, 0.8f, 5, DifficultyLevel.EASY, 3, 10, true, false),
            MapNode(2, 0.35f, 0.7f, 5, DifficultyLevel.EASY, 3, 15, false, false),
            MapNode(3, 0.5f, 0.75f, 6, DifficultyLevel.EASY, 3, 20, false, false),
            MapNode(4, 0.65f, 0.65f, 6, DifficultyLevel.MEDIUM, 4, 25, false, false),
            MapNode(5, 0.75f, 0.55f, 7, DifficultyLevel.MEDIUM, 4, 30, false, false),
            MapNode(6, 0.8f, 0.4f, 7, DifficultyLevel.MEDIUM, 4, 35, false, false),
            MapNode(7, 0.7f, 0.3f, 8, DifficultyLevel.MEDIUM, 5, 40, false, false),
            MapNode(8, 0.55f, 0.25f, 8, DifficultyLevel.HARD, 5, 50, false, false),
            MapNode(9, 0.4f, 0.3f, 9, DifficultyLevel.HARD, 5, 60, false, false),
            MapNode(10, 0.25f, 0.2f, 10, DifficultyLevel.HARD, 6, 75, false, false),
            MapNode(11, 0.15f, 0.35f, 10, DifficultyLevel.HARD, 6, 100, false, false),
            MapNode(12, 0.1f, 0.5f, 12, DifficultyLevel.HARD, 7, 150, false, false)
        )
    }
    
    fun generateMapPaths(): List<MapPath> {
        return listOf(
            MapPath(1, 2),
            MapPath(2, 3),
            MapPath(3, 4),
            MapPath(4, 5),
            MapPath(5, 6),
            MapPath(6, 7),
            MapPath(7, 8),
            MapPath(8, 9),
            MapPath(9, 10),
            MapPath(10, 11),
            MapPath(11, 12)
        )
    }
}
