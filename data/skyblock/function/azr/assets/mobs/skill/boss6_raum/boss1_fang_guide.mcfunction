# 每圈第一枚獠牙兼作预警定位点，记录生成时的半径和朝向。
$execute unless score @s rng1 matches 1.. run data merge entity @s {Tags:["AzrRaum_boss1_fang","AzrielMob_mob_marker","AzrRaum_boss1_attack","AzrRaum_fang_guide"],data:{radius:$(radius)}}
$execute unless score @s rng1 matches 1.. run return run tp @s ^ ^ ^$(radius) ~ 0

# 从第一枚獠牙退回原圆心，分 4 tick 交错补点，劳姆移动不影响已锁定的圈。
$execute if score @s rng1 matches 13 positioned ^ ^0.5 ^-$(radius) rotated ~0 0 run function skyblock:azr/assets/mobs/skill/boss6_raum/boss1_fang_smoke {radius:$(radius)}
$execute if score @s rng1 matches 14 positioned ^ ^0.5 ^-$(radius) rotated ~10 0 run function skyblock:azr/assets/mobs/skill/boss6_raum/boss1_fang_smoke {radius:$(radius)}
$execute if score @s rng1 matches 15 positioned ^ ^0.5 ^-$(radius) rotated ~5 0 run function skyblock:azr/assets/mobs/skill/boss6_raum/boss1_fang_smoke {radius:$(radius)}
$execute if score @s rng1 matches 16 positioned ^ ^0.5 ^-$(radius) rotated ~15 0 run function skyblock:azr/assets/mobs/skill/boss6_raum/boss1_fang_smoke {radius:$(radius)}
