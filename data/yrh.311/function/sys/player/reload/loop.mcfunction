data modify storage yrh.311:global list[0].Fire set value 3200s
data modify storage yrh.311:global copy_list append from storage yrh.311:global list[0]
data remove storage yrh.311:global list[0]
execute if data storage yrh.311:global list[0] run function yrh.311:sys/player/reload/loop