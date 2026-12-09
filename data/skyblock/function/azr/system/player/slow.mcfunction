execute if entity @s[tag=!azrRetrieved,tag=AZR_SEAawakened] if score stage Azr_system matches 1.. run function skyblock:azr/lifecycle/jump_to/generic_retrieve

clear @s[gamemode=adventure] #skyblock:azr_clear

execute if block ~ ~-0.2 ~ black_concrete if block ~ ~-1.2 ~ red_concrete run damage @s 9999 fall

#故事模式

execute unless entity @s[x=-79931,y=100,z=0,distance=..10000] run tp @s @p[tag=azrPlayer,x=-79931,y=100,z=0,distance=..10000]


#解锁宝箱
execute if items entity @s weapon.mainhand tripwire_hook at @s anchored eyes run function skyblock:azr/system/player/unlock_chest

#沼泽中毒
execute if score @s AzrPlayer_CurrentArea matches 7 run function skyblock:azr/system/player/map_effect/rock_path_poison_water

#打印剧情
execute if items entity @s container.* skull_banner_pattern run function skyblock:azr/system/player/unlock_story

#DEBUG-错误信息
execute if items entity @s weapon.mainhand *[custom_data~{Error:1b}] run tellraw @a[tag=azrShowDialog] [{text:"\n=============\n"},\
{text:"游戏发生错误，请将此信息截图并发送给管理员以协助解决此错误\n"},\
{text:"\nstage"},{"score":{"name":"stage","objective":"Azr_system"}},\
{text:"\nstageSeconds"},{"score":{"name":"stageSeconds","objective":"Azr_system"}},\
{text:"\nstopSeconds"},{"score":{"name":"stopSeconds","objective":"Azr_system"}},\
{text:"\nplayerCount"},{"score":{"name":"playerCount","objective":"Azr_system"}},\
{text:"\nmobCount"},{"score":{"name":"mobCount","objective":"Azr_system"}},\
{text:"\n=============\n"}]


execute if block ~0.3 ~-2 ~0.3 lava if block ~0.3 ~1 ~0.3 lava run damage @s 50 generic
execute if block ~0.3 ~-2 ~-0.3 lava if block ~0.3 ~1 ~-0.3 lava run damage @s 50 generic
execute if block ~-0.3 ~-2 ~0.3 lava if block ~-0.3 ~1 ~0.3 lava run damage @s 50 generic
execute if block ~-0.3 ~-2 ~-0.3 lava if block ~-0.3 ~1 ~-0.3 lava run damage @s 50 generic


#护身符
# 餐烩石板：仅有石板且存在未加工食物时扫描槽位；食物上的同名标记不算持有石板。
execute if items entity @s container.* minecraft:spire_armor_trim_smithing_template[custom_data~{azr_amulet_nutrition_study:1b}] if items entity @s container.* #skyblock:azr_nutritious_food[!custom_data~{azr_amulet_nutrition_study:1b}] run function skyblock:azr/system/player/skills/amulet/nutrition_study
execute if entity @s[tag=AZS_BoS14] unless items entity @s container.* minecraft:spire_armor_trim_smithing_template[custom_data~{azr_amulet_nutrition_study:1b}] if items entity @s container.* *[custom_data~{azr_amulet_light_angel_5:1b}] if items entity @s container.* #skyblock:azr_nutritious_food[!custom_data~{azr_amulet_nutrition_study:1b}] run function skyblock:azr/system/player/skills/amulet/nutrition_study
execute if items entity @s weapon.offhand *[custom_data~{azr_amulet_pacemaker:1b}] run function skyblock:azr/system/player/skills/amulet/pacemaker_switch_mode_safe
execute if items entity @s weapon.offhand *[custom_data~{azr_amulet_pacemaker_safe:1b}] run function skyblock:azr/system/player/skills/amulet/pacemaker_switch_mode_normal
execute if items entity @s container.* *[custom_data~{azr_amulet_moss_spore:1b}] run tag @s add AzrAmulet_moss_spore
execute if items entity @s[tag=AZS_BoSB13] container.* *[custom_data~{azr_amulet_moss_master:1b}] run tag @s add AzrAmulet_moss_spore
execute if entity @s[tag=AzrAmulet_moss_spore] run function skyblock:azr/system/player/skills/amulet/moss_spore_core
tag @s remove AzrAmulet_moss_spore
execute if items entity @s container.* *[custom_data~{azr_amulet_arrow_savior:1b}] run function skyblock:azr/system/player/skills/amulet/arrow_savior_core
execute if items entity @s weapon.offhand *[custom_data~{azr_amulet_arrow_savior:1b}] run function skyblock:azr/system/player/skills/amulet/arrow_savior_instant
execute if items entity @s hotbar.* *[custom_data~{azr_amulet_fire_drogue:1b}] run function skyblock:azr/system/player/skills/amulet/fire_drogue_core
execute if items entity @s container.* *[custom_data~{azr_amulet_fungus_filament:1b}] run function skyblock:azr/system/player/skills/amulet/fungus_filament_level_calc

