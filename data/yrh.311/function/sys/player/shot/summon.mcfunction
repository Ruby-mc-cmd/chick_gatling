### sys/shot/summon


# タグを付ける
    $execute anchored eyes rotated ~ 0 run summon chicken ^ ^-0.8 ^1.0 $(chick_tmp)

# 雪玉に乗っける
    execute as @n[tag=yrh.311.ChickShot] at @s run \
        summon snowball ~ ~ ~ {Tags:["yrh.311.Tmp"],Item:{id:barrier,components:{item_model:"yrh.311:air"}}}
    data modify entity @n[tag=yrh.311.Tmp] Owner set from entity @n[tag=yrh.311.ChickShot] UUID
    execute as @n[tag=yrh.311.ChickShot] at @s run \
        ride @s mount @n[tag=yrh.311.Tmp]

# モーション
    execute positioned 0.0 0.0 0.0 positioned ^ ^ ^5 summon marker run \
        function yrh.311:sys/player/shot/motion

# タグを消去
    tag @n[tag=yrh.311.ChickShot] remove yrh.311.ChickShot
    tag @n[tag=yrh.311.Tmp] remove yrh.311.Tmp
