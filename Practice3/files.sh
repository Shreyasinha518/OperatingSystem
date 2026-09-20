#!/bin/bash
echo "1) Show the permissions of a file or directory"
echo "ii) Show the number of files and directories under current directory separately"
echo "iii) Show the last modification date and time of a file in current directory"
echo "iv) Exit from menu."
while [ true ]
do
	read -p "Enter choice:" ch
	case $ch in
		1)
			read -p "Enter the name of file or directory:" name
			ls -ld "$name"
			;;
		
		2)
			echo "Number of files:"
			find . -maxdepth 1 -type f | wc -l
			echo "Number of directories:"
			find . -maxdepth 1 -type d | wc -l
			;;
		3)
			
   			 read -p "Enter file name: " name
   			 date -r "$name" "+%Y-%m-%d %H:%M:%S"
    			;; 
			
		4)
			echo "EXITING...."
			exit
			;;
		*)
			echo "ERROR"
			;;

		esac
done

