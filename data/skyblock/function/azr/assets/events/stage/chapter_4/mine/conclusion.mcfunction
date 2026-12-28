scoreboard players add @s rng1 1

#玩家/你：azrPlayer aqua
#安德拉伦恩：AzrielNPC_andralune light_purple
#安德拉伦恩的语音：playsound minecraft:entity.illusioner.ambient hostile @a ~ ~ ~ 3 0.6
#默尔森：AzrielNPC_mersenne green
#默尔森的语音：playsound minecraft:entity.villager.ambient master @a ~ ~ ~ 2 0.812
#马林努斯：AzrielNPC_marinus green 
#马林努斯的语音：playsound minecraft:entity.villager.ambient master @a ~ ~ ~ 2 0.8

#少于等于15个汉字的句子：rng1+13
#多于15个汉字、少于30个汉字的句子：rng1+17
#多于30个汉字的句子：rng1+21

tag @s remove ch4_conclusion_conversation_speedup
execute if entity @a[tag=azrPlayer,x=-79605,y=19,z=-439,dx=250,dy=20,dz=250] unless entity @a[tag=azrPlayer,x=-79605,y=-10,z=-439,dx=250,dy=24,dz=250] run tag @s add ch4_conclusion_conversation_speedup

execute if score @s rng1 matches 12..100 as @n[tag=AzrielNPC_andralune] at @s run effect clear @s invisibility
execute if score @s rng1 matches 12 as @n[tag=AzrielNPC_andralune] at @s run data modify entity @n[tag=AzrielNPC_andralune] NoAI set value 1b
execute if score @s rng1 matches 12 run tp @n[tag=AzrielNPC_andralune] ~ ~ ~ facing entity @p[tag=azrPlayer]
execute if score @s rng1 matches 12 at @n[tag=AzrielNPC_andralune] run playsound minecraft:entity.illusioner.ambient hostile @a ~ ~ ~ 3 0.6
execute if score @s rng1 matches 12 run tellraw @a[tag=azrShowDialog] [{text:"安德拉伦恩：",color:"#7d5fff",bold:1b},{bold: false,text:"\n“我们的战斗告一段落了。”",color:"white"}]

execute if score @s rng1 matches 25 run tellraw @a[tag=azrShowDialog] [{text:"你：",color:"aqua",bold:1b},{bold: false,text:"\n“所以……我们干掉了一个魔神？”",color:"white"}]

execute if score @s rng1 matches 38 at @n[tag=AzrielNPC_mersenne] run playsound minecraft:entity.villager.ambient master @a ~ ~ ~ 2 0.812
execute if score @s rng1 matches 38 run tellraw @a[tag=azrShowDialog] [{text:"默尔森：",color:"green",bold:1b},{bold: false,text:"\n“幸亏我找到了对付魔神的手段。要是亚米的权能更强一些，怕是我们就不会赢得如此轻松了。”",color:"white"}]
execute if score @s[tag=ch4_conclusion_conversation_speedup] rng1 matches 38 run scoreboard players set @s rng1 58

execute if score @s rng1 matches 30 run tp @n[tag=AzrielNPC_mersenne] -79498 15 -331
execute if score @s rng1 matches 33 run tp @n[tag=AzrielNPC_marinus] -79498 15 -325
execute if score @s rng1 matches 25 run tp @n[tag=AzrielNPC_andralune] -79500 15 -328


# ============================================================
# 38之后
# ============================================================

execute if score @s rng1 matches 59 run tellraw @a[tag=azrShowDialog] [{text:"你：",color:"aqua",bold:1b},{bold:false,text:"\n“默尔森的传音我一直有听到。只不过我没想到连马林努斯都来了。”",color:"white"}]
execute if score @s[tag=ch4_conclusion_conversation_speedup] rng1 matches 59 run scoreboard players set @s rng1 75

execute if score @s rng1 matches 76 run tellraw @a[tag=azrShowDialog] [{text:"你：",color:"aqua",bold:1b},{bold:false,text:"\n“牢房那一战之后，神界军的伤亡……如何？”",color:"white"}]
execute if score @s[tag=ch4_conclusion_conversation_speedup] rng1 matches 76 run scoreboard players set @s rng1 88

# 马林努斯看向玩家
execute if score @s rng1 matches 89 as @n[tag=AzrielNPC_marinus] at @s run tp @s ~ ~ ~ facing entity @p[tag=azrPlayer] eyes

