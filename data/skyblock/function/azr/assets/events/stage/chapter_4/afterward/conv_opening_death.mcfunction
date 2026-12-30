scoreboard players add @s rng1 1

execute if score @s rng1 matches 2..200 as @n[tag=AzrielNPC_mersenne] at @s run tp @s ~ ~ ~ facing entity @p[tag=azrPlayer] eyes
execute if score @s rng1 matches 2..200 as @n[tag=AzrielNPC_marinus] at @s run tp @s ~ ~ ~ facing entity @p[tag=azrPlayer] eyes

execute if score @s rng1 matches 2 at @n[tag=AzrielNPC_mersenne] run playsound minecraft:entity.villager.ambient master @a ~ ~ ~ 2 0.812
execute if score @s rng1 matches 2 run tellraw @a[tag=azrShowDialog] [{text:"默尔森：",color:"green",bold:1b},{bold: false,text:"\n“爱理莎小姐，就是这里了。”",color:"white"}]

execute if score @s rng1 matches 2 run tag @n[tag=AzrielNPC_marinus,type=villager] add azr_shop_open

execute if score @s rng1 matches 15 run tellraw @a[tag=azrShowDialog] [{text:"你：",color:"aqua",bold:1b},{bold:false,text:"\n“从这里……就能离开地狱，对吧。”",color:"white"}]

execute if score @s rng1 matches 28 at @n[tag=AzrielNPC_mersenne] run playsound minecraft:entity.villager.ambient master @a ~ ~ ~ 2 0.812
execute if score @s rng1 matches 28 run tellraw @a[tag=azrShowDialog] [{text:"默尔森：",color:"green",bold:1b},{bold: false,text:"\n“爱理莎小姐可以顺着魔力潮汐往上先行。现在车间博物馆还是个隐患，我和马林努斯想要将这里封印起来。”",color:"white"}]

execute if score @s rng1 matches ..500 if entity @a[tag=azrPlayer,x=-79782,y=19,z=-205,dx=10,dy=8,dz=10] run scoreboard players set @s rng1 501

execute if score @s rng1 matches 502 run forceload add -79853 -264
execute if score @s rng1 matches 502 positioned -79821 41 -224 run function skyblock:azr/assets/mobs/hoglin
execute if score @s rng1 matches 502 positioned -79821 41 -224 run function skyblock:azr/assets/mobs/hoglin_small
execute if score @s rng1 matches 502 positioned -79821 41 -224 run function skyblock:azr/assets/mobs/hoglin_small
execute if score @s rng1 matches 502 positioned -79821 41 -224 run function skyblock:azr/assets/mobs/hoglin_small
execute if score @s rng1 matches 502 positioned -79821 41 -224 run function skyblock:azr/assets/mobs/magma_cube_mini
execute if score @s rng1 matches 502 positioned -79821 41 -224 run function skyblock:azr/assets/mobs/magma_cube_mini
execute if score @s rng1 matches 502 positioned -79821 41 -224 run function skyblock:azr/assets/mobs/magma_cube_mini
execute if score @s rng1 matches 502 positioned -79821 41 -224 run function skyblock:azr/assets/mobs/magma_cube_mini
execute if score @s rng1 matches 502 positioned -79831 48 -245 run function skyblock:azr/assets/mobs/magma_cube_mini
execute if score @s rng1 matches 502 positioned -79831 48 -245 run function skyblock:azr/assets/mobs/magma_cube_mini
execute if score @s rng1 matches 502 positioned -79831 48 -245 run function skyblock:azr/assets/mobs/magma_cube_mini
execute if score @s rng1 matches 502 positioned -79853 50 -264 run function skyblock:azr/assets/mobs/creeper
execute if score @s rng1 matches 502 run forceload remove -79853 -264

execute if score @s rng1 matches 502 run scoreboard players set stage Azr_system 301



























