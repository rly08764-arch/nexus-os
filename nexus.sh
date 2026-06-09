#!/bin/bash

# الألوان
clear_color='\033[0m'
cyan='\033[1;36m'
green='\033[1;32m'
red='\033[1;31m'
yellow='\033[1;33m'

clear
echo -e "${cyan}=====================================${clear_color}"
echo -e "${cyan}      WELCOME TO NEXUS-OS SYSTEM     ${clear_color}"
echo -e "${cyan}=====================================${clear_color}"
echo ""
echo -e "${yellow}[1]${clear_color} فحص مواصفات الجهاز والسيستم"
echo -e "${yellow}[2]${clear_color} اختبار سرعة الإنترنت"
echo -e "${yellow}[3]${clear_color} تحديث حزم النظام والأمان"
echo -e "${yellow}[4]${clear_color} خروج"
echo ""
read -p "اختر رقم الأداة التي تريدها: " choice

if [ "$choice" == "1" ]; then
    echo -e "\n${green}[*] جاري فحص مواصفات النظام...${clear_color}"
    uname -a
    free -m
elif [ "$choice" == "2" ]; then
    echo -e "\n${green}[*] جاري تحميل أداة اختبار السرعة...${clear_color}"
    apt install speedtest-cli -y && speedtest-cli
elif [ "$choice" == "3" ]; then
    echo -e "\n${green}[*] جاري تحديث الحزم...${clear_color}"
    apt update && apt upgrade -y
    echo -e "${green}[✓] تم التحديث بنجاح!${clear_color}"
elif [ "$choice" == "4" ]; then
    echo -e "\n${red}تم الخروج من Nexus-OS. نراك لاحقاً!${clear_color}"
    exit
else
    echo -e "\n${red}اختيار غير صحيح!${clear_color}"
fi
