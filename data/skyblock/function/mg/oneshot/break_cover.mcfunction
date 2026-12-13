# 26.4 命中时会沿各运动轴回退 0.05 格。先按箭的朝向还原命中点，避免在接缝处拆错格。
$execute if entity @s[y_rotation=0..90,x_rotation=-90..0] positioned ~0.0500001 ~-0.0500001 ~0.0500001 if block ~ ~ ~ minecraft:$(block) run return run setblock ~ ~ ~ air destroy
$execute if entity @s[y_rotation=0..90,x_rotation=0..90] positioned ~0.0500001 ~0.0500001 ~0.0500001 if block ~ ~ ~ minecraft:$(block) run return run setblock ~ ~ ~ air destroy
$execute if entity @s[y_rotation=-90..0,x_rotation=-90..0] positioned ~-0.0500001 ~-0.0500001 ~0.0500001 if block ~ ~ ~ minecraft:$(block) run return run setblock ~ ~ ~ air destroy
$execute if entity @s[y_rotation=-90..0,x_rotation=0..90] positioned ~-0.0500001 ~0.0500001 ~0.0500001 if block ~ ~ ~ minecraft:$(block) run return run setblock ~ ~ ~ air destroy
$execute if entity @s[y_rotation=90..180,x_rotation=-90..0] positioned ~0.0500001 ~-0.0500001 ~-0.0500001 if block ~ ~ ~ minecraft:$(block) run return run setblock ~ ~ ~ air destroy
$execute if entity @s[y_rotation=90..180,x_rotation=0..90] positioned ~0.0500001 ~0.0500001 ~-0.0500001 if block ~ ~ ~ minecraft:$(block) run return run setblock ~ ~ ~ air destroy
$execute if entity @s[y_rotation=-180..-90,x_rotation=-90..0] positioned ~-0.0500001 ~-0.0500001 ~-0.0500001 if block ~ ~ ~ minecraft:$(block) run return run setblock ~ ~ ~ air destroy
$execute if entity @s[y_rotation=-180..-90,x_rotation=0..90] positioned ~-0.0500001 ~0.0500001 ~-0.0500001 if block ~ ~ ~ minecraft:$(block) run return run setblock ~ ~ ~ air destroy

# 箭的俯仰角可能滞后于实际下落方向，没找到时再检查八角，最多破坏一格。
$execute positioned ~0.0500001 ~0.0500001 ~0.0500001 if block ~ ~ ~ minecraft:$(block) run return run setblock ~ ~ ~ air destroy
$execute positioned ~0.0500001 ~0.0500001 ~-0.0500001 if block ~ ~ ~ minecraft:$(block) run return run setblock ~ ~ ~ air destroy
$execute positioned ~0.0500001 ~-0.0500001 ~0.0500001 if block ~ ~ ~ minecraft:$(block) run return run setblock ~ ~ ~ air destroy
$execute positioned ~0.0500001 ~-0.0500001 ~-0.0500001 if block ~ ~ ~ minecraft:$(block) run return run setblock ~ ~ ~ air destroy
$execute positioned ~-0.0500001 ~0.0500001 ~0.0500001 if block ~ ~ ~ minecraft:$(block) run return run setblock ~ ~ ~ air destroy
$execute positioned ~-0.0500001 ~0.0500001 ~-0.0500001 if block ~ ~ ~ minecraft:$(block) run return run setblock ~ ~ ~ air destroy
$execute positioned ~-0.0500001 ~-0.0500001 ~0.0500001 if block ~ ~ ~ minecraft:$(block) run return run setblock ~ ~ ~ air destroy
$execute positioned ~-0.0500001 ~-0.0500001 ~-0.0500001 if block ~ ~ ~ minecraft:$(block) run return run setblock ~ ~ ~ air destroy
