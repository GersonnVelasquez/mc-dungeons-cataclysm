setblock ^3 ^ ^3 minecraft:command_block{Command:"function kits:avion",TrackOutput:0b}
setblock ^3 ^1 ^3 minecraft:stone_button[face=floor]
summon minecraft:text_display ^3 ^1.6 ^3 {Tags:["kits"],billboard:"center",text:'{"text":"Kit de avión","color":"gold"}'}
setblock ^1 ^ ^3 minecraft:command_block{Command:"function kits:cohetes",TrackOutput:0b}
setblock ^1 ^1 ^3 minecraft:stone_button[face=floor]
summon minecraft:text_display ^1 ^1.6 ^3 {Tags:["kits"],billboard:"center",text:'{"text":"Cohetes","color":"gold"}'}
setblock ^-1 ^ ^3 minecraft:command_block{Command:"function kits:flechas",TrackOutput:0b}
setblock ^-1 ^1 ^3 minecraft:stone_button[face=floor]
summon minecraft:text_display ^-1 ^1.6 ^3 {Tags:["kits"],billboard:"center",text:'{"text":"Flechas","color":"gold"}'}
setblock ^-3 ^ ^3 minecraft:command_block{Command:"function kits:hierro",TrackOutput:0b}
setblock ^-3 ^1 ^3 minecraft:stone_button[face=floor]
summon minecraft:text_display ^-3 ^1.6 ^3 {Tags:["kits"],billboard:"center",text:'{"text":"Set de hierro","color":"gold"}'}
