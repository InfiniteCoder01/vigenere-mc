execute unless data storage vigenere:data code[0] run return 0
data modify storage vigenere:data encrypted set string storage vigenere:data code[0]
function vigenere:decrypt
function vigenere:_execute with storage vigenere:data
data remove storage vigenere:data code[0]
