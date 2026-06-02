#!/bin/bash
# Author  : @ALIF101XL
# License : MIT Indonesia
# Focus   : eLearning IT
# =========================================================
# Caesar Cipher Tool
# Encode & Decode Caesar Cipher
# Support:
# 1. Encrypt
# 2. Decrypt
# 3. Brute Force
# 4. Auto Detect
# 5. ROT13
# 6. Hacker Style Output
#
# Usage:
# ./caesarcipher.sh -m encrypt -s 3 -i pesan.txt -o hasil.txt
# ./caesarcipher.sh -m decrypt -s 3 -i pesan.txt -o hasil.txt
# ./caesarcipher.sh -m bruteforce -i pesan.txt -o hasil.txt
# ./caesarcipher.sh -m autodetect -i pesan.txt
# ./caesarcipher.sh -m rot13 -i pesan.txt
# =========================================================

RED = "\e[31m"
GREEN = "\e[32m"
CYAN = "\e[36m"
YELLOW = "\e[33m"
RESET = "\e[0m"

banner() {
  echo -e "$ {
    CYAN
  }"
  echo "======================================="
  echo "        Caesar Cipher Tool"
  echo "======================================="
  echo -e "$ {
    RESET
  }"
}

usage() {
  echo "Usage:"
  echo "./caesarcipher.sh -m [mode] -i input.txt -o output.txt -s shift"
  echo ""
  echo "Modes:"
  echo " encrypt      Encrypt text"
  echo " decrypt      Decrypt text"
  echo " bruteforce   Try all shifts"
  echo " autodetect   Auto detect readable text"
  echo " rot13        ROT13 mode"
  echo ""
  echo "Options:"
  echo " -i   Input file"
  echo " -o   Output file"
  echo " -s   Shift number"
  echo ""
  exit 1
}

encrypt_decrypt() {
  local text = "$1"
  local shift = "$2"
  local mode = "$3"

  result = ""

  if ["$mode" == "decrypt"]; then
  shift = $((26 - shift))
  fi

  for ((i = 0; i < $ {
    #text
  }; i++)); do
  char = "$ {
    text:$i:1
  }"

  if [["$char" =~ [A-Z]]]; then
  ascii = $(printf "%d" "'$char")
  new = $(((ascii - 65 + shift) % 26 + 65))
  result += $(printf "\\$(printf '%03o' "$new")")

  elif [["$char" =~ [a-z]]]; then
  ascii = $(printf "%d" "'$char")
  new = $(((ascii - 97 + shift) % 26 + 97))
  result += $(printf "\\$(printf '%03o' "$new")")

  else
    result += "$char"
  fi
  done

  echo "$result"
}

bruteforce() {
  local text = "$1"

  for shift in {
    1..25
  }; do
  echo "[SHIFT $shift]"
  encrypt_decrypt "$text" "$shift" decrypt
  echo ""
  done
}

autodetect() {
  local text = "$1"

  echo -e "$ {
    GREEN
  }Possible readable outputs:$ {
    RESET
  }"
  echo ""

  for shift in {
    1..25
  }; do
  result = $(encrypt_decrypt "$text" "$shift" decrypt)

  if echo "$result" | grep -qiE "the|hello|password|admin|login|anda|yang|saya"; then
  echo "[SHIFT $shift]"
  echo "$result"
  echo ""
  fi
  done
}

rot13() {
  local text = "$1"
  encrypt_decrypt "$text" 13 encrypt
}

hacker_output() {
  echo -e "$ {
    GREEN
  }"
  echo "[+] Initializing Caesar Cipher Engine..."
  sleep 1
  echo "[+] Loading Crypto Module..."
  sleep 1
  echo "[+] Access Granted..."
  sleep 1
  echo -e "$ {
    RESET
  }"
}

# ==============================
# Parse Arguments
# ==============================

while getopts "m:i:o:s:" opt; do
case $opt in
  m) MODE = "$OPTARG" ;;
i) INPUT = "$OPTARG" ;;
o) OUTPUT = "$OPTARG" ;;
s) SHIFT = "$OPTARG" ;;
*) usage ;;
esac
done

banner

if [-z "$MODE"] || [-z "$INPUT"]; then
usage
fi

if [! -f "$INPUT"]; then
echo -e "$ {
RED
}Input file not found!$ {
RESET
}"
exit 1
fi

TEXT = $(cat "$INPUT")

case "$MODE" in

encrypt)
if [-z "$SHIFT"]; then
echo "Shift required!"
exit 1
fi

hacker_output

RESULT = $(encrypt_decrypt "$TEXT" "$SHIFT" encrypt)

if [-n "$OUTPUT"]; then
echo "$RESULT" > "$OUTPUT"
echo -e "$ {
GREEN
}Encrypted saved to $OUTPUT$ {
RESET
}"
else
echo "$RESULT"
fi
;;

decrypt)
if [-z "$SHIFT"]; then
echo "Shift required!"
exit 1
fi

hacker_output

RESULT = $(encrypt_decrypt "$TEXT" "$SHIFT" decrypt)

if [-n "$OUTPUT"]; then
echo "$RESULT" > "$OUTPUT"
echo -e "$ {
GREEN
}Decrypted saved to $OUTPUT$ {
RESET
}"
else
echo "$RESULT"
fi
;;

bruteforce)
RESULT = $(bruteforce "$TEXT")

if [-n "$OUTPUT"]; then
echo "$RESULT" > "$OUTPUT"
echo -e "$ {
GREEN
}Bruteforce results saved to $OUTPUT$ {
RESET
}"
else
echo "$RESULT"
fi
;;

autodetect)
autodetect "$TEXT"
;;

rot13)
RESULT = $(rot13 "$TEXT")

if [-n "$OUTPUT"]; then
echo "$RESULT" > "$OUTPUT"
echo -e "$ {
GREEN
}ROT13 result saved to $OUTPUT$ {
RESET
}"
else
echo "$RESULT"
fi
;;

*)
usage
;;

esac