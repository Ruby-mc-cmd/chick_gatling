### sys/player/collect


# パーティクル
    execute positioned ~ ~0.1 ~ run \
        function yrh.311:sys/particle/cyl

# 効果音
    playsound minecraft:item.bundle.drop_contents player @a ~ ~ ~ 0.2 1.8 0

# アイテム変更用のエンティティを召喚
    summon armor_stand ~ ~ ~ {Tags:["yrh.311.ItemChange"],Small:true,Silent:true,Marker:true,attributes:[{id:"scale",base:0.6125}]}
    item replace entity @n[tag=yrh.311.ItemChange] armor.head from entity @s weapon.mainhand

# 収納されるひよことして実行
    execute as @e[type=chicken,distance=..3,nbt=!{Age:0}] at @s run \
        function yrh.311:sys/player/collect/chick

# アイテム変更用のエンティティを削除
    item replace entity @s weapon.mainhand from entity @n[tag=yrh.311.ItemChange] armor.head
    kill @e[tag=yrh.311.ItemChange]

