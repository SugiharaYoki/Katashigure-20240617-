
# 安德拉伦恩看向玩家
execute if score @s rng1 matches 149 as @n[tag=AzrielNPC_andralune] at @s run tp @s ~ ~ ~ facing entity @p[tag=azrPlayer] eyes
execute if score @s rng1 matches 149 at @n[tag=AzrielNPC_andralune] run playsound minecraft:entity.illusioner.ambient hostile @a ~ ~ ~ 3 0.6
execute if score @s rng1 matches 149 run tellraw @a[tag=azrShowDialog] [{text:"安德拉伦恩：",color:"#7d5fff",bold:1b},{bold:false,text:"\n“默尔森，无需跟她多言。”",color:"white"}]
execute if score @s[tag=ch4_conclusion_conversation_speedup] rng1 matches 149 run scoreboard players set @s rng1 165

execute if score @s rng1 matches 166 at @n[tag=AzrielNPC_mersenne] run playsound minecraft:entity.villager.ambient master @a ~ ~ ~ 2 0.812
execute if score @s rng1 matches 166 run tellraw @a[tag=azrShowDialog] [{text:"默尔森：",color:"green",bold:1b},{bold:false,text:"\n“可是……大人，您明明都救下她了……”",color:"white"}]

execute if score @s rng1 matches 183 at @n[tag=AzrielNPC_andralune] run playsound minecraft:entity.illusioner.ambient hostile @a ~ ~ ~ 3 0.6
execute if score @s rng1 matches 183 run tellraw @a[tag=azrShowDialog] [{text:"安德拉伦恩：",color:"#7d5fff",bold:1b},{bold:false,text:"\n“她与我们走的不会是同一条路。爱理莎，我知道你不是幕后主使，但很遗憾，我无法给你提供更多的帮助。”",color:"white"}]
execute if score @s[tag=ch4_conclusion_conversation_speedup] rng1 matches 183 run scoreboard players set @s rng1 241

execute if score @s rng1 matches 242 run tellraw @a[tag=azrShowDialog] [{text:"你：",color:"aqua",bold:1b},{bold:false,text:"\n“这是为什么？听你的语气，你似乎对我有所不满。”",color:"white"}]
execute if score @s[tag=ch4_conclusion_conversation_speedup] rng1 matches 242 run scoreboard players set @s rng1 263

execute if score @s rng1 matches 263 at @n[tag=AzrielNPC_andralune] run playsound minecraft:entity.illusioner.ambient hostile @a ~ ~ ~ 3 0.6
execute if score @s rng1 matches 263 run tellraw @a[tag=azrShowDialog] [{text:"安德拉伦恩：",color:"#7d5fff",bold:1b},{bold:false,text:"\n“你沾染了太多亡魂的魔力。现在的你只是一届亡魂，我们神庭势力难以与你共存。”",color:"white"}]
execute if score @s[tag=ch4_conclusion_conversation_speedup] rng1 matches 263 run scoreboard players set @s rng1 283

execute if score @s rng1 matches 283 at @n[tag=AzrielNPC_andralune] run playsound minecraft:entity.illusioner.ambient hostile @a ~ ~ ~ 3 0.6
execute if score @s rng1 matches 283 run tellraw @a[tag=azrShowDialog] [{text:"安德拉伦恩：",color:"#7d5fff",bold:1b},{bold:false,text:"\n“你也不需要担心太多。马林努斯和默尔森会跟着你一起回神庭。”",color:"white"}]
execute if score @s[tag=ch4_conclusion_conversation_speedup] rng1 matches 284 run scoreboard players set @s rng1 377


execute if score @s rng1 matches 378 run tellraw @a[tag=azrShowDialog] [{text:"你：",color:"aqua",bold:1b},{bold:false,text:"\n“我明白了。……那你呢？”",color:"white"}]
execute if score @s[tag=ch4_conclusion_conversation_speedup] rng1 matches 378 run scoreboard players set @s rng1 420

execute if score @s rng1 matches 421 at @n[tag=AzrielNPC_andralune] run playsound minecraft:entity.illusioner.ambient hostile @a ~ ~ ~ 3 0.6
execute if score @s rng1 matches 421 run tellraw @a[tag=azrShowDialog] [{text:"安德拉伦恩：",color:"#7d5fff",bold:1b},{bold:false,text:"\n“可能是最后一面，可能不是。”",color:"white"}]
execute if score @s[tag=ch4_conclusion_conversation_speedup] rng1 matches 421 run scoreboard players set @s rng1 437

