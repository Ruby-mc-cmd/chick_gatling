# 残弾数が300発だとやめる
    execute store result score $count yrh.311.global run \
        data get entity @s SelectedItem.components.minecraft:custom_data.yrh.311.chick_list
    execute if score $count yrh.311.global matches 300.. run \
        return fail

# アイテム変更用のエンティティを召喚
    summon armor_stand ~ ~ ~ {Tags:["yrh.311.ItemChange"],Small:true,Silent:true,Marker:true,attributes:[{id:"scale",base:0.6125}]}
    item replace entity @n[tag=yrh.311.ItemChange] armor.head from entity @s weapon.mainhand

# ひよこをリストに追加する
    execute if items entity @s weapon.offhand egg run \
        data modify entity @n[tag=yrh.311.ItemChange] equipment.head.components.minecraft:custom_data.yrh.311.chick_list append value {Age:-6000,variant:template,Tags:["yrh.311.ChickShot","yrh.311.Chickshooting"],Team:yrh.311.chick}
    execute if items entity @s weapon.offhand brown_egg run \
        data modify entity @n[tag=yrh.311.ItemChange] equipment.head.components.minecraft:custom_data.yrh.311.chick_list append value {Age:-6000,variant:warm,Tags:["yrh.311.ChickShot","yrh.311.Chickshooting"],Team:yrh.311.chick}
    execute if items entity @s weapon.offhand blue_egg run \
            data modify entity @n[tag=yrh.311.ItemChange] equipment.head.components.minecraft:custom_data.yrh.311.chick_list append value {Age:-6000,variant:cold,Tags:["yrh.311.ChickShot","yrh.311.Chickshooting"],Team:yrh.311.chick}


# アイテム変更用のエンティティを削除
    item replace entity @s weapon.mainhand from entity @n[tag=yrh.311.ItemChange] armor.head
    kill @e[tag=yrh.311.ItemChange]

# アイテム変更用のエンティティを召喚
    summon armor_stand ~ ~ ~ {Tags:["yrh.311.ItemChange"],Small:true,Silent:true,Marker:true,attributes:[{id:"scale",base:0.6125}]}
    item replace entity @n[tag=yrh.311.ItemChange] armor.head from entity @s weapon.offhand

# アイテムを減らす
    execute if data entity @n[tag=yrh.311.ItemChange] {equipment:{head:{count:1}}} run \
        item replace entity @n[tag=yrh.311.ItemChange] armor.head with air
    execute store result entity @n[tag=yrh.311.ItemChange] equipment.head.count int 0.9999999999 run \
        data get entity @n[tag=yrh.311.ItemChange] equipment.head.count 1

# アイテム変更用のエンティティを削除
    item replace entity @s weapon.offhand from entity @n[tag=yrh.311.ItemChange] armor.head
    kill @e[tag=yrh.311.ItemChange]

    playsound entity.item.pickup player @s ~ ~ ~ 0.2 0.2 0