#!/bin/bash
if [ "$#" -ne 1 ]
then 
	echo "INVALID NUMBER OF FILES"
	exit
fi
if [ ! -f "$1" ]
then
	echo "FILE IS NOT PRESENT!"
	exit

fi
file="$1"
while [ true ]
do
	echo "1. Sort the records in reverse order of Roll number and store the output in a new file (Sorted.dat)."
	echo "2. Replace lower case letters with the upper case letters in the file 'Sorted.dat'."
  	echo "3. Write commands to find out the records with unique name in the file 'Sorted.dat'. Append the output records to 'Students.dat'."
	echo "4. Display only the 2nd and 3rd lines from the above file (Students.dat)."
	echo "5.EXIT"
	read -p  "Enter choice:" ch
	case $ch in
		1)
			sort -t'|' -k2,2nr "$file" > sorted.csv
			echo "SORTING DONE!!!!"
			;;
		2)
			tr '[:lower:]' '[:upper:]' < sorted.dat > temp.csv
			mv temp.csv sorted.csv
			echo "TRANSLATION DONE!!!!"
			;;
		3)
			cut -d'|' -f1 sorted.dat | sort | uniq -u |
			while read name
			do
				grep "^$name|" sorted.csv
			done >> Students.csv
			echo "UNIQUE NAMES DONE!!!!"
			;;
		4)
			head -n 3 Students.csv | tail -n 2
			;;
		5)
			echo "EXITING!!!!"
			exit
			;;
		*)
			echo "INVALID INPUT"
	esac
done