execute if score @s rng1 matches 438 at @n[tag=AzrielNPC_andralune] run playsound minecraft:entity.illusioner.ambient hostile @a ~ ~ ~ 3 0.6
execute if score @s rng1 matches 438 run tellraw @a[tag=azrShowDialog] [{text:"安德拉伦恩：",color:"#7d5fff",bold:1b},{bold:false,text:"\n“但我希望下次见到你时，我们不会成为敌人。”",color:"white"}]
execute if score @s[tag=ch4_conclusion_conversation_speedup] rng1 matches 438 run scoreboard players set @s rng1 458

execute if score @s rng1 matches 459 run tellraw @a[tag=azrShowDialog] [{text:"你：",color:"aqua",bold:1b},{bold:false,text:"\n“……我会尽力做到的。不过我也无法保证。”",color:"white"}]
execute if score @s[tag=ch4_conclusion_conversation_speedup] rng1 matches 459 run scoreboard players set @s rng1 475

execute if score @s rng1 matches 476 run tellraw @a[tag=azrShowDialog] [{text:"你：",color:"aqua",bold:1b},{bold:false,text:"\n“毕竟，你好像已经看出我决定选择哪种道路了。”",color:"white"}]
execute if score @s[tag=ch4_conclusion_conversation_speedup] rng1 matches 476 run scoreboard players set @s rng1 528

execute if score @s rng1 matches 519 run tellraw @a[tag=azrShowDialog] [{text:"你：",color:"aqua",bold:1b},{bold:false,text:"\n“安德拉伦恩，现在有什么是你想让我来做的？”",color:"white"}]
execute if score @s[tag=ch4_conclusion_conversation_speedup] rng1 matches 519 run scoreboard players set @s rng1 535

execute if score @s rng1 matches 536 at @n[tag=AzrielNPC_andralune] run playsound minecraft:entity.illusioner.ambient hostile @a ~ ~ ~ 3 0.6
execute if score @s rng1 matches 536 run tellraw @a[tag=azrShowDialog] [{text:"安德拉伦恩：",color:"#7d5fff",bold:1b},{bold:false,text:"\n“希望你不要杀太多神界军。”",color:"white"}]
execute if score @s[tag=ch4_conclusion_conversation_speedup] rng1 matches 536 run scoreboard players set @s rng1 831

execute if score @s rng1 matches 832 at @n[tag=AzrielNPC_andralune] run playsound minecraft:entity.illusioner.ambient hostile @a ~ ~ ~ 3 0.6
execute if score @s rng1 matches 832 run tellraw @a[tag=azrShowDialog] [{text:"安德拉伦恩：",color:"#7d5fff",bold:1b},{bold:false,text:"\n“爱理莎，希望你不会后悔你所选择的道路。”",color:"white"}]
execute if score @s[tag=ch4_conclusion_conversation_speedup] rng1 matches 832 run scoreboard players set @s rng1 848

execute if score @s rng1 matches 850..900 as @n[tag=AzrielNPC_marinus] at @s run tp @s ~ ~ ~ facing entity @n[tag=AzrielNPC_andralune]

execute if score @s rng1 matches 849 run tellraw @a[tag=azrShowDialog] [{text:"你：",color:"aqua",bold:1b},{bold:false,text:"\n“……”",color:"white"}]
execute if score @s[tag=ch4_conclusion_conversation_speedup] rng1 matches 849 run scoreboard players set @s rng1 874

execute if score @s rng1 matches 875 as @n[tag=AzrielNPC_mersenne] at @s run tp @s ~ ~ ~ facing entity @n[tag=AzrielNPC_andralune]
execute if score @s[tag=ch4_conclusion_conversation_speedup] rng1 matches 875 run scoreboard players set @s rng1 911


execute if score @s rng1 matches 912 as @n[tag=AzrielNPC_andralune] at @s run function skyblock:azr/assets/events/effects/magic_circle/generic_angel_tp_npc_marinus_moon_small
execute if score @s rng1 matches 912 as @n[tag=AzrielNPC_andralune] at @s run tp @s -79792 34 -191
execute if score @s[tag=ch4_conclusion_conversation_speedup] rng1 matches 912 run scoreboard players set @s rng1 921


