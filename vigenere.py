alphabet = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz .,!?:;'-+*^<=>@_#$%`()[]{}\"\\\n"

def encrypt(msg, key, alphabet=alphabet):
    return ''.join(alphabet[(alphabet.index(chr) + alphabet.index(key[idx % len(key)])) % len(alphabet)] for idx, chr in enumerate(msg))

print([encrypt(cmd, 'very secret key') for cmd in [
  'say Hello, World!',
  'say This code is encrypted!',
]])