tag @s remove AzrStrengthAvailable
execute if items entity @s container.* *[custom_data~{azr_amulet_extraordinary_strength:1b}] run tag @s add AzrStrengthAvailable
execute if entity @s[tag=AZS_BoS17] if items entity @s container.* *[custom_data~{azr_amulet_light_angel_5:1b}] run tag @s add AzrStrengthAvailable
execute if entity @s[tag=!AzrAmulet_extraordinary_strength,tag=AzrStrengthAvailable] if score @s player_health matches ..6 run attribute @s attack_damage modifier add azr_amulet:extraordinary_strength_01 3 add_value
execute if entity @s[tag=!AzrAmulet_extraordinary_strength,tag=AzrStrengthAvailable] if score @s player_health matches ..6 run attribute @s attack_speed modifier add azr_amulet:extraordinary_strength_02 0.2 add_value
execute if entity @s[tag=!AzrAmulet_extraordinary_strength,tag=AzrStrengthAvailable] if score @s player_health matches ..6 run tag @s add AzrAmulet_extraordinary_strength
execute if entity @s[tag=AzrAmulet_extraordinary_strength] unless entity @s[tag=AzrStrengthAvailable] run attribute @s attack_damage modifier remove azr_amulet:extraordinary_strength_01
execute if entity @s[tag=AzrAmulet_extraordinary_strength] unless entity @s[tag=AzrStrengthAvailable] run attribute @s attack_speed modifier remove azr_amulet:extraordinary_strength_02
execute if entity @s[tag=AzrAmulet_extraordinary_strength] unless entity @s[tag=AzrStrengthAvailable] run tag @s remove AzrAmulet_extraordinary_strength
execute if entity @s[tag=AzrAmulet_extraordinary_strength] unless score @s player_health matches ..6 run attribute @s attack_damage modifier remove azr_amulet:extraordinary_strength_01
execute if entity @s[tag=AzrAmulet_extraordinary_strength] unless score @s player_health matches ..6 run attribute @s attack_speed modifier remove azr_amulet:extraordinary_strength_02
execute if entity @s[tag=AzrAmulet_extraordinary_strength] unless score @s player_health matches ..6 run tag @s remove AzrAmulet_extraordinary_strength

tag @s remove AzrStrengthAvailable

#宁芙之爱与宁芙之心
execute if items entity @s[tag=!AzrAmulet_nymph_loved] container.* *[custom_data~{azr_amulet_nymph_love:1b}] if block ~ ~ ~ #skyblock:water run effect give @s water_breathing infinite 0 true
execute if items entity @s[tag=!AzrAmulet_nymph_loved] container.* *[custom_data~{azr_amulet_nymph_love:1b}] if block ~ ~ ~ #skyblock:water run tag @s add AzrAmulet_nymph_loved
execute if entity @s[tag=AzrAmulet_nymph_loved] unless items entity @s container.* *[custom_data~{azr_amulet_nymph_love:1b}] run effect clear @s water_breathing
execute if entity @s[tag=AzrAmulet_nymph_loved] unless block ~ ~ ~ #skyblock:water run tag @s remove AzrAmulet_nymph_loved

