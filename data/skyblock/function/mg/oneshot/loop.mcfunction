# 满弓箭首 tick 可能已飞出脚下 3 格。只接管参赛者射出的普通箭和光灵箭。
execute at @a[tag=OneShotGaming] as @e[type=#minecraft:arrows,tag=!OneShot,distance=..5] store success score @s rng1 on origin if entity @s[tag=OneShotGaming]
execute at @a[tag=OneShotGaming] run tag @e[type=#minecraft:arrows,tag=!OneShot,distance=..5,scores={rng1=1}] add OneShot

# 赛场对角线约 41 格。取一名参赛者作中心，每支箭只在首次落地时处理一次。
execute at @a[tag=OneShotGaming,limit=1] as @e[type=#minecraft:arrows,tag=OneShot,tag=!OneShotLanded,distance=..48] at @s if data entity @s {inGround:1b} run function skyblock:mg/oneshot/impact

execute as @a[tag=OneShotGaming,scores={DeathCountTemp=1..}] at @s run tag @s add OneShotLose
execute if entity @a[tag=OneShotGaming,tag=OneShotLose] run tag @a[tag=OneShotGaming,tag=!OneShotLose] add OneShotWin
execute as @r[tag=OneShotGaming] at @s unless entity @a[tag=OneShotGaming,distance=0.001..] run tag @s add OneShotWin
execute as @a[tag=OneShotWin] at @s run function skyblock:mg/oneshot/finish
execute unless entity @a[tag=OneShotInvite] run function skyblock:mg/oneshot/finish
execute if entity @a[tag=OneShotInvite,tag=OneShotGaming] unless entity @a[tag=OneShotAccept] run function skyblock:mg/oneshot/finish