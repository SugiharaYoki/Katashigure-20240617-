# 消费本次死亡，避免强制死亡与死亡计数在同一 tick 重复结算。
scoreboard players set @s Azr_isDead 0

#玩家在死亡或真实死亡后（两个入口）会执行此函数

# 中途加入后，可能在结局控制器下次更新前就死亡。
execute if score stage Azr_system matches 901 if entity @s[tag=!AZR_fakeDeath] run scoreboard players set @s Azr_forceDeath 1

#真实死亡
execute unless items entity @s container.* *[custom_data~{revival_star:1b}] run scoreboard players set @s[tag=!AZR_fakeDeath] Azr_forceDeath 1
execute if entity @s[tag=azr_OneLifeOnly] run scoreboard players set @s[tag=!AZR_fakeDeath] Azr_forceDeath 1

#使用下界命星复活
execute if entity @s[tag=AZR_fakeDeath] run function skyblock:azr/system/player/revive
execute unless score @s Azr_forceDeath matches 1.. if items entity @s[tag=!AZR_fakeDeath] container.* *[custom_data~{revival_star:1b}] run function skyblock:azr/system/player/revive
#死亡后退出游戏
    #输出
    execute if score @s Azr_forceDeath matches 1 run tellraw @a[tag=azrShowDialog,distance=..10000] [{selector:"@s",color:"white"},{text:" 的灵魂不幸碎裂！",color:"dark_red"}]
    
execute if score @s Azr_forceDeath matches 1 run function skyblock:azr/lifecycle/endgame/quit_game
tag @s remove AZR_fakeDeath
#当局一次性提示
tag @s remove azr_system_sub_weapons_shovel_notice