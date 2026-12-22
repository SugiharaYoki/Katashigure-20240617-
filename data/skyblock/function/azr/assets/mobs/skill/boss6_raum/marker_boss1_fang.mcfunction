# 沿用原有的贴地检测，第 23 tick 生成獠牙。
scoreboard players add @s rng1 1
execute at @s if block ~ ~-0.8 ~ air run tp @s ~ ~-0.8 ~
execute at @s if block ~ ~-0.1 ~ air run tp @s ~ ~-0.1 ~

# 提前 10 tick 预警，连续 4 tick 标亮实际落点，并在落点之间补出紫环。
execute if score @s rng1 matches 13..16 at @s run particle minecraft:dust{color:[0.84,0.38,1.0],scale:1.15} ~ ~0.5 ~ 0.12 0.035 0.12 0 2 force @a[tag=azrPlayer,distance=..100]
execute if score @s rng1 matches 13..16 if entity @s[tag=AzrRaum_fang_guide] at @s run function skyblock:azr/assets/mobs/skill/boss6_raum/boss1_fang_guide with entity @s data

execute if score @s rng1 matches 23 at @s run summon evoker_fangs ~ ~ ~ {Tags:["AzrRaum_boss1_attack"]}
execute if score @s rng1 matches 23.. run kill @s
