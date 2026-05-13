### load


# ログ
    tellraw @a [{"text":"――――――――――― ","color":"gray"},{"text":"ひよこガトリング!","color":"gold"},{"text":" ―――――――――――","color":"gray"}]
    tellraw @a {"text":""}
    tellraw @a {"text":"　　　データパックを再読み込みしました"}
    tellraw @a {"text":"               ひよこガトリング!"}
    tellraw @a {"text":""}
    tellraw @a {"text":"　　　　  ゆるひラボ るび制作"}
    tellraw @a {"text":"――――――――――――――――――――――――――――――――――――――","color":"gray"}

# スコアボード
    scoreboard objectives add yrh.311.global dummy
    scoreboard objectives add yrh.311.sneaking custom:sneak_time
    scoreboard objectives add yrh.311.sneaktime dummy

# チーム
    team add yrh.311.chick
    team modify yrh.311.chick collisionRule never