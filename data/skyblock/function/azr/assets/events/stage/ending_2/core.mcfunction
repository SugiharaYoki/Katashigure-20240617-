scoreboard players add @s AzrEntityTimer 1

# 结局清包：先完成正式存档，再只保留命星；失败时保留原背包并在下一轮重试。
execute if score @s AzrEntityTimer matches 2.. as @a[tag=azrPlayer,tag=!AzrEndingInventorySaved] run tag @s add AzrEndingInventoryPending
execute if score @s AzrEntityTimer matches 2.. as @a[tag=azrPlayer,tag=AzrEndingInventoryPending,tag=!AzrEndingInventorySaved] at @s run function skyblock:azr/lifecycle/endgame/save_game
execute as @a[tag=azrPlayer,tag=AzrEndingInventoryPending,tag=AzrEndingInventorySaved] run clear @s *[!custom_data~{revival_star:1b}]
tag @a[tag=azrPlayer,tag=AzrEndingInventoryPending,tag=AzrEndingInventorySaved] remove AzrEndingInventoryPending

execute if score @s AzrEntityTimer matches 2.. as @a[tag=azrPlayer] at @s run effect give @s regeneration infinite 9 true
execute if score @s AzrEntityTimer matches 2.. as @a[tag=azrPlayer] at @s run effect give @s saturation infinite 9 true

execute if score @s AzrEntityTimer matches 38 as @a[tag=azrShowDialog] at @s run tellraw @s [{text:"怀念的女声：",color:"green",bold:1b},{text:"\n“莉茜，该吃晚饭啦。已经读了一天了吧。”",color:"white",bold: false}]
execute if score @s AzrEntityTimer matches 36 as @a[tag=azrShowDialog] at @s run playsound minecraft:bookstore music @s ~ ~ ~ 0.8
execute if score @s AzrEntityTimer matches 36 as @a[tag=azrShowDialog] at @s run playsound minecraft:item.book.page_turn master @s ~ ~ ~ 10 0.9
execute if score @s AzrEntityTimer matches 46 as @a[tag=azrShowDialog] at @s run playsound minecraft:item.book.page_turn master @s ~ ~ ~ 10 0.9
execute if score @s AzrEntityTimer matches 66 as @a[tag=azrShowDialog] at @s run playsound minecraft:item.book.page_turn master @s ~ ~ ~ 10 0.9
execute if score @s AzrEntityTimer matches 76 as @a[tag=azrShowDialog] at @s run playsound minecraft:item.book.page_turn master @s ~ ~ ~ 10 0.9
execute if score @s AzrEntityTimer matches 52 as @a[tag=azrShowDialog] at @s run tellraw @s [{text:"你：",color:"aqua",bold:1b},{text:"\n“稍等，妈妈。让我再读完这一页。”",color:"white",bold: false}]
execute if score @s AzrEntityTimer matches 66 as @a[tag=azrShowDialog] at @s run tellraw @s [{text:"怀念的女声：",color:"green",bold:1b},{text:"\n“书本忘在书房了？要不要妈妈帮你取回来？”",color:"white",bold: false}]
execute if score @s AzrEntityTimer matches 72 as @a[tag=azrShowDialog] at @s run tellraw @s [{text:"你：",color:"aqua",bold:1b},{text:"\n“我自己去拿。”",color:"white",bold: false}]
execute if score @s AzrEntityTimer matches 82 as @a[tag=azrShowDialog] at @s run tellraw @s [{text:"牵记的男声：",color:"green",bold:1b},{text:"\n“莉茜从小就不怕黑，真勇敢。”",color:"white",bold: false}]
execute if score @s AzrEntityTimer matches 90 as @a[tag=azrShowDialog] at @s run tellraw @s [{text:"你：",color:"aqua",bold:1b},{text:"\n“唔……‘最该害怕的不是黑暗，而是黑暗里面什么都没有。’”",color:"white",bold: false}]
execute if score @s AzrEntityTimer matches 98 as @a[tag=azrShowDialog] at @s run tellraw @s [{text:"牵记的男声：",color:"green",bold:1b},{text:"\n“又是书中的句子？”",color:"white",bold: false}]
execute if score @s AzrEntityTimer matches 106 as @a[tag=azrShowDialog] at @s run tellraw @s [{text:"怀念的女声：",color:"green",bold:1b},{text:"\n“莉茜总是像个小大人一样。”",color:"white",bold: false}]
execute if score @s AzrEntityTimer matches 116 as @a[tag=azrShowDialog] at @s run tellraw @s [{text:"怀念的女声：",color:"green",bold:1b},{text:"\n“你不觉得，有些书还不适合她的年纪吗？”",color:"white",bold: false}]
execute if score @s AzrEntityTimer matches 124 as @a[tag=azrShowDialog] at @s run tellraw @s [{text:"牵记的男声：",color:"green",bold:1b},{text:"\n“还挺好的，有我年轻的风范了。我很自豪自己的女儿喜欢读书。”",color:"white",bold: false}]
execute if score @s AzrEntityTimer matches 132 as @a[tag=azrShowDialog] at @s run tellraw @s [{text:"怀念的女声：",color:"green",bold:1b},{text:"\n“成绩是不用担心了……但也希望她和小朋友们出去玩一玩啊。”",color:"white",bold: false}]
execute if score @s AzrEntityTimer matches 142 as @a[tag=azrShowDialog] at @s run tellraw @s [{text:"牵记的男声：",color:"green",bold:1b},{text:"\n“爱理莎总会找到适合自己的生活。”",color:"white",bold: false}]
execute if score @s AzrEntityTimer matches 150 as @a[tag=azrShowDialog] at @s run tellraw @s [{text:"牵记的男声：",color:"green",bold:1b},{text:"\n“我们没有办法陪伴她一辈子，所有父母都是如此。”",color:"white",bold: false}]
execute if score @s AzrEntityTimer matches 162 as @a[tag=azrShowDialog] at @s run tellraw @s [{text:"怀念的女声：",color:"green",bold:1b},{text:"\n“我很后怕……假如那时候我们选择了生下第二个孩子，我绝对不会有足够的爱平分给他们。”",color:"white",bold: false}]
execute if score @s AzrEntityTimer matches 176 as @a[tag=azrShowDialog] at @s run tellraw @s [{text:"牵记的男声：",color:"green",bold:1b},{text:"\n“没有关系，爱理莎比你想的要更强大。我相信她，以后一定能做成大事。”",color:"white",bold: false}]

