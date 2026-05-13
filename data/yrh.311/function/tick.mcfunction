### tick

# ひよこガトリングをメインハンドに持っているとき
    execute as @a at @s if items entity @s weapon.mainhand *[custom_data~{"yrh":{"311":{"item":"chick_gatling"}}}] run \
        function yrh.311:sys/player/has

# ヒット判定
    execute as @e[type=!chicken] at @s on attacker if entity @s[type=chicken] run \
        function yrh.311:sys/player/hit/damage

# スニーク時間計測
    scoreboard players reset @a[scores={yrh.311.sneaking=0}] yrh.311.sneaktime
    scoreboard players set @a yrh.311.sneaking 0

# 地面処理
execute as @e[tag=yrh.311.ChickShotting] unless data entity @s Passengers at @s run \
    function yrh.311:sys/player/hit/