execute if score @s rng1 matches 922 as @n[tag=AzrielNPC_mersenne] at @s run tp @s ~ ~ ~ facing entity @p[tag=azrPlayer] eyes
execute if score @s rng1 matches 922 at @n[tag=AzrielNPC_mersenne] run playsound minecraft:entity.villager.ambient master @a ~ ~ ~ 2 0.812
execute if score @s rng1 matches 922 run tellraw @a[tag=azrShowDialog] [{text:"默尔森：",color:"green",bold:1b},{bold:false,text:"\n“爱理莎，我刚刚把亚米陨落时逸散的魔力汇聚成了一块新的石板，你需要它才能继续前行。”",color:"white"}]
execute if score @s[tag=ch4_conclusion_conversation_speedup] rng1 matches 922 run scoreboard players set @s rng1 937


execute if score @s rng1 matches 938 at @n[tag=AzrielNPC_mersenne] run playsound minecraft:entity.villager.ambient master @a ~ ~ ~ 2 0.812
execute if score @s rng1 matches 938 run tellraw @a[tag=azrShowDialog] [{text:"默尔森：",color:"green",bold:1b},{bold:false,text:"\n“这块石板能让你看见空中的魔力潮汐，并借此向高处移动。”",color:"white"}]
execute if score @s[tag=ch4_conclusion_conversation_speedup] rng1 matches 938 run scoreboard players set @s rng1 951
execute if score @s rng1 matches 952 at @n[tag=AzrielNPC_mersenne] run playsound minecraft:entity.villager.ambient master @a ~ ~ ~ 2 0.812
execute if score @s rng1 matches 952 run tellraw @a[tag=azrShowDialog] [{text:"默尔森：",color:"green",bold:1b},{bold:false,text:"\n“用它可以从你最开始落入地狱的缺口顺流而上。我和马林努斯会送你到那里为止。”",color:"white"}]
execute if score @s[tag=ch4_conclusion_conversation_speedup] rng1 matches 952 run scoreboard players set @s rng1 965

execute if score @s rng1 matches 966 run tellraw @a[tag=azrShowDialog] [{text:"你：",color:"aqua",bold:1b},{bold:false,text:"\n“非常感谢，我会物尽其用的。”",color:"white"}]
execute if score @s[tag=ch4_conclusion_conversation_speedup] rng1 matches 966 run scoreboard players set @s rng1 975

execute if score @s rng1 matches 975 as @n[tag=AzrielNPC_marinus] at @s run tp @s ~ ~ ~ facing entity @p[tag=azrPlayer]

execute if score @s rng1 matches 980 as @n[tag=AzrielNPC_mersenne] at @s run particle minecraft:reverse_portal ~ ~0.8 ~ 0.3 0.7 0.3 0.0 18
execute if score @s rng1 matches 980 as @n[tag=AzrielNPC_mersenne] at @s run playsound entity.enderman.teleport hostile @a ~ ~ ~ 0.8 1.2
execute if score @s rng1 matches 980 as @n[tag=AzrielNPC_mersenne] at @s run function skyblock:azr/assets/events/effects/magic_circle/generic_angel_tp_npc_marinus_moon_small
execute if score @s rng1 matches 980 as @n[tag=AzrielNPC_mersenne] at @s run tp @s -79763 -17 -179
execute if score @s[tag=ch4_conclusion_conversation_speedup] rng1 matches 980 run scoreboard players set @s rng1 991

execute if score @s rng1 matches 992 at @n[tag=AzrielNPC_marinus] run playsound minecraft:entity.villager.ambient master @a ~ ~ ~ 2 0.8
execute if score @s rng1 matches 992 run tellraw @a[tag=azrShowDialog] [{text:"马林努斯：",color:"green",bold:1b},{bold:false,text:"\n“衷心祝你好运，爱理莎小姐。”",color:"white"}]
execute if score @s[tag=ch4_conclusion_conversation_speedup] rng1 matches 992 run scoreboard players set @s rng1 999

execute if score @s rng1 matches 1000 as @n[tag=AzrielNPC_marinus] at @s run particle minecraft:reverse_portal ~ ~0.8 ~ 0.3 0.7 0.3 0.0 18
execute if score @s rng1 matches 1000 as @n[tag=AzrielNPC_marinus] at @s run playsound entity.enderman.teleport hostile @a ~ ~ ~ 0.8 1.2
execute if score @s rng1 matches 1000 as @n[tag=AzrielNPC_marinus] at @s run function skyblock:azr/assets/events/effects/magic_circle/generic_angel_tp_npc_marinus_moon_small
execute if score @s rng1 matches 1000 as @n[tag=AzrielNPC_marinus] at @s run tp @s -79756 -17 -186