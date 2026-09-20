#!/bin/bash
echo "i) Accept your personal details along with a password and store them in a data file (e.g. personal.dat)"
echo "ii) Display the personal details stored in the data file after successfully matching the password stored in the file"
echo "iii) Exit from menu."
while [ true ]
do
	read -p "Enter choice:" ch
	case $ch in
		i)
			read -p "Name:" name
			read -p "Age:" age
			read -p "Address:" address
			read -s -p "Password:" password

			echo "Name : $name" > personal.dat
			echo "Age : $age" >> personal.dat
			echo "Address : $address" >> personal.dat
			echo "Password :$password" >> personal.dat
			echo
			echo "Details saved Sucessfully!!!!"
			;;
		 ii)
			read -s -p "Enter the password:" password
			echo
			stored=$( grep "^Password" personal.dat | cut -d ':' -f 2 | tr -d ' ' )
			if [ $password -eq $stored ]
			then
				echo "PASSWORD MATCHED!!!!"
				head -n 3 personal.dat
			else
				echo "NOT MATCHED."
			fi
			;;
		iii)
			echo "EXITING...."
			exit
			;;
		*)
			echo "INVALID INPUT"
	esac
done


