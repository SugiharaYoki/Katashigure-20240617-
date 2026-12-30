

#开场
execute positioned -79762 -18 -179 unless entity @n[tag=AzrielMarker_encounter,distance=0..0.5] if entity @a[tag=azrPlayer,distance=..9] if loaded ~ ~ ~ run summon marker ~ ~ ~ {Tags:["AzrielMarker_encounter"]}
execute unless score AzrDeath constant matches 1 if score stage Azr_system matches ..75 positioned -79762 -18 -179 as @n[tag=AzrielMarker_encounter,distance=0..0.5] at @s run function skyblock:azr/assets/events/stage/chapter_4/afterward/conv_opening_life
execute if score AzrDeath constant matches 1 if score stage Azr_system matches ..75 positioned -79762 -18 -179 as @n[tag=AzrielMarker_encounter,distance=0..0.5] at @s run function skyblock:azr/assets/events/stage/chapter_4/afterward/conv_opening_death


#结束
execute if score stage Azr_system matches ..76 positioned -79641 53 -737 unless entity @n[tag=AzrielMarker_encounter,distance=0..0.5] if entity @a[tag=azrPlayer,distance=..9] if loaded ~ ~ ~ run summon marker ~ ~ ~ {Tags:["AzrielMarker_encounter"]}
execute if score stage Azr_system matches ..76 positioned -79641 53 -737 as @n[tag=AzrielMarker_encounter,distance=0..0.5] at @s run function skyblock:azr/assets/events/stage/chapter_4/afterward/conv_ending












