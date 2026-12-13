# 仅处理实际命中的材质。默认方块状态可能直接保存为字符串，非默认状态带 id。
tag @s add OneShotLanded
execute if data entity @s {inBlockState:{id:"minecraft:mangrove_leaves"}} run return run function skyblock:mg/oneshot/break_cover {block:"mangrove_leaves"}
execute if data entity @s {inBlockState:"minecraft:mangrove_leaves"} run return run function skyblock:mg/oneshot/break_cover {block:"mangrove_leaves"}

# 树根消耗两种箭，木板只消耗光灵箭。只移除命中的这支箭。
execute if data entity @s {inBlockState:"minecraft:mangrove_roots"} run tag @s add OneShotRoot
execute if data entity @s {inBlockState:{id:"minecraft:mangrove_roots"}} run tag @s add OneShotRoot
execute if entity @s[tag=OneShotRoot] run function skyblock:mg/oneshot/break_cover {block:"mangrove_roots"}
execute if entity @s[tag=OneShotRoot] run return run kill @s
execute if entity @s[type=spectral_arrow] if data entity @s {inBlockState:"minecraft:mangrove_planks"} run function skyblock:mg/oneshot/break_cover {block:"mangrove_planks"}
execute if entity @s[type=spectral_arrow] if data entity @s {inBlockState:"minecraft:mangrove_planks"} run kill @s
