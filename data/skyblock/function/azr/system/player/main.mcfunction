# execute as @s[tag=MG_AZR0PT] at @s run tag @e[distance=..5,tag=AzrielMob] add MG_AZR0PT
# execute store result score @s AzrSlotRecord_temp run data get entity @s SelectedItemSlot


# 人工心脏结局：丢弃旧锚点菜单点击。离线错过结局收尾的玩家上线后也要解除临时限制。
execute if score stage Azr_system matches 901 run scoreboard players set @s[scores={Azr_Shop=40001..49999}] Azr_Shop 0
execute if entity @s[tag=azr_BE1_tempLife] unless score stage Azr_system matches 901 unless score stage Azr_system matches 112..190 run tag @s remove azr_OneLifeOnly
execute if entity @s[tag=azr_BE1_tempLife] unless score stage Azr_system matches 901 run tag @s remove azr_BE1_tempLife

# update spawnpoint
#execute as @s[tag=azrUpdateSpawnPoint] at @s unless block ~ ~-0.1 ~ air if block ~ ~ ~ air if block ~ ~1 ~ air run spawnpoint @s ~ ~ ~
#execute as @s[tag=azrUpdateSpawnPoint] at @s unless block ~ ~-0.1 ~ air if block ~ ~ ~ air if block ~ ~1 ~ air run tag @s remove azrUpdateSpawnPoint
execute as @s at @s if block ~ ~-0.5 ~ creaking_heart run function skyblock:azr/system/player/updatespawnpoint
execute as @s[tag=!azrPlayer_respawnanchor_standingabove] at @s if items entity @s container.* *[custom_data~{azr_amulet_transportation:1b}] if entity @n[tag=AzrielMob_utility_respawn_anchor,distance=..2.5,tag=!AzrielMob_utility_respawn_anchor_teleport_disabled] run function skyblock:azr/system/shop/reader_transportation
execute as @s[tag=!azrPlayer_respawnanchor_standingabove] at @s if entity @s[tag=AZS_BoSB23] unless items entity @s container.* *[custom_data~{azr_amulet_transportation:1b}] if items entity @s container.* *[custom_data~{azr_amulet_light_angel_5:1b}] if entity @n[tag=AzrielMob_utility_respawn_anchor,distance=..2.5,tag=!AzrielMob_utility_respawn_anchor_teleport_disabled] run function skyblock:azr/system/shop/reader_transportation
execute as @s[tag=azrPlayer_respawnanchor_standingabove] at @s unless block ~ ~-0.5 ~ creaking_heart unless entity @n[tag=AzrielMob_utility_respawn_anchor,distance=..3.2] run tag @s remove azrPlayer_respawnanchor_standingabove

# 商店系统
execute as @s[scores={Azr_skillPoints=1..}] at @s run function skyblock:azr/system/shop/core
execute as @s[scores={Azr_Shop=84301..8439999}] run function skyblock:azr/system/shop/purchase
execute as @s[scores={Azr_Shop=8900101..8900199}] run function skyblock:azr/system/player/skills/chainkill/assign
execute as @s[scores={Azr_Shop=30001..39999}] run function skyblock:azr/system/conversation_list

execute if items entity @s container.* *[custom_data~{azr_amulet_transportation:1b}] run tag @s add transportation_pass
execute if entity @s[tag=AZS_BoSB23] unless items entity @s container.* *[custom_data~{azr_amulet_transportation:1b}] if items entity @s container.* *[custom_data~{azr_amulet_light_angel_5:1b}] run tag @s add transportation_pass
execute if score @s Azr_skillPoints matches 53.. run tag @s add transportation_pass


execute as @s[scores={Azr_Shop=40001..49999}] if block ~ ~-0.8 ~ creaking_heart if entity @s[tag=transportation_pass] unless score stage Azr_system matches 101 unless score stage Azr_system matches 113 run function skyblock:azr/system/transportation_list
execute as @s[scores={Azr_Shop=40001..49999}] if entity @n[tag=AzrielMob_utility_respawn_anchor,distance=..3.2] if entity @s[tag=transportation_pass] run function skyblock:azr/system/transportation_list
tag @s remove transportation_pass

# 背包管理器
#execute as @s[tag=azrPlayer] run function skyblock:azr/inventory_manager


# 机械弩
execute if items entity @s weapon.mainhand crossbow[custom_data~{crossbow_v71:1b}] if items entity @s container.* *[custom_data~{crossbow_arrow:1b}] unless data entity @s SelectedItem.components."minecraft:charged_projectiles"[{id:"minecraft:arrow"}] run function skyblock:azr/system/player/weapons/crossbow/reload
# 索命连击
execute at @s run function skyblock:azr/system/player/skills/chainkill/chain_kill_charge
# 残城箭影
#execute at @s[tag=hasSkills,tag=azr_skills_arrow] run function skyblock:azr/system/player/skills/arrow/main

