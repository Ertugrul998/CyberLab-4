#!/bin/bash

while true
do
clear

echo "============================================="
echo "       CYBERLAB-4 | MODÜL 21-30"
echo "============================================="
echo
echo "21) Process Viewer"
echo "22) Process Search"
echo "23) Kill Process"
echo "24) Running Services"
echo "25) Disk Usage"
echo "26) Memory Usage"
echo "27) CPU Information"
echo "28) Mounted File Systems"
echo "29) User & Group Information"
echo "30) System Uptime"
echo
echo "0) Exit"
echo
read -p "Select: " secim

case $secim in

21)
    clear
    echo "======================================"
    echo "         PROCESS VIEWER"
    echo "======================================"
    ps aux | less
    ;;

22)
    clear
    echo "======================================"
    echo "         PROCESS SEARCH"
    echo "======================================"
    read -p "Aranacak proses: " proc
    ps aux | grep "$proc"
    ;;

23)
    clear
    echo "======================================"
    echo "          KILL PROCESS"
    echo "======================================"
    read -p "PID: " pid
    kill "$pid"
    echo "İşlem sonlandırıldı."
    ;;

24)
    clear
    echo "======================================"
    echo "       RUNNING SERVICES"
    echo "======================================"
    systemctl list-units --type=service --state=running | less
    ;;

25)
    clear
    echo "======================================"
    echo "          DISK USAGE"
    echo "======================================"
    df -h
    ;;

26)
    clear
    echo "======================================"
    echo "         MEMORY USAGE"
    echo "======================================"
    free -h
    ;;

27)
    clear
    echo "======================================"
    echo "        CPU INFORMATION"
    echo "======================================"
    lscpu
    ;;

28)
    clear
    echo "======================================"
    echo "     MOUNTED FILE SYSTEMS"
    echo "======================================"
    mount | less
    ;;

29)
    clear
    echo "======================================"
    echo "    USER & GROUP INFORMATION"
    echo "======================================"
    echo "Kullanıcı: $(whoami)"
    echo
    groups
    ;;

30)
    clear
    echo "======================================"
    echo "         SYSTEM UPTIME"
    echo "======================================"
    uptime
    ;;

0)
echo "Goodbye..."
exit
;;

*)
echo "Wrong Selection"
;;

esac

echo
read -p "Press ENTER..."
done
