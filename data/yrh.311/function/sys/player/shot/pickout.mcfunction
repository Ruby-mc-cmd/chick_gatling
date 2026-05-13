### sys/shot/pickout



# アイテムが違えば実行しない
    execute unless items entity @s weapon.mainhand *[custom_data~{"yrh":{"311":{"item":"chick_gatling"}}}] run \
        return fail

# 残弾がなければ実行しない
    execute unless data entity @s SelectedItem.components.minecraft:custom_data.yrh.311.chick_list[] run \
        return fail

# ひよこを出してデータをいじる
    data modify storage yrh.311:global chick_tmp set from entity @s SelectedItem.components.minecraft:custom_data.yrh.311.chick_list[0]
    function yrh.311:sys/player/shot/summon with storage yrh.311:global
    
# アイテム変更用のエンティティを召喚
    summon armor_stand ~ ~ ~ {Tags:["yrh.311.ItemChange"],Small:true,Silent:true,Marker:true,attributes:[{id:"scale",base:0.6125}]}
    item replace entity @n[tag=yrh.311.ItemChange] armor.head from entity @s weapon.mainhand

# ひよこをリストの先頭から削除する
    data remove entity @n[tag=yrh.311.ItemChange] equipment.head.components.minecraft:custom_data.yrh.311.chick_list[0]

# アイテム変更用のエンティティを削除
    item replace entity @s weapon.mainhand from entity @n[tag=yrh.311.ItemChange] armor.head
    kill @e[tag=yrh.311.ItemChange]

# 効果音
    playsound entity.baby_chicken.hurt player @a ~ ~ ~ 2 1 0