# 死亡检测
execute as @s[scores={AzrTimerReviving=1..}] at @s run function skyblock:azr/system/player/revive_delay
execute as @s[scores={Azr_forceDeath=1..}] at @s run function skyblock:azr/system/player/die
execute as @s[scores={Azr_isDead=1..}] at @s run function skyblock:azr/system/player/die

# 结束游戏
# 对局不匹配时强制杀死玩家
execute unless score @s Azr_startCount = Pointer Azr_startCount run function skyblock:azr/lifecycle/endgame/quit_game

# scoreboard players operation @s AzrSlotRecord = @s AzrSlotRecord_temp

#护身符
execute at @s if entity @n[tag=AzrielMob,distance=0..8] if items entity @s container.* *[custom_data~{azr_amulet_heart_rate_monitor:1b}] run function skyblock:azr/system/player/skills/amulet/heart_rate_monitor_core
execute if items entity @s[predicate=skyblock:sneak] container.* *[custom_data~{azr_amulet_greed_board:1b}] run function skyblock:azr/system/player/skills/amulet/greed_board_core
execute if items entity @s container.* *[custom_data~{azr_amulet_pacemaker:1b}] run function skyblock:azr/system/player/skills/amulet/pacemaker_core
execute if items entity @s container.* *[custom_data~{azr_amulet_pacemaker_safe:1b}] run function skyblock:azr/system/player/skills/amulet/pacemaker_safe_core
execute if items entity @s container.* *[custom_data~{azr_amulet_flower_wall:1b}] run function skyblock:azr/system/player/skills/amulet/flower_wall_core
execute if items entity @s container.* *[custom_data~{azr_amulet_flower_wall_fire:1b}] run function skyblock:azr/system/player/skills/amulet/flower_wall_fire_core

execute if items entity @s hotbar.* *[custom_data~{azr_amulet_double_arrow:1b}] run function skyblock:azr/system/player/skills/amulet/double_arrow_core

execute if items entity @s container.* *[custom_data~{azr_amulet_stay_float:1b}] run tag @s add stay_float_pass
execute if items entity @s[tag=AZS_BoS11] container.* *[custom_data~{azr_amulet_stay_float_attack:1b}] run tag @s add stay_float_pass
execute if items entity @s[tag=AZS_BoS11,tag=AZS_BoSB22] container.* *[custom_data~{azr_amulet_light_angel_4:1b}] run tag @s add stay_float_pass
execute if entity @s[tag=stay_float_pass] at @s run function skyblock:azr/system/player/skills/amulet/stay_float_core_version3

tag @s remove stay_float_pass

execute if items entity @s hotbar.* *[custom_data~{azr_amulet_axe_vortex:1b}] run function skyblock:azr/system/player/skills/amulet/axe_vortex_core
execute if entity @s[tag=AzrSariel_Amulet_AxeVortex_SweepRatio] if entity @s[predicate=!skyblock:left,predicate=!skyblock:right] run function skyblock:azr/system/player/skills/amulet/axe_vortex_unload
execute if entity @s[tag=AzrSariel_Amulet_AxeVortex_SweepRatio] unless items entity @s hotbar.* *[custom_data~{azr_amulet_axe_vortex:1b}] run function skyblock:azr/system/player/skills/amulet/axe_vortex_unload
execute if items entity @s container.* *[custom_data~{azr_amulet_moss_grow:1b}] run function skyblock:azr/system/player/skills/amulet/moss_grow_core
execute if items entity @s hotbar.* *[custom_data~{azr_amulet_assassinate:1b}] run function skyblock:azr/system/player/skills/amulet/assassinate_core
execute if items entity @s container.* *[custom_data~{azr_amulet_assassinate:1b}] run function skyblock:azr/system/player/skills/amulet/assassinate_sneak_speed

#攒善

execute if items entity @s container.* *[custom_data~{azr_amulet_arrow_tripler:1b}] run tag @s add arrow_tripler_pass
execute if items entity @s[tag=AZS_BoS15] container.* *[custom_data~{azr_amulet_arrow_master:1b}] run tag @s add arrow_tripler_pass
execute if entity @s[tag=arrow_tripler_pass] run function skyblock:azr/system/player/skills/amulet/arrow_tripler

