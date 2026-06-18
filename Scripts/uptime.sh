#!/bin/bash

# A simple script consumed by Bashelle wich prints uptime
# chmod +x needed btw

running=true
trap 'running=false' SIGTERM

while [ "$running" = true ] 
do
    cat /proc/uptime | cut -d ' ' -f1 | cut -d '.' -f1
    sleep 1
done