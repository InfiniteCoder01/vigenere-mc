# get key char
execute store result score flag vigenere run data get storage vigenere:data key2
execute if score flag vigenere matches 0 run data modify storage vigenere:data key2 set from storage vigenere:data key
data modify storage vigenere:data chr set string storage vigenere:data key2 0 1
data modify storage vigenere:data key2 set string storage vigenere:data key2 1

# get key ord
scoreboard players set ord vigenere 0
function str:alphabet
function str:ord
scoreboard players operation offset vigenere = ord vigenere

# get encrypted char
data modify storage vigenere:data chr set string storage vigenere:data encrypted 0 1
data modify storage vigenere:data encrypted set string storage vigenere:data encrypted 1

# get encrypted char ord
scoreboard players set ord vigenere 0
function str:alphabet
function str:ord

# decrypt char
scoreboard players operation ord vigenere -= offset vigenere
scoreboard players operation ord vigenere %= alphabet vigenere

# append char
execute store result storage vigenere:data ord int 1 run scoreboard players get ord vigenere
execute if score ord vigenere matches ..88 run function str:unord with storage vigenere:data

# special chars (91 is for "\n"); they don't work, because of the nature of append function
execute if score ord vigenere matches 89 run data modify storage vigenere:data chr set value "\\\""
execute if score ord vigenere matches 90 run data modify storage vigenere:data chr set value "\\\\"
execute if score ord vigenere matches 91 run data modify storage vigenere:data chr set value "\\n"

function str:append with storage vigenere:data

# loop
execute store result score flag vigenere run data get storage vigenere:data encrypted
execute if score flag vigenere matches 1.. run function vigenere:loop