execute if items entity @s[tag=!AzrAmulet_nymph_hearted] container.* *[custom_data~{azr_amulet_nymph_heart:1b}] run attribute @s max_health modifier add azr_amulet:nymph_heart 6 add_value
execute if items entity @s[tag=!AzrAmulet_nymph_hearted] container.* *[custom_data~{azr_amulet_nymph_heart:1b}] run tag @s add AzrAmulet_nymph_hearted
execute if entity @s[tag=AzrAmulet_nymph_hearted] unless items entity @s container.* *[custom_data~{azr_amulet_nymph_heart:1b}] run attribute @s max_health modifier remove azr_amulet:nymph_heart
execute if entity @s[tag=AzrAmulet_nymph_hearted] unless items entity @s container.* *[custom_data~{azr_amulet_nymph_heart:1b}] run tag @s remove AzrAmulet_nymph_hearted

#魔力潮汐
execute if items entity @s container.* *[custom_data~{azr_amulet_light_angel_3:1b},!custom_data~{azr_amulet_light_angel_5:1b}] run tag @s add magical_current_pass
execute if score @s Azr_skillPoints matches 19.. if items entity @s container.* *[custom_data~{azr_amulet_light_angel_5:1b}] run tag @s add magical_current_pass
execute if items entity @s container.* *[custom_data~{azr_amulet_magical_current:1b}] run tag @s add magical_current_pass
execute if entity @s[tag=magical_current_pass] run function skyblock:azr/system/player/skills/amulet/magical_current_list
tag @s remove magical_current_pass

execute if items entity @s[tag=AZS_BoS12] container.* *[custom_data~{azr_amulet_light_angel_3:1b}] run tag @s add water_wade_pass
execute if items entity @s[tag=!water_wade_pass] container.* *[custom_data~{azr_amulet_water_wade:1b}] run tag @s add water_wade_pass
execute if entity @s[tag=water_wade_pass] run function skyblock:azr/system/player/skills/amulet/water_wade_core
tag @s remove water_wade_pass

execute if entity @s[tag=AzrAmulet_waterwade_swimspeed] unless items entity @s container.* *[custom_data~{azr_amulet_water_wade:1b}] run attribute @s water_movement_efficiency modifier remove azr_amulet:waterwade_swim_01
execute if entity @s[tag=AzrAmulet_waterwade_swimspeed] unless items entity @s container.* *[custom_data~{azr_amulet_water_wade:1b}] run tag @s remove AzrAmulet_waterwade_swimspeed

execute if items entity @s weapon.offhand *[custom_data~{azr_loginbonus:1b}] run function skyblock:azr/system/player/join_login_bonus_open

execute if score @s AzrSariel_Amulet_generic_damage_taken matches 1.. if items entity @s container.* *[custom_data~{azr_amulet_pollution_diffuser:1b}] run function skyblock:azr/system/player/skills/amulet/pollution_diffuser_core
execute if score stage Azr_system matches ..69 if score @s AzrSariel_Amulet_generic_damage_taken matches 1.. if items entity @s container.* *[custom_data~{azr_amulet_artificial_heart:1b}] positioned -79177 50 -13 unless entity @s[distance=..60] run effect give @s absorption infinite 4 true
execute if score @s AzrSariel_Amulet_generic_damage_taken matches 1.. if items entity @s container.* *[custom_data~{azr_amulet_flower_spike:1b}] run function skyblock:azr/system/player/skills/amulet/flower_spike_core

execute if items entity @s weapon.mainhand *[custom_data~{revival_star:1b}] if entity @s[predicate=skyblock:jump,tag=!revival_star_task] run function skyblock:azr/system/player/skills/amulet/revival_star_task
execute if items entity @s weapon.mainhand *[custom_data~{revival_star:1b}] if entity @s[predicate=!skyblock:jump,tag=revival_star_task] run tag @s remove revival_star_task



#节制天平
execute if score @s[tag=!AzrSariel_Route_Death] AzrSariel_Skill_FanFire matches 1.. run scoreboard players remove @s AzrSariel_Skill_FanFire_cooldown 1
execute if score @s[tag=!AzrSariel_Route_Life] AzrSariel_Skill_ElecBall matches 1.. run scoreboard players remove @s AzrSariel_Skill_ElecBall_cooldown 1
execute if entity @s[tag=AzrSariel_upg6C] run scoreboard players remove @s AzrSariel_Skill_AbsDefend_cooldown 1

#特殊食物
execute if score @s AzrSariel_Food_HardenedCookie matches 1.. run function skyblock:azr/system/player/food_consumption/hardened_cookie_effect
execute if score @s AzrSariel_Food_PowerSalmon matches 1.. run function skyblock:azr/system/player/food_consumption/power_salmon_effect

