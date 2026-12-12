#!/bin/bash
echo "=== NMAP SCANNER ==="
echo "1. Quick Scan"
echo "2. Service + Version Scan"
echo "3. OS Detection Scan"
echo "4. Full Network Scan"
read -p "Option 1-4): " opt
read -p "Target IP / Range(Ex: 192.168.1.5 / 192.168.1.0/24): " target

if [ $opt == "1" ]; then
  nmap $target
elif [ $opt == "2" ]; then
  nmap -sV $target
elif [ $opt == "3" ]; then
  sudo nmap -O $target
elif [ $opt == "4" ]; then
  nmap -A $target
else
  echo "Wrong Option!"
fi