execute if score @s rng1 matches 89 at @n[tag=AzrielNPC_marinus] run playsound minecraft:entity.villager.ambient master @a ~ ~ ~ 2 0.8
execute if score @s rng1 matches 89 run tellraw @a[tag=azrShowDialog] [{text:"马林努斯：",color:"green",bold:1b},{bold:false,text:"\n“托爱理莎小姐的福，损失被控制到最小。”",color:"white"}]
execute if score @s[tag=ch4_conclusion_conversation_speedup] rng1 matches 89 run scoreboard players set @s rng1 105

execute if score @s rng1 matches 106 at @n[tag=AzrielNPC_marinus] run playsound minecraft:entity.villager.ambient master @a ~ ~ ~ 2 0.8
execute if score @s rng1 matches 106 run tellraw @a[tag=azrShowDialog] [{text:"马林努斯：",color:"green",bold:1b},{bold:false,text:"\n“只不过……”",color:"white"}]
execute if score @s[tag=ch4_conclusion_conversation_speedup] rng1 matches 106 run scoreboard players set @s rng1 118

execute if score @s rng1 matches 119 run tellraw @a[tag=azrShowDialog] [{text:"你：",color:"aqua",bold:1b},{bold:false,text:"\n“看来状况不太妙。”",color:"white"}]
execute if score @s[tag=ch4_conclusion_conversation_speedup] rng1 matches 119 run scoreboard players set @s rng1 131


# 默尔森看向玩家
execute if score @s rng1 matches 132 as @n[tag=AzrielNPC_mersenne] at @s run tp @s ~ ~ ~ facing entity @p[tag=azrPlayer] eyes

execute if score @s rng1 matches 132 at @n[tag=AzrielNPC_mersenne] run playsound minecraft:entity.villager.ambient master @a ~ ~ ~ 2 0.812
execute if score @s rng1 matches 132 run tellraw @a[tag=azrShowDialog] [{text:"默尔森：",color:"green",bold:1b},{bold:false,text:"\n“如实转告，爱理莎小姐……神庭，已经沦陷了。”",color:"white"}]
execute if score @s[tag=ch4_conclusion_conversation_speedup] rng1 matches 132 run scoreboard players set @s rng1 148


# 安德拉伦恩看向玩家
execute if score @s rng1 matches 149..1000 if entity @a[tag=azrPlayer,tag=AzrSariel_Side_Death] run scoreboard players set AzrDeath constant 1


execute unless score AzrDeath constant matches 1 if score @s rng1 matches 149..1000 run function skyblock:azr/assets/events/stage/chapter_4/mine/conclusion_conversation_life
execute if score AzrDeath constant matches 1 if score @s rng1 matches 149..1000 run function skyblock:azr/assets/events/stage/chapter_4/mine/conclusion_conversation_death


execute if score @s rng1 matches 1023 run forceload add -79505 -338
execute if score @s rng1 matches 1023 run fill -79621 32 -327 -79621 30 -329 air

execute if score @s rng1 matches 1023 run scoreboard players set stage Azr_system 69
execute if score @s rng1 matches 1023 run title @a[tag=azrShowDialog] actionbar {text:"Chapter Clear",color:"gold"}
execute if score @s rng1 matches 1023 as @a[tag=azrShowDialog] at @s run playsound minecraft:ui.toast.challenge_complete master @s ~ ~ ~ 2 0.9
execute if score @s rng1 matches 1023 run advancement grant @a[tag=azrPlayer] only skyblock:azr/progress/stage17_boss4
execute if score @s rng1 matches 1023 as @a[tag=azrPlayer] at @s run scoreboard players add @s Azr_emerald 10
execute if score @s rng1 matches 1023 as @a[tag=azrPlayer] at @s run scoreboard players add @s AzrMelonCount 1
execute if score @s rng1 matches 925 as @a[tag=azrPlayer,scores={Azr_skillPoints=..18}] at @s run function skyblock:azr/assets/items/amulets/magical_current
execute if score @s rng1 matches 1023 run scoreboard players set @a[tag=azrPlayer,scores={Azr_skillPoints=..18}] Azr_skillPoints 19
execute if score @s rng1 matches 1023 run scoreboard players reset stage_main_thread AzrTimerStack