#出生点
execute if score stage Azr_system matches 1.. positioned -79775 106 -2078 if entity @s[distance=..60] unless entity @a[tag=azrPlayer,distance=60..] run tp @s -79984.03 40.00 -14.00
execute if score stage Azr_system matches 1.. positioned -79775 106 -2078 if entity @s[distance=..60] if entity @a[tag=azrPlayer,distance=60..] run tp @s @p[tag=azrPlayer,distance=60..]
#门y
execute if entity @s[x=-79202,y=20,z=-41,dx=60,dy=26,dz=60] as @s at @s run tp @s ~ 50 ~


#function skyblock:azr/assets/items/others/revival_star

#地区标题area_title
execute at @s run function skyblock:azr/assets/events/stage/area_title_detect
#第四章特殊复活点
execute if score stage Azr_system matches 55..69 at @n[tag=AzrielMob_utility_respawn_anchor,type=marker] run spawnpoint @s ~ ~ ~
execute if score stage Azr_system matches 70 positioned -79765 -17 -177 at @n[tag=AzrielMob_utility_respawn_anchor,type=marker] run spawnpoint @s ~ ~ ~
execute if score stage Azr_system matches 71..76 at @n[tag=AzrielMob_utility_respawn_anchor,type=marker] run spawnpoint @s ~ ~ ~
execute if score stage Azr_system matches 77.. if score @s AzrPlayer_CurrentArea matches 9..10 at @n[tag=AzrielMob_utility_respawn_anchor,type=marker] run spawnpoint @s ~ ~ ~
execute if entity @s[tag=!AzrSariel_Route_Life,tag=!AzrSariel_Route_Death] if score stage Azr_system matches 71.. run tag @s[tag=AzrSariel_Side_Life] add AzrSariel_Route_Life
execute if entity @s[tag=!AzrSariel_Route_Life,tag=!AzrSariel_Route_Death] if score stage Azr_system matches 71.. run tag @s[tag=AzrSariel_Side_Death] add AzrSariel_Route_Death


scoreboard players reset @s AzrSariel_Amulet_generic_damage_taken

execute if items entity @s weapon.offhand *[custom_data~{azr_offhand_function:1b}] run item replace entity @s weapon.offhand with air


#武器状况更新

execute if items entity @s weapon.mainhand #swords unless items entity @s weapon.mainhand *[minecraft:custom_data~{azr_weapon_sword:1b}] run item modify entity @s weapon.mainhand {type:"minecraft:sequence",functions:[{type:"minecraft:set_custom_data",tag:{azr_weapon_sword:1b}},{type:"minecraft:set_components",components:{"minecraft:consumable":{consume_seconds:1000000.0f,animation:"none",has_consume_particles:false}}}]}
execute if items entity @s weapon.mainhand #axes unless items entity @s weapon.mainhand *[minecraft:custom_data~{azr_weapon_axe:1b}] run item modify entity @s weapon.mainhand {type:"minecraft:sequence",functions:[{type:"minecraft:set_custom_data",tag:{azr_weapon_axe:1b}},{type:"minecraft:set_components",components:{"minecraft:consumable":{consume_seconds:1000000.0f,animation:"none",has_consume_particles:false}}}]}
execute if items entity @s weapon.mainhand #hoes unless items entity @s weapon.mainhand *[minecraft:custom_data~{azr_weapon_hoe:1b}] run item modify entity @s weapon.mainhand {type:"minecraft:sequence",functions:[{type:"minecraft:set_custom_data",tag:{azr_weapon_hoe:1b}},{type:"minecraft:set_components",components:{"minecraft:consumable":{consume_seconds:1000000.0f,animation:"none",has_consume_particles:false}}}]}


# 地灵石板
execute if entity @s[tag=azr_moss_master_buff] unless entity @n[type=block_display,tag=azr_moss_master_field,distance=..1.5] run function skyblock:azr/system/player/skills/amulet/moss_master/remove
execute if entity @s[tag=!azr_moss_master_buff] if entity @n[type=block_display,tag=azr_moss_master_field,distance=..1.5] run function skyblock:azr/system/player/skills/amulet/moss_master/add
