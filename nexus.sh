#!/bin/bash
clear
echo -e "\e[1;34m========================================\e[0m"
echo -e "\e[1;36m       WELCOME TO NEXUS-OS SYSTEM       \e[0m"
echo -e "\e[1;34m========================================\e[0m"
echo -e "\e[1;32m[*] Starting system optimization...\e[0m"
sleep 2

# تحديث الحزم تلقائياً للمستخدم
apt update && apt upgrade -y

echo -e "\e[1;32m[✓] Nexus-OS is ready for action!\e[0m"
