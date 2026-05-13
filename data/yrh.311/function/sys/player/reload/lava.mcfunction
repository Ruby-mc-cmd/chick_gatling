# 残弾数が0発だとやめる
    execute store result score $count yrh.311.global run \
        data get entity @s SelectedItem.components.minecraft:custom_data.yrh.311.chick_list
    execute unless score $count yrh.311.global matches 1.. run \
        return fail

# アイテム変更用のエンティティを召喚
    summon armor_stand ~ ~ ~ {Tags:["yrh.311.ItemChange"],Small:true,Silent:true,Marker:true,attributes:[{id:"scale",base:0.6125}]}
    item replace entity @n[tag=yrh.311.ItemChange] armor.head from entity @s weapon.mainhand

# ひよこを燃えさせる
    data modify storage yrh.311:global list set from entity @n[tag=yrh.311.ItemChange] equipment.head.components.minecraft:custom_data.yrh.311.chick_list
    data remove storage yrh.311:global copy_list
    function yrh.311:sys/player/reload/loop
    data modify entity @n[tag=yrh.311.ItemChange] equipment.head.components.minecraft:custom_data.yrh.311.chick_list set from storage yrh.311:global copy_list

# アイテム変更用のエンティティを削除
    item replace entity @s weapon.mainhand from entity @n[tag=yrh.311.ItemChange] armor.head
    kill @e[tag=yrh.311.ItemChange]

#
item replace entity @s weapon.offhand with bucket
particle lava ~ ~ ~ 0 0 0 1 20 normal @a
playsound minecraft:block.lava.extinguish player @s ~ ~ ~ 0.8 0.4 0