execute if items entity @s container.* *[custom_data~{azr_amulet_sprint_double:1b}] run tag @s add sprint_double_pass
execute if items entity @s container.* *[custom_data~{azr_amulet_back_dodge:1b}] run tag @s add back_dodge_pass
execute if items entity @s container.* *[custom_data~{azr_amulet_down_kick:1b}] run tag @s add down_kick_pass
execute if items entity @s[tag=AZS_BoS05] container.* *[custom_data~{azr_amulet_light_angel:1b}] run tag @s add sprint_double_pass
execute if items entity @s[tag=AZS_BoSB01] container.* *[custom_data~{azr_amulet_light_angel:1b}] run tag @s add back_dodge_pass
execute if items entity @s[tag=AZS_BoS22] container.* *[custom_data~{azr_amulet_light_angel:1b}] run tag @s add down_kick_pass
execute if entity @n[tag=AzrielMob_sonic_eye_lord,distance=..200] run tag @s remove down_kick_pass
execute if entity @s[tag=sprint_double_pass] unless block ~ ~ ~ #skyblock:water run function skyblock:azr/system/player/skills/amulet/sprint_double_core
execute if entity @s[tag=back_dodge_pass] unless block ~ ~ ~ #skyblock:water run function skyblock:azr/system/player/skills/amulet/back_dodge_core
execute if entity @s[tag=down_kick_pass] at @s run function skyblock:azr/system/player/skills/amulet/down_kick_core
tag @s remove sprint_double_pass
tag @s remove back_dodge_pass
tag @s remove down_kick_pass

execute if items entity @s container.* *[custom_data~{azr_amulet_jump_boost:1b}] run tag @s add jump_boost_pass
execute if items entity @s[tag=AZS_BoS09] container.* *[custom_data~{azr_amulet_light_angel_2:1b}] run tag @s add jump_boost_pass
execute if entity @s[tag=jump_boost_pass] run function skyblock:azr/system/player/skills/amulet/jump_boost_core
tag @s remove jump_boost_pass
execute if items entity @s container.* *[custom_data~{azr_amulet_front_slash:1b}] run function skyblock:azr/system/player/skills/amulet/front_slash_core
execute if items entity @s[tag=AZS_BoSB12] container.* *[custom_data~{azr_amulet_multiweapon:1b}] run function skyblock:azr/system/player/skills/amulet/front_slash_core
execute if entity @s[tag=AZS_BoSB12] if score @s Azr_skillPoints matches 20.. unless items entity @s container.* *[custom_data~{azr_amulet_multiweapon:1b}] unless items entity @s container.* *[custom_data~{azr_amulet_front_slash:1b}] if items entity @s container.* *[custom_data~{azr_amulet_light_angel_5:1b}] run function skyblock:azr/system/player/skills/amulet/front_slash_core


execute unless score stage Azr_system matches 41..76 unless score stage Azr_system matches 101..102 unless score stage Azr_system matches 901 if items entity @s weapon.mainhand *[custom_data~{revival_star:1b}] if entity @s[predicate=skyblock:left,predicate=skyblock:right] run function skyblock:azr/system/player/skills/amulet/revival_star_teleport
execute if score stage Azr_system matches 901 if score @s AzrSariel_Amulet_RevivalStar_teleport matches 1.. unless entity @s[predicate=skyblock:forward,predicate=skyblock:backward] run scoreboard players set @s AzrSariel_Amulet_RevivalStar_teleport 0
execute if items entity @s weapon.mainhand *[custom_data~{revival_star:1b}] if entity @s[predicate=skyblock:forward,predicate=skyblock:backward] run function skyblock:azr/system/player/skills/amulet/revival_star_quitgame
execute if items entity @s weapon.mainhand *[custom_data~{revival_star:1b}] unless entity @s[predicate=skyblock:left,predicate=skyblock:right] unless entity @s[predicate=skyblock:forward,predicate=skyblock:backward] run scoreboard players set @s AzrSariel_Amulet_RevivalStar_teleport 0

execute if items entity @s weapon.mainhand *[custom_data~{revival_star:1b}] if entity @s[predicate=skyblock:sneak,tag=!revival_star_callmate] unless score @s AzrSariel_Amulet_RevivalStar_Callmate matches 1.. run scoreboard players set @s AzrSariel_Amulet_RevivalStar_Callmate 60
execute if score @s AzrSariel_Amulet_RevivalStar_Callmate matches 1.. run function skyblock:azr/system/player/skills/amulet/revival_star_callmate

execute if score @s AzrSariel_Amulet_LaserDrag_timer matches 1.. run function skyblock:azr/system/player/skills/amulet/laser_drag_core
execute if items entity @s container.* *[custom_data~{azr_amulet_wind_shear:1b}] run function skyblock:azr/system/player/skills/amulet/wind_shear_core

execute if items entity @s container.* *[custom_data~{azr_amulet_water_ripple:1b}] run function skyblock:azr/system/player/skills/amulet/water_ripple_core
#衔涓
execute if items entity @s container.* *[custom_data~{azr_amulet_water_arrow:1b}] run tag @s add water_arrow_pass
execute if items entity @s[tag=AZS_BoS13] container.* *[custom_data~{azr_amulet_arrow_master:1b}] run tag @s add water_arrow_pass
execute if entity @s[tag=water_arrow_pass] run function skyblock:azr/system/player/skills/amulet/water_arrow_core
#AzrSariel_Amulet_WaterRipple_cooldown


