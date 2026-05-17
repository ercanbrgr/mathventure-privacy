package com.mathventure.game.data

import androidx.room.Dao
import androidx.room.Insert
import androidx.room.OnConflictStrategy
import androidx.room.Query
import androidx.room.Update
import com.mathventure.game.model.Player
import kotlinx.coroutines.flow.Flow

@Dao
interface PlayerDao {
    @Query("SELECT * FROM players LIMIT 1")
    fun getPlayer(): Flow<Player?>
    
    @Query("SELECT * FROM players LIMIT 1")
    suspend fun getPlayerSync(): Player?
    
    @Insert(onConflict = OnConflictStrategy.REPLACE)
    suspend fun insertPlayer(player: Player): Long
    
    @Update
    suspend fun updatePlayer(player: Player)
    
    @Query("UPDATE players SET totalStars = totalStars + :stars, coins = coins + :coins WHERE id = :playerId")
    suspend fun addReward(playerId: Long, stars: Int, coins: Int)
}
