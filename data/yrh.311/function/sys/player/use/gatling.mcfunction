# 進捗をリセット
    advancement revoke @s only yrh.311:chick_gatling

# 角度変える
    execute store result storage yrh.311:global recoil_x double 0.1 run \
        random value -3..3
    execute store result storage yrh.311:global recoil_y double 0.1 run \
        random value -3..3
    execute store result storage yrh.311:global recoil_a double 1 run \
        random value -2..2
    execute store result storage yrh.311:global recoil_b double 1 run \
        random value -2..2

    function yrh.311:sys/player/shot/recoil with storage yrh.311:global

    rotate @s ~ ~
