# get alphabet length
function str:alphabet
execute store result score alphabet vigenere run data get storage vigenere:data alphabet

# decrypt
data modify storage vigenere:data decrypted set value ""
function vigenere:loop

# cleanup
scoreboard players reset ord vigenere
scoreboard players reset offset vigenere
scoreboard players reset flag vigenere
scoreboard players reset alphabet vigenere
data remove storage vigenere:data ord
data remove storage vigenere:data chr
data remove storage vigenere:data test_chr
data remove storage vigenere:data alphabet
data remove storage vigenere:data key2
