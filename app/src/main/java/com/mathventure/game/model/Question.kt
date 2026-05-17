package com.mathventure.game.model

enum class OperationType {
    ADDITION, SUBTRACTION, MULTIPLICATION, DIVISION
}

enum class DifficultyLevel {
    EASY, MEDIUM, HARD
}

data class Question(
    val num1: Int,
    val num2: Int,
    val operation: OperationType,
    val correctAnswer: Int,
    val options: List<Int>,
    val difficulty: DifficultyLevel
) {
    fun getQuestionText(): String {
        val symbol = when (operation) {
            OperationType.ADDITION -> "+"
            OperationType.SUBTRACTION -> "-"
            OperationType.MULTIPLICATION -> "×"
            OperationType.DIVISION -> "÷"
        }
        return "$num1 $symbol $num2 = ?"
    }
}
