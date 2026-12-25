#!/usr/bin/env -S bash

names=(Black Red Green Yellow Blue Purple Cyan White DarkGray LightRed LightGreen LightYellow LightBlue LightPurple LightCyan White)
for i in {0..15}; do
    printf "\e[48;5;${i}m  %2d  \e[0m %-12s " "$i" "${names[$i]}"
    [ $(( (i + 1) % 4 )) -eq 0 ] && echo
done
echo
printf "\e[39;49m  FG  \e[0m %-12s " "Default fg"
printf "\e[7;39;49m  BG  \e[0m %-12s\n" "Default bg"
