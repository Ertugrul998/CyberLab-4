#!/bin/bash

while true
do
clear

echo "============================================="
echo "       CYBERLAB-3 | MODÜL 21-30"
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
echo "Process Viewer"
;;

22)
echo "Process Search"
;;

23)
echo "Kill Process"
;;

24)
echo "Running Services"
;;

25)
echo "Disk Usage"
;;

26)
echo "Memory Usage"
;;

27)
echo "CPU Information"
;;

28)
echo "Mounted File Systems"
;;

29)
echo "User & Group Information"
;;

30)
echo "System Uptime"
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
