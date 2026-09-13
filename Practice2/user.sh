#!/bin/bash
read -p "Enter a username:" user
if  grep "$user" /etc/passwd 
then
	echo "User is found"
else
	echo "User not found"
fi	
