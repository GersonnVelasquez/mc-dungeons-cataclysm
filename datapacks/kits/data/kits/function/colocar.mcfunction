kill @e[type=minecraft:text_display,tag=kits,distance=..8]
fill ^5 ^1 ^3 ^-5 ^1 ^3 minecraft:air replace minecraft:stone_button
fill ^5 ^ ^3 ^-5 ^ ^3 minecraft:air replace minecraft:command_block
setblock ^4 ^ ^3 minecraft:command_block{Command:"function kits:avion",TrackOutput:0b}
setblock ^4 ^1 ^3 minecraft:stone_button[face=floor]
summon minecraft:text_display ^4 ^1.6 ^3 {Tags:["kits"],billboard:"center",text:'{"text":"Kit de avión","color":"gold"}'}
setblock ^2 ^ ^3 minecraft:command_block{Command:"function kits:cohetes",TrackOutput:0b}
setblock ^2 ^1 ^3 minecraft:stone_button[face=floor]
summon minecraft:text_display ^2 ^1.6 ^3 {Tags:["kits"],billboard:"center",text:'{"text":"Cohetes","color":"gold"}'}
setblock ^ ^ ^3 minecraft:command_block{Command:"function kits:flechas",TrackOutput:0b}
setblock ^ ^1 ^3 minecraft:stone_button[face=floor]
summon minecraft:text_display ^ ^1.6 ^3 {Tags:["kits"],billboard:"center",text:'{"text":"Flechas","color":"gold"}'}
setblock ^-2 ^ ^3 minecraft:command_block{Command:"function kits:carbon",TrackOutput:0b}
setblock ^-2 ^1 ^3 minecraft:stone_button[face=floor]
summon minecraft:text_display ^-2 ^1.6 ^3 {Tags:["kits"],billboard:"center",text:'{"text":"Carbón","color":"gold"}'}
setblock ^-4 ^ ^3 minecraft:command_block{Command:"function kits:hierro",TrackOutput:0b}
setblock ^-4 ^1 ^3 minecraft:stone_button[face=floor]
summon minecraft:text_display ^-4 ^1.6 ^3 {Tags:["kits"],billboard:"center",text:'{"text":"Set de hierro","color":"gold"}'}