execute if items entity @s container.* *[custom_data~{azr_amulet_multiweapon:1b}] run function skyblock:azr/system/player/skills/amulet/multiweapon_bonus
execute if score @s Azr_skillPoints matches 20.. unless items entity @s container.* *[custom_data~{azr_amulet_multiweapon:1b}] if items entity @s container.* *[custom_data~{azr_amulet_light_angel_5:1b}] run function skyblock:azr/system/player/skills/amulet/multiweapon_bonus
execute if items entity @s container.* *[custom_data~{azr_amulet_multiweapon:1b}] if score @s AzrSariel_Amulet_generic_damage_dealt matches 1.. run function skyblock:azr/system/player/skills/amulet/multiweapon_core
execute if score @s Azr_skillPoints matches 20.. unless items entity @s container.* *[custom_data~{azr_amulet_multiweapon:1b}] if items entity @s container.* *[custom_data~{azr_amulet_light_angel_5:1b}] if score @s AzrSariel_Amulet_generic_damage_dealt matches 1.. run function skyblock:azr/system/player/skills/amulet/multiweapon_core


#节制天平
execute if entity @s[tag=AzrSariel_upg6C,scores={AzrSariel_Skill_AbsDefend_cooldown=..1}] run function skyblock:azr/system/player/damage_bonus/effect/absdefend
execute if score @s AzrSariel_Skill_ContactDmg matches 1.. run scoreboard players remove @s AzrSariel_Skill_ContactDmg_cooldown 1
execute if entity @s[tag=!AzrSariel_Route_Death,scores={AzrSariel_Skill_ContactDmg=1..,AzrSariel_Skill_ContactDmg_cooldown=..0}] if entity @n[tag=AzrielMob,distance=0..1.5] run function skyblock:azr/system/player/damage_bonus/effect/contactdmg


execute if score @s[tag=!AzrSariel_Route_Death] AzrSariel_Skill_FlowerReason_condition matches 6.. run function skyblock:azr/system/player/damage_bonus/effect/biomagnet
execute if score @s[tag=!AzrSariel_Route_Death] AzrSariel_Skill_FlowerReason_condition matches 6.. run function skyblock:azr/system/player/damage_bonus/effect/flowerreason
execute if score @s[tag=!AzrSariel_Route_Life] AzrSariel_Skill_SlowRing matches 1.. run scoreboard players remove @s AzrSariel_Skill_SlowRing_cooldown 1
execute if score @s[tag=!AzrSariel_Route_Life] AzrSariel_Skill_SlowRing matches 1.. if score @s AzrSariel_Skill_SlowRing_cooldown matches ..0 run function skyblock:azr/system/player/damage_bonus/effect/slowring

#弹反
execute if items entity @s weapon.offhand #swords run function skyblock:azr/system/player/weapon_skill/parry/if
execute if items entity @s weapon.offhand #axes run function skyblock:azr/system/player/weapon_skill/parry/if
execute if items entity @s weapon.offhand #hoes run function skyblock:azr/system/player/weapon_skill/parry/if
execute if items entity @s container.* *[custom_data~{azr_amulet_parry_master:1b}] if items entity @s weapon.offhand bow run function skyblock:azr/system/player/weapon_skill/parry/if
execute if score @s AzrSariel_Amulet_Parry_cooldown matches 10.. run function skyblock:azr/system/player/weapon_skill/parry/wait


#一次性打火石
execute if score @s AzrSariel_Amulet_generic_damage_dealt matches 1.. if items entity @s weapon.mainhand *[custom_data~{instant_spark:1b}] run function skyblock:azr/system/player/damage_bonus/effect/item_instant_spark
#多重射击额外消耗
execute if entity @s[tag=arrow_tripler_pass] if score @s AzrSariel_Amulet_generic_use_bow matches 1.. if score @s AzrSariel_Amulet_ArrowSavior_state matches 1..2 run scoreboard players remove @s AzrSariel_Amulet_ArrowSavior_count 2

#负面影响事件
execute if score @s AzrEvent_affected_quake_medium matches 1.. run function skyblock:azr/assets/events/effects/affected_quake_medium


scoreboard players reset @s AzrSariel_Amulet_generic_damage_dealt
scoreboard players reset @s AzrSariel_Amulet_generic_use_bow

tag @s remove arrow_tripler_pass
tag @s remove water_arrow_pass


scoreboard players remove @s azr_weapon_rightclick_cooldown 1
scoreboard players remove @s[scores={azr_weapon_rightclick_chainkill_load=-1..}] azr_weapon_rightclick_chainkill_load 1
