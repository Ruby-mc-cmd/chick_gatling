scoreboard players set $strength hb.Motion -8000
execute if data entity @s SelectedItem.components.minecraft:custom_data.yrh.311.chick_list[] run \
    playsound entity.dragon_fireball.explode player @a ~ ~ ~ 0.4 1 0
execute rotated ~5 ~7 run function yrh.311:sys/player/shot/pickout
execute rotated ~-5 ~7 run function yrh.311:sys/player/shot/pickout
execute rotated ~8 ~ run function yrh.311:sys/player/shot/pickout
execute rotated ~ ~ run function yrh.311:sys/player/shot/pickout
execute rotated ~-8 ~ run function yrh.311:sys/player/shot/pickout
execute rotated ~5 ~-7 run function yrh.311:sys/player/shot/pickout
execute if data entity @s SelectedItem.components.minecraft:custom_data.yrh.311.chick_list[] run \
    function #p_motion:looking
execute rotated ~-5 ~-7 run function yrh.311:sys/player/shot/pickout