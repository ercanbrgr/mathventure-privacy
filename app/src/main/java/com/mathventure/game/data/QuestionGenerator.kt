package com.mathventure.game.data

import com.mathventure.game.model.DifficultyLevel
import com.mathventure.game.model.OperationType
import com.mathventure.game.model.Question
import kotlin.random.Random

class QuestionGenerator {
    
    fun generateQuestion(
        playerLevel: Int,
        difficulty: DifficultyLevel = DifficultyLevel.MEDIUM
    ): Question {
        val operations = getAvailableOperations(playerLevel)
        val operation = operations.random()
        
        return when (operation) {
            OperationType.ADDITION -> generateAddition(difficulty, playerLevel)
            OperationType.SUBTRACTION -> generateSubtraction(difficulty, playerLevel)
            OperationType.MULTIPLICATION -> generateMultiplication(difficulty, playerLevel)
            OperationType.DIVISION -> generateDivision(difficulty, playerLevel)
        }
    }
    
    private fun getAvailableOperations(level: Int): List<OperationType> {
        return when {
            level <= 3 -> listOf(OperationType.ADDITION, OperationType.SUBTRACTION)
            level <= 6 -> listOf(
                OperationType.ADDITION,
                OperationType.SUBTRACTION,
                OperationType.MULTIPLICATION
            )
            else -> OperationType.values().toList()
        }
    }
    
    private fun generateAddition(difficulty: DifficultyLevel, level: Int): Question {
        val (min, max) = getNumberRange(difficulty, level)
        val num1 = Random.nextInt(min, max)
        val num2 = Random.nextInt(min, max)
        val answer = num1 + num2
        
        return Question(
            num1 = num1,
            num2 = num2,
            operation = OperationType.ADDITION,
            correctAnswer = answer,
            options = generateOptions(answer),
            difficulty = difficulty
        )
    }
    
    private fun generateSubtraction(difficulty: DifficultyLevel, level: Int): Question {
        val (min, max) = getNumberRange(difficulty, level)
        var num1 = Random.nextInt(min, max)
        var num2 = Random.nextInt(min, max)
        
        if (num1 < num2) {
            val temp = num1
            num1 = num2
            num2 = temp
        }
        
        val answer = num1 - num2
        
        return Question(
            num1 = num1,
            num2 = num2,
            operation = OperationType.SUBTRACTION,
            correctAnswer = answer,
            options = generateOptions(answer),
            difficulty = difficulty
        )
    }
    
    private fun generateMultiplication(difficulty: DifficultyLevel, level: Int): Question {
        val (min, max) = when (difficulty) {
            DifficultyLevel.EASY -> Pair(2, 5)
            DifficultyLevel.MEDIUM -> Pair(2, 8)
            DifficultyLevel.HARD -> Pair(2, 12)
        }
        
        val num1 = Random.nextInt(min, max + 1)
        val num2 = Random.nextInt(min, max + 1)
        val answer = num1 * num2
        
        return Question(
            num1 = num1,
            num2 = num2,
            operation = OperationType.MULTIPLICATION,
            correctAnswer = answer,
            options = generateOptions(answer),
            difficulty = difficulty
        )
    }
    
    private fun generateDivision(difficulty: DifficultyLevel, level: Int): Question {
        val (min, max) = when (difficulty) {
            DifficultyLevel.EASY -> Pair(2, 5)
            DifficultyLevel.MEDIUM -> Pair(2, 8)
            DifficultyLevel.HARD -> Pair(2, 12)
        }
        
        val num2 = Random.nextInt(min, max + 1)
        val answer = Random.nextInt(1, 11)
        val num1 = num2 * answer
        
        return Question(
            num1 = num1,
            num2 = num2,
            operation = OperationType.DIVISION,
            correctAnswer = answer,
            options = generateOptions(answer),
            difficulty = difficulty
        )
    }
    
    private fun getNumberRange(difficulty: DifficultyLevel, level: Int): Pair<Int, Int> {
        return when (difficulty) {
            DifficultyLevel.EASY -> Pair(1, 10 + level * 2)
            DifficultyLevel.MEDIUM -> Pair(5, 20 + level * 3)
            DifficultyLevel.HARD -> Pair(10, 50 + level * 5)
        }
    }
    
    private fun generateOptions(correctAnswer: Int): List<Int> {
        val options = mutableSetOf(correctAnswer)
        
        while (options.size < 4) {
            val offset = Random.nextInt(-10, 11)
            val wrongAnswer = (correctAnswer + offset).coerceAtLeast(0)
            if (wrongAnswer != correctAnswer) {
                options.add(wrongAnswer)
            }
        }
        
        return options.shuffled()
    }
}
