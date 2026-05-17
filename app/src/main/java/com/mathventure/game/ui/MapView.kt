package com.mathventure.game.ui

import android.content.Context
import android.graphics.Canvas
import android.graphics.Color
import android.graphics.Paint
import android.graphics.Path
import android.util.AttributeSet
import android.view.MotionEvent
import android.view.View
import com.mathventure.game.model.MapNode
import com.mathventure.game.model.MapPath

class MapView @JvmOverloads constructor(
    context: Context,
    attrs: AttributeSet? = null,
    defStyleAttr: Int = 0
) : View(context, attrs, defStyleAttr) {
    
    private var nodes = listOf<MapNode>()
    private var paths = listOf<MapPath>()
    private var onNodeClickListener: ((MapNode) -> Unit)? = null
    
    private val pathPaint = Paint().apply {
        color = Color.parseColor("#8B4513")
        strokeWidth = 8f
        style = Paint.Style.STROKE
        isAntiAlias = true
    }
    
    private val nodePaint = Paint().apply {
        color = Color.parseColor("#FFD700")
        style = Paint.Style.FILL
        isAntiAlias = true
    }
    
    private val nodeStrokePaint = Paint().apply {
        color = Color.parseColor("#FFA500")
        strokeWidth = 4f
        style = Paint.Style.STROKE
        isAntiAlias = true
    }
    
    private val lockedNodePaint = Paint().apply {
        color = Color.GRAY
        style = Paint.Style.FILL
        isAntiAlias = true
    }
    
    private val textPaint = Paint().apply {
        color = Color.WHITE
        textSize = 40f
        textAlign = Paint.Align.CENTER
        isAntiAlias = true
        isFakeBoldText = true
    }
    
    private val nodeRadius = 50f
    
    fun setMapData(nodes: List<MapNode>, paths: List<MapPath>) {
        this.nodes = nodes
        this.paths = paths
        invalidate()
    }
    
    fun setOnNodeClickListener(listener: (MapNode) -> Unit) {
        this.onNodeClickListener = listener
    }
    
    fun updateUnlockedNodes(highestNode: Int) {
        nodes = nodes.map { node ->
            if (node.id <= highestNode + 1) {
                node.copy(isUnlocked = true)
            } else {
                node
            }
        }
        invalidate()
    }
    
    override fun onDraw(canvas: Canvas) {
        super.onDraw(canvas)
        
        val viewWidth = width.toFloat()
        val viewHeight = height.toFloat()
        
        paths.forEach { path ->
            val fromNode = nodes.find { it.id == path.fromNode }
            val toNode = nodes.find { it.id == path.toNode }
            
            if (fromNode != null && toNode != null) {
                val startX = fromNode.x * viewWidth
                val startY = fromNode.y * viewHeight
                val endX = toNode.x * viewWidth
                val endY = toNode.y * viewHeight
                
                canvas.drawLine(startX, startY, endX, endY, pathPaint)
            }
        }
        
        nodes.forEach { node ->
            val x = node.x * viewWidth
            val y = node.y * viewHeight
            
            val fillPaint = if (node.isUnlocked) nodePaint else lockedNodePaint
            
            canvas.drawCircle(x, y, nodeRadius, fillPaint)
            canvas.drawCircle(x, y, nodeRadius, nodeStrokePaint)
            
            canvas.drawText(node.id.toString(), x, y + 15f, textPaint)
            
            if (node.isCompleted) {
                canvas.drawText("★", x, y - 60f, textPaint.apply { textSize = 50f })
                textPaint.textSize = 40f
            }
        }
    }
    
    override fun onTouchEvent(event: MotionEvent): Boolean {
        if (event.action == MotionEvent.ACTION_UP) {
            val touchX = event.x
            val touchY = event.y
            
            val viewWidth = width.toFloat()
            val viewHeight = height.toFloat()
            
            nodes.forEach { node ->
                val nodeX = node.x * viewWidth
                val nodeY = node.y * viewHeight
                
                val distance = Math.sqrt(
                    Math.pow((touchX - nodeX).toDouble(), 2.0) +
                    Math.pow((touchY - nodeY).toDouble(), 2.0)
                )
                
                if (distance <= nodeRadius) {
                    onNodeClickListener?.invoke(node)
                    return true
                }
            }
        }
        
        return super.onTouchEvent(event)
    }
}
