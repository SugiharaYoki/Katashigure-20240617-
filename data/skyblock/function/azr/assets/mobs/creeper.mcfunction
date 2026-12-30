


execute if score AzrielC_danger rng1 matches 1..20 run summon creeper ~ ~ ~ {PersistenceRequired:1b,Tags:["AzrielMob","AzrielMob_typeLIFE","AzrielMob_creeper","AzrielMob_level_2"],DeathLootTable:"skyblock:azr_new/creeper_tier1",attributes:[{id:"max_health",base:12.0},{id:"armor",base:2.0},{base:0.23d,id:"movement_speed"}],Health:12.0f,CustomName:'聚爆尾随者'}
execute if score AzrielC_danger rng1 matches 21..25 run summon creeper ~ ~ ~ {PersistenceRequired:1b,Tags:["AzrielMob","AzrielMob_typeLIFE","AzrielMob_creeper","AzrielMob_level_3"],DeathLootTable:"skyblock:azr_new/creeper_tier1",attributes:[{id:"max_health",base:16.0},{id:"armor",base:3.0},{base:0.25d,id:"movement_speed"}],Health:16.0f,CustomName:'聚爆尾随者'}
execute if score AzrielC_danger rng1 matches 26..40 run summon creeper ~ ~ ~ {PersistenceRequired:1b,Tags:["AzrielMob","AzrielMob_typeLIFE","AzrielMob_creeper","AzrielMob_level_4"],DeathLootTable:"skyblock:azr_new/creeper_tier1",attributes:[{id:"max_health",base:20.0},{id:"armor",base:4.0},{base:0.26d,id:"movement_speed"}],Health:20.0f,CustomName:'聚爆尾随者'}
execute if score AzrielC_danger rng1 matches 41.. run summon creeper ~ ~ ~ {PersistenceRequired:1b,Tags:["AzrielMob","AzrielMob_typeLIFE","AzrielMob_creeper","AzrielMob_level_5"],DeathLootTable:"skyblock:azr_new/creeper_tier1",attributes:[{id:"max_health",base:24.0},{id:"armor",base:5.0},{base:0.27d,id:"movement_speed"}],Health:24.0f,CustomName:'聚爆尾随者'}
particle trial_spawner_detection ~ ~0.4 ~ 0.25 0.4 0.25 0 10

execute as @n[tag=AzrielMob,tag=!AzrielMob_level_ed,tag=AzrielMob_level_2] at @s run scoreboard players set @s AzrielMobLevel 2
execute as @n[tag=AzrielMob,tag=!AzrielMob_level_ed,tag=AzrielMob_level_3] at @s run scoreboard players set @s AzrielMobLevel 3
execute as @n[tag=AzrielMob,tag=!AzrielMob_level_ed,tag=AzrielMob_level_4] at @s run scoreboard players set @s AzrielMobLevel 4
execute as @n[tag=AzrielMob,tag=!AzrielMob_level_ed,tag=AzrielMob_level_5] at @s run scoreboard players set @s AzrielMobLevel 5
execute as @n[tag=AzrielMob,tag=!AzrielMob_level_ed] at @s run tag @s add AzrielMob_level_ed






