hex=$(sed 's/;.*//' hand.hex | tr -d ' \t\r\n')
printf '%b' "$(echo "$hex" | sed 's/../\\x&/g')" > hand.bin

chmod +x hand.bin
./hand.bin           # Happy New Year 2027
echo $?              # 0