### sys/player/chick


# 残弾数が300発だとやめる
    execute store result score $count yrh.311.global run \
        data get entity @n[tag=yrh.311.ItemChange] equipment.head.components.minecraft:custom_data.yrh.311.chick_list
    execute if score $count yrh.311.global matches 300.. run \
        return fail

# パーティクル
    particle minecraft:cloud ~ ~0.3 ~ 0 0 0 0 1 normal @a

# アイテムデータにひよこ情報を追加
    data modify storage yrh.311:global chick_tmp set from entity @s
    data remove storage yrh.311:global chick_tmp.Pos
    data modify storage yrh.311:global chick_tmp.Tags append value "yrh.311.ChickShot"
    data modify storage yrh.311:global chick_tmp.Tags append value "yrh.311.ChickShotting"
    data modify storage yrh.311:global chick_tmp.Team set value "yrh.311.chick"
    data modify entity @n[tag=yrh.311.ItemChange] equipment.head.components.minecraft:custom_data.yrh.311.chick_list append from storage yrh.311:global chick_tmp

# 消滅
    effect give @s invisibility infinite 0 true
    tp @s ~ -64 ~
    kill @s