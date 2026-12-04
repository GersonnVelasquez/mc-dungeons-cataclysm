execute if entity @s[y_rotation=-45..45] align xz positioned ~0.5 ~ ~0.5 rotated 0 0 run function kits:colocar
execute if entity @s[y_rotation=45..135] unless entity @s[y_rotation=-45..45] align xz positioned ~0.5 ~ ~0.5 rotated 90 0 run function kits:colocar
execute if entity @s[y_rotation=-135..-45] unless entity @s[y_rotation=-45..45] align xz positioned ~0.5 ~ ~0.5 rotated -90 0 run function kits:colocar
execute unless entity @s[y_rotation=-135..135] align xz positioned ~0.5 ~ ~0.5 rotated 180 0 run function kits:colocar
gamerule commandBlockOutput false
tellraw @s {"text":"Kits listos: cuatro bloques con botón, tres bloques adelante.","color":"green"}
