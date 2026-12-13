

# 进入 901 就生效，无需等待结局场景加载。只记录本次临时获得一命限制的玩家。
tag @a[tag=azrPlayer,tag=!azr_OneLifeOnly] add azr_BE1_tempLife
tag @a[tag=azrPlayer,tag=!azr_OneLifeOnly] add azr_OneLifeOnly

execute positioned -80118 19 -894 unless entity @n[tag=AzrielMarker_encounter,distance=0..0.5] if entity @a[tag=azrPlayer,distance=..40] if loaded ~ ~ ~ run summon marker ~ ~ ~ {Tags:["AzrielMarker_encounter"]}
execute positioned -80118 19 -894 as @n[tag=AzrielMarker_encounter,distance=0..0.5] at @s run function skyblock:azr/assets/events/stage/ending_1/event


















