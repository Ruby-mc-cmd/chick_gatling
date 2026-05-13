### sys/player/has

# オフハンドリロード
    execute if items entity @s weapon.offhand #eggs run \
        function yrh.311:sys/player/reload/egg
    execute if items entity @s weapon.offhand lava_bucket run \
        function yrh.311:sys/player/reload/lava

# ひよこ回収
    execute if score @s yrh.311.sneaktime matches 5 rotated ~ 0 if entity @e[type=chicken,distance=..3,nbt=!{Age:0}] run \
        function yrh.311:sys/player/collect/

# 発射
    execute if entity @s[advancements={yrh.311:chick_gatling=true}] run \
        function yrh.311:sys/player/use/gatling

# スコアを加算
    scoreboard players add @s yrh.311.sneaktime 1

# 残弾表示
    execute store result score $count yrh.311.global run \
        data get entity @s SelectedItem.components.minecraft:custom_data.yrh.311.chick_list
    title @s actionbar [{text:"| "},{score:{name:"$count",objective:"yrh.311.global"},color:gold},{text:" |",color:white}]