execute if score @s AzrEntityTimer matches 176 run function skyblock:azr/lifecycle/endgame/reset_map_ch6_undo
execute if score @s AzrEntityTimer matches 176 run fill -79830 39 -14 -79830 41 -15 air
execute if score @s AzrEntityTimer matches 176 run fill -79771 32 -14 -79771 36 -12 minecraft:purple_stained_glass

execute if score @s AzrEntityTimer matches 166 run effect give @a[tag=azrPlayer] darkness 8 0 true

execute if score @s AzrEntityTimer matches 176 as @a[tag=azrPlayer] at @s run tp @s -79798.01 39.00 -14.01 facing -79800.01 39.00 -14.01

execute if score @s AzrEntityTimer matches 174 positioned -79813.98 39.00 -11.05 as @e[type=#illager,distance=..80] at @s run data modify entity @s NoAI set value 1b
execute if score @s AzrEntityTimer matches 174 positioned -79813.98 39.00 -11.05 as @e[type=villager,distance=..80] at @s run data modify entity @s NoAI set value 1b
execute if score @s AzrEntityTimer matches 173..1000 positioned -79813.98 39.00 -11.05 as @e[type=#illager,distance=..80] at @s run tp @s ~ ~ ~ facing entity @p[tag=azrPlayer,distance=..16]
execute if score @s AzrEntityTimer matches 173..1000 positioned -79813.98 39.00 -11.05 as @e[type=villager,distance=..80] at @s run tp @s ~ ~ ~ facing entity @p[tag=azrPlayer,distance=..26]
execute if score @s AzrEntityTimer matches 173..1000 positioned -79813.98 39.00 -11.05 as @e[type=mannequin,distance=..180] at @s run tp @s ~ ~ ~ facing entity @p[tag=azrPlayer,distance=..46]
execute if score @s AzrEntityTimer matches 173..1000 positioned -79813.98 39.00 -11.05 as @e[type=#illager,distance=..80] at @s run effect give @s slowness infinite 99 true
execute if score @s AzrEntityTimer matches 173 positioned -79813.98 39.00 -11.05 run function skyblock:azr/assets/mobs/sword_friendly
execute if score @s AzrEntityTimer matches 173 positioned -79817.96 39.00 -16.60 run function skyblock:azr/assets/mobs/sword_friendly
execute if score @s AzrEntityTimer matches 173 positioned -79822.13 39.00 -11.72 run function skyblock:azr/assets/mobs/pillager_friendly
execute if score @s AzrEntityTimer matches 173 positioned -79827.94 39.00 -17.29 run function skyblock:azr/assets/mobs/sword_friendly

execute if score @s AzrEntityTimer matches 173 positioned -79851 35 -16 run function skyblock:azr/assets/mobs/sword_friendly
execute if score @s AzrEntityTimer matches 173 positioned -79851 35 -13 run function skyblock:azr/assets/mobs/sword_friendly
execute if score @s AzrEntityTimer matches 173 positioned -79854 35 -16 run function skyblock:azr/assets/mobs/sword_friendly
execute if score @s AzrEntityTimer matches 173 positioned -79854 35 -13 run function skyblock:azr/assets/mobs/sword_friendly
execute if score @s AzrEntityTimer matches 173 positioned -79857 35 -16 run function skyblock:azr/assets/mobs/sword_friendly
execute if score @s AzrEntityTimer matches 173 positioned -79857 35 -13 run function skyblock:azr/assets/mobs/sword_friendly

execute if score @s AzrEntityTimer matches 173 positioned -79870.14 40.00 -15.85 run function skyblock:azr/assets/mobs/pillager_friendly
execute if score @s AzrEntityTimer matches 173 positioned -79864 38 -6 run function skyblock:azr/assets/mobs/pillager_friendly
execute if score @s AzrEntityTimer matches 173 positioned -79833 39 -18 run function skyblock:azr/assets/mobs/pillager_friendly


execute if score @s AzrEntityTimer matches 173 positioned -79849.75 38.50 -6.69 run function skyblock:azr/assets/mobs/healer_friendly
execute if score @s AzrEntityTimer matches 173 positioned -79837.87 39.26 -21.00 run function skyblock:azr/assets/mobs/healer_friendly
execute if score @s AzrEntityTimer matches 173 positioned -79843 35 -12 run summon villager ~ ~ ~ {VillagerData:{type:"minecraft:jungle",profession:"leatherworker",level:4},CustomName:[{text:"休憩所管理员 华兹华斯"}],DeathLootTable:"skyblock:sea_money",attributes:[{id:"attack_damage",base:0.0},{id:"max_health",base:300},{id:"movement_speed",base:0.0},{id:"knockback_resistance",base:1.0},{id:"armor",base:50.0}],Health:300,PersistenceRequired:1b,Offers:{Recipes:[{buy:{id:emerald,count:1},sell:{id:emerald,count:1},rewardExp:0b,maxUses:1}]},Rotation:[180.0f,0.0f],Silent:false,Invulnerable:true}
execute if score @s AzrEntityTimer matches 173 positioned -79868 40 -22 run summon villager ~ ~ ~ {VillagerData:{type:"minecraft:swamp",profession:"toolsmith",level:4},CustomName:[{text:"工匠 罗德尼"}],DeathLootTable:"skyblock:sea_money",attributes:[{id:"attack_damage",base:0.0},{id:"max_health",base:30},{id:"movement_speed",base:0.0},{id:"knockback_resistance",base:0.3},{id:"armor",base:50.0}],Health:30,PersistenceRequired:1b,Offers:{Recipes:[{buy:{id:emerald,count:1},sell:{id:emerald,count:1},rewardExp:0b,maxUses:1}]},Rotation:[0.0f,0.0f],Silent:false,Invulnerable:true}
execute if score @s AzrEntityTimer matches 173 positioned -79796 39 -11 run summon villager ~ ~ ~ {PersistenceRequired:1b,Invulnerable:1b,DeathLootTable:"skyblock:null",Health:300.0f,CustomName:'默尔森',attributes:[{id:"max_health",base:300.0d},{id:"movement_speed",base:0.0d}],Rotation:[135.0f,0.0f],VillagerData:{type:snow,profession:"cartographer",level:5},Offers:{Recipes:[{buy:{id:emerald,count:1},sell:{id:emerald,count:1},rewardExp:0b,maxUses:1}]},NoAI:1b}
execute if score @s AzrEntityTimer matches 173 positioned -79866 37 -13 run summon villager ~ ~ ~ {PersistenceRequired:1b,Invulnerable:1b,DeathLootTable:"skyblock:null",Health:500.0f,CustomName:'马林努斯',attributes:[{id:"max_health",base:500.0d},{id:"movement_speed",base:0.0d},{id:"armor",base:4.5d}],Rotation:[180.0f,0.0f],VillagerData:{type:jungle,profession:"weaponsmith",level:5},Offers:{Recipes:[{buy:{id:emerald,count:1},sell:{id:emerald,count:1},rewardExp:0b,maxUses:1}]}}
execute positioned -79866 37 -13 run item replace entity @n[type=villager] armor.head from block -79999 12 61 container.0


execute if score @s AzrEntityTimer matches 173 positioned -79826.46 64.50 -0.47 run function skyblock:azr/assets/mobs/skill/boss6_malpas/summon
execute if score @s AzrEntityTimer matches 173 positioned -79858.27 50.50 -24.77 run function skyblock:azr/assets/mobs/skill/boss3_flauros/summon_ch6
execute if score @s AzrEntityTimer matches 173 positioned -79792.51 40.00 -17.45 run function skyblock:azr/assets/mobs/unique/bird

execute if score @s AzrEntityTimer matches 176 as @a[tag=azrShowDialog] at @s run tellraw @s [{text:"默尔森：",color:"green",bold:1b},{text:"\n“欢迎回来，爱理莎大人。神庭皆听候您的差遣。”",color:"white",bold: false}]

execute if score @s AzrEntityTimer matches 185 as @a[tag=azrShowDialog] at @s run tellraw @s [{text:"剑士：",color:"green",bold:1b},{text:"\n“爱理莎大人，恭喜您。”",color:"white",bold: false}]
execute if score @s AzrEntityTimer matches 200 as @a[tag=azrShowDialog] at @s run tellraw @s [{text:"弩手：",color:"green",bold:1b},{text:"\n“是爱理莎大人！”",color:"white",bold: false}]

execute if score @s AzrEntityTimer matches 230 as @a[tag=azrShowDialog] at @s run tellraw @s [{text:"权之殊能：",color:"green",bold:1b},{text:"\n“枯干的骸骨啊，行走的死尸啊，忠诚的仆从啊，尔等皆要听沙利叶的话。”",color:"white",bold: false}]
execute if score @s AzrEntityTimer matches 245 as @a[tag=azrShowDialog] at @s run tellraw @s [{text:"权之殊能：",color:"green",bold:1b},{text:"\n“沙利叶必使生灵的魔力进入尔等躯体，你们即将重生。”",color:"white",bold: false}]
execute if score @s AzrEntityTimer matches 260 as @a[tag=azrShowDialog] at @s run tellraw @s [{text:"权之殊能：",color:"green",bold:1b},{text:"\n“沙利叶必治好你们的筋，使你们长肉，又用皮遮蔽你们。”",color:"white",bold: false}]
execute if score @s AzrEntityTimer matches 275 as @a[tag=azrShowDialog] at @s run tellraw @s [{text:"权之殊能：",color:"green",bold:1b},{text:"\n“生灵的气息啊，要从四方而来，吹在这些被杀的人身上。”",color:"white",bold: false}]
execute if score @s AzrEntityTimer matches 290 as @a[tag=azrShowDialog] at @s run tellraw @s [{text:"权之殊能：",color:"green",bold:1b},{text:"\n“我于这神界往返而来；我见到人之亡魂的战斗。”",color:"white",bold: false}]
execute if score @s AzrEntityTimer matches 305 as @a[tag=azrShowDialog] at @s run tellraw @s [{text:"权之殊能：",color:"green",bold:1b},{text:"\n“她愿为自己而活，而她已经走向了正确的道路。”",color:"white",bold: false}]
execute if score @s AzrEntityTimer matches 320 as @a[tag=azrShowDialog] at @s run tellraw @s [{text:"权之殊能：",color:"green",bold:1b},{text:"\n“人类的惘魂，尔非从火中抽出来的一根柴。”",color:"white",bold: false}]
execute if score @s AzrEntityTimer matches 335 as @a[tag=azrShowDialog] at @s run tellraw @s [{text:"权之殊能：",color:"green",bold:1b},{text:"\n“照亮着未来，希望从这之中诞生。”",color:"white",bold: false}]
execute if score @s AzrEntityTimer matches 350 as @a[tag=azrShowDialog] at @s run tellraw @s [{text:"权之殊能：",color:"green",bold:1b},{text:"\n“生者不灭，亡者复活。”",color:"white",bold: false}]
execute if score @s AzrEntityTimer matches 365 as @a[tag=azrShowDialog] at @s run tellraw @s [{text:"权之殊能：",color:"green",bold:1b},{text:"\n“亡者的复活意味着其将成为生者，它也不再会灭亡，结局将会改变。”",color:"white",bold: false}]
execute if score @s AzrEntityTimer matches 380 as @a[tag=azrShowDialog] at @s run tellraw @s [{text:"权之殊能：",color:"green",bold:1b},{text:"\n“世间万物流转循环的规律如此，我们打破了它，但我们修复了它。”",color:"white",bold: false}]
execute if score @s AzrEntityTimer matches 395 as @a[tag=azrShowDialog] at @s run tellraw @s [{text:"权之殊能：",color:"green",bold:1b},{text:"\n“烧却生命树的不会是地狱的烈火——它本就濒临凋亡，我等的未来是那不会被燃尽的柴火，我无需将其熄灭。”",color:"white",bold: false}]
execute if score @s AzrEntityTimer matches 410 as @a[tag=azrShowDialog] at @s run tellraw @s [{text:"权之殊能：",color:"green",bold:1b},{text:"\n“沙利叶为我们带来了我们期盼的审判。”",color:"white",bold: false}]
execute if score @s AzrEntityTimer matches 425 as @a[tag=azrShowDialog] at @s run tellraw @s [{text:"权之殊能：",color:"green",bold:1b},{text:"\n“漆黑的深渊，你是如此崇高。在这王座之上，我依然渺小。”",color:"white",bold: false}]
execute if score @s AzrEntityTimer matches 440 as @a[tag=azrShowDialog] at @s run tellraw @s [{text:"权之殊能：",color:"green",bold:1b},{text:"\n“爱理莎——她会拯救所有渺小的存在。她会替神宽恕我们的罪。”",color:"white",bold: false}]




execute if score @s AzrEntityTimer matches 220 run scoreboard players set @s AzrEntityTimer 219
execute if score @s AzrEntityTimer matches ..230 positioned -79828.97 39.00 -13.96 if entity @a[tag=azrPlayer,distance=..3] run scoreboard players set @s AzrEntityTimer 251


execute if score @s AzrEntityTimer matches 440 as @a[tag=azrPlayer] at @s run effect give @s blindness 7 0 true
execute if score @s AzrEntityTimer matches 450 as @a[tag=azrPlayer] at @s run tp @s -79717 46 -2394 facing -79717 46 -2393


execute if score @s AzrEntityTimer matches 1176 run kill @n[tag=AzrielNPC_rowen,type=mannequin]
execute if score @s AzrEntityTimer matches 1176 run summon minecraft:mannequin -79707 46 -2367 {Tags:["AzrielNPC_rowen"],profile:{id:[I;0,0,0,0],properties:[{name:"textures",value:"eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvZTViNmQ5NmU3MjBmM2M1MmQ2ZjE2YTFkZmU5YTYyMGEzMTRjNTc0Y2RmNDBmMjM2YWMzODcwZjQzMDYyMDNhNyJ9fX0="}]},hide_description:true,CustomName:'罗温',attributes:[{id:"attack_damage",base:0.0},{id:"max_health",base:2.0},{id:"follow_range",base:50},{id:"armor",base:0.0},{id:"armor_toughness",base:0.0},{base:0.27d,id:"movement_speed"},{base:1.0d,id:"knockback_resistance"},{base:1.0d,id:"scale"}],Health:2.0f,Invulnerable:1b}

execute if score @s AzrEntityTimer matches 1176..1200 as @n[tag=AzrielNPC_rowen] at @s run tp @s ~ ~ ~ facing -79696 59 -2320

execute if score @s AzrEntityTimer matches 1199 run scoreboard players set @s AzrEntityTimer 1198
execute if score @s AzrEntityTimer matches ..1199 positioned -79712 45 -2368 if entity @a[tag=azrPlayer,distance=..7] run scoreboard players set @s AzrEntityTimer 1201

execute if score @s AzrEntityTimer matches 1201.. as @n[tag=AzrielNPC_rowen] at @s run tp @s ~ ~ ~ facing entity @p[tag=azrPlayer]


execute if score @s AzrEntityTimer matches 1203 run tellraw @a[tag=azrShowDialog] [{text:"罗温：",color:"green",bold:1b},{bold:false,text:"\n“亲爱的，准备好回家了吗？”",color:"white"}]
execute if score @s AzrEntityTimer matches 1216 run tellraw @a[tag=azrShowDialog] [{text:"你：",color:"aqua",bold:1b},{bold:false,text:"\n“医生让我一周后再来检查一下。”",color:"white"}]
execute if score @s AzrEntityTimer matches 1229 run tellraw @a[tag=azrShowDialog] [{text:"你：",color:"aqua",bold:1b},{bold:false,text:"\n“从电梯事故中存活下来……我很命大，不是吗？”",color:"white"}]
execute if score @s AzrEntityTimer matches 1242 run tellraw @a[tag=azrShowDialog] [{text:"罗温：",color:"green",bold:1b},{bold:false,text:"\n“那也不代表你就是幸运的。我的爱人不该遭受如此痛苦的经历。”",color:"white"}]
execute if score @s AzrEntityTimer matches 1255 run tellraw @a[tag=azrShowDialog] [{text:"罗温：",color:"green",bold:1b},{bold:false,text:"\n“……但让我很高兴的是，你看上去坚定了不少。”",color:"white"}]
execute if score @s AzrEntityTimer matches 1268 run tellraw @a[tag=azrShowDialog] [{text:"你：",color:"aqua",bold:1b},{bold:false,text:"\n“发生了非常多的事。在我的梦里。”",color:"white"}]
execute if score @s AzrEntityTimer matches 1281 run tellraw @a[tag=azrShowDialog] [{text:"罗温：",color:"green",bold:1b},{bold:false,text:"\n“对了，当初打急救电话的人，和你有一样的姓氏。”",color:"white"}]
execute if score @s AzrEntityTimer matches 1294 run tellraw @a[tag=azrShowDialog] [{text:"你：",color:"aqua",bold:1b},{bold:false,text:"\n“这样吗？我还没听你提过这件事。”",color:"white"}]
execute if score @s AzrEntityTimer matches 1307 run tellraw @a[tag=azrShowDialog] [{text:"罗温：",color:"green",bold:1b},{bold:false,text:"\n“看上去和你年纪差不多大的女子，她似乎是特意要去找你的，恰巧碰上你乘坐的电梯坠落。”",color:"white"}]
execute if score @s AzrEntityTimer matches 1320 run tellraw @a[tag=azrShowDialog] [{text:"罗温：",color:"green",bold:1b},{bold:false,text:"\n“叫伊凡娜·格雷夫斯。”",color:"white"}]
execute if score @s AzrEntityTimer matches 1333 run tellraw @a[tag=azrShowDialog] [{text:"你：",color:"aqua",bold:1b},{bold:false,text:"\n“我没有听过这个名字。但听你的描述，我或许知道她是谁。”",color:"white"}]
execute if score @s AzrEntityTimer matches 1346 run tellraw @a[tag=azrShowDialog] [{text:"你：",color:"aqua",bold:1b},{bold:false,text:"\n“之后有时间的话，我和你一起去登门道谢吧。”",color:"white"}]
execute if score @s AzrEntityTimer matches 1360 run tellraw @a[tag=azrShowDialog] [{text:"你：",color:"aqua",bold:1b},{bold:false,text:"\n“嘿，罗温。你瞧瞧，我其实还是挺幸运的嘛。”",color:"white"}]
execute if score @s AzrEntityTimer matches 1360 as @a[tag=azrShowDialog] at @s run playsound minecraft:replica music @s ~ ~ ~ 0.7
execute if score @s AzrEntityTimer matches 1362 run scoreboard players set @s AzrEntityTimer 1500
execute if score @s AzrEntityTimer matches 1362.. as @p[tag=azrPlayer] at @s positioned ~ ~5 ~ run particle cherry_leaves ~ ~ ~ 5 1 5 0 5

execute if score @s AzrEntityTimer matches 1601 run tellraw @a[tag=azrShowDialog] [{text:"- 配乐列表 -",color:"white",bold:1b}]
execute if score @s AzrEntityTimer matches 1601 run tellraw @a[tag=azrShowDialog] [{text:"opening - onoken",color:"white"}]
execute if score @s AzrEntityTimer matches 1611 run tellraw @a[tag=azrShowDialog] [{text:"《From. 节奏过山车》Lethal Dose - sky_delta",color:"white"}]
execute if score @s AzrEntityTimer matches 1621 run tellraw @a[tag=azrShowDialog] [{text:"《From. Arcaea》Renegade - sky_delta",color:"white"}]
execute if score @s AzrEntityTimer matches 1631 run tellraw @a[tag=azrShowDialog] [{text:"The Guardians - Yooh",color:"white"}]
execute if score @s AzrEntityTimer matches 1641 run tellraw @a[tag=azrShowDialog] [{text:"《From. Dynamix》Grenade - sky_delta",color:"white"}]
execute if score @s AzrEntityTimer matches 1651 run tellraw @a[tag=azrShowDialog] [{text:"Caligula - sky_delta",color:"white"}]
execute if score @s AzrEntityTimer matches 1661 run tellraw @a[tag=azrShowDialog] [{text:"Psyborg Cocoon - sky_delta",color:"white"}]
execute if score @s AzrEntityTimer matches 1671 run tellraw @a[tag=azrShowDialog] [{text:"Combat High - Yooh",color:"white"}]
execute if score @s AzrEntityTimer matches 1681 run tellraw @a[tag=azrShowDialog] [{text:"Fuse - Tanchiky & sky_delta",color:"white"}]
execute if score @s AzrEntityTimer matches 1691 run tellraw @a[tag=azrShowDialog] [{text:"True Hero - Kobaryo",color:"white"}]
execute if score @s AzrEntityTimer matches 1701 run tellraw @a[tag=azrShowDialog] [{text:"《From. CHUNITHM》Surveiller et punir - cybermiso",color:"white"}]
execute if score @s AzrEntityTimer matches 1711 run tellraw @a[tag=azrShowDialog] [{text:"《From. O.N.G.E.K.I.》Ai Nov - Feryquitous",color:"white"}]
execute if score @s AzrEntityTimer matches 1721 run tellraw @a[tag=azrShowDialog] [{text:"《From. Pop'n Music》trideca - onoken",color:"white"}]
execute if score @s AzrEntityTimer matches 1731 run tellraw @a[tag=azrShowDialog] [{text:"Destroy (sky_delta Remix) - sky_delta",color:"white"}]
execute if score @s AzrEntityTimer matches 1741 run tellraw @a[tag=azrShowDialog] [{text:"《From. Arcaea》Vicious Heroism -Traitor Version- - Kobaryo",color:"white"}]
execute if score @s AzrEntityTimer matches 1751 run tellraw @a[tag=azrShowDialog] [{text:"LiFE Garden - Yooh",color:"white"}]
execute if score @s AzrEntityTimer matches 1761 run tellraw @a[tag=azrShowDialog] [{text:"探し物 - onoken",color:"white"}]
execute if score @s AzrEntityTimer matches 1771 run tellraw @a[tag=azrShowDialog] [{text:"Replica - sky_delta feat. 藍月なくる",color:"white"}]



execute if score @s AzrEntityTimer matches 1541 run title @a[tag=azrShowDialog] times 2s 3s 2s
execute if score @s AzrEntityTimer matches 1541 run title @a[tag=azrShowDialog] title [{text:"『亚兹列尔的中庭花园』",color:"white",bold:1b}]
execute if score @s AzrEntityTimer matches 1541 run title @a[tag=azrShowDialog] subtitle [{text:"A Game Produced by SugiharaYoki",color:"white",bold: false}]

execute if score @s AzrEntityTimer matches 1591 run title @a[tag=azrShowDialog] title [{text:"领衔程序与技术",color:"white",bold: false}]
execute if score @s AzrEntityTimer matches 1591 run title @a[tag=azrShowDialog] subtitle [{text:"SugiharaYoki、XuanYu1725_XYU",color:"white",bold: false}]

execute if score @s AzrEntityTimer matches 1631 run title @a[tag=azrShowDialog] title [{text:"程序与技术",color:"white",bold: false}]
execute if score @s AzrEntityTimer matches 1631 run title @a[tag=azrShowDialog] subtitle [{text:"xiyihan、qfys521、sdgedghdg",color:"white",bold: false}]

execute if score @s AzrEntityTimer matches 1671 run title @a[tag=azrShowDialog] title [{text:"地图与规划",color:"white",bold: false}]
execute if score @s AzrEntityTimer matches 1671 run title @a[tag=azrShowDialog] subtitle [{text:"SugiharaYoki、Pramanix",color:"white",bold: false}]

execute if score @s AzrEntityTimer matches 1711 run title @a[tag=azrShowDialog] title [{text:"领衔服务支持",color:"white",bold: false}]
execute if score @s AzrEntityTimer matches 1711 run title @a[tag=azrShowDialog] subtitle [{text:"Botium_",color:"white",bold: false}]

execute if score @s AzrEntityTimer matches 1751 run title @a[tag=azrShowDialog] title [{text:"过往服务支持",color:"white",bold: false}]
execute if score @s AzrEntityTimer matches 1751 run title @a[tag=azrShowDialog] subtitle [{text:"MikkoAyaka",color:"white",bold: false}]

execute if score @s AzrEntityTimer matches 1791 run title @a[tag=azrShowDialog] title [{text:"... and You.",color:"white",bold: false}]





# 先预加载重置场地，留出 50 轮时间，避免结束时才加载。
execute if score @s AzrEntityTimer matches 1800 run function skyblock:azr/lifecycle/endgame/forceload_open
execute if score @s AzrEntityTimer matches 1850 run tag @a[tag=azrShowDialog] add Azr_KeepMusic
execute if score @s AzrEntityTimer matches 1850 run advancement grant @a[tag=azrPlayer] only skyblock:azr/progress/ending_2
execute if score @s AzrEntityTimer matches 1850 run tag @a[tag=azrPlayer] add AZS_BoSShop26
execute if score @s AzrEntityTimer matches 1850 run tellraw @a[tag=azrShowDialog] [{text:"达成结局：",color:"gold",bold:1b},{text:"\nLife End「花与叶的复生」",color:"white",bold: false}]
# quit_game 会移除 azrPlayer，因此必须先传送，再退出。
execute if score @s AzrEntityTimer matches 1850 as @a[tag=azrPlayer] run tp @s -43 55 0
execute if score @s AzrEntityTimer matches 1850 as @a[tag=azrPlayer] run spawnpoint @s -43 55 0
execute if score @s AzrEntityTimer matches 1850 as @a[tag=azrPlayer] at @s run function skyblock:azr/lifecycle/endgame/quit_game
execute if score @s AzrEntityTimer matches 1850 run function skyblock:azr/lifecycle/endgame

execute if score @s AzrEntityTimer matches 1851 run kill @s









