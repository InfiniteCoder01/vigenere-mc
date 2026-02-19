data modify storage vigenere:data test_chr set string storage vigenere:data alphabet 0 1
execute store success score flag vigenere run data modify storage vigenere:data test_chr set from storage vigenere:data chr
execute if score flag vigenere matches 0 run return 0
scoreboard players add ord vigenere 1
data modify storage vigenere:data alphabet set string storage vigenere:data alphabet 1
function str:ord
