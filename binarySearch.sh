#!/bin/bash
arr=("$@")
read -p "Enter the element to be searched:" x
lb=0
ub=$((${#arr[@]} - 1))

flag=0
while [ $lb -le $ub ]
do
	mid=$(( (lb + ub) / 2 ))
	
	
	if [ ${arr[mid]} -eq $x ]
	then
		
		echo "$x is found at $mid index."
		flag=1
		break
	elif [ ${arr[mid]} -lt $x ]
	then 
		lb=$(( mid + 1 ))
	else
		ub=$(( mid - 1 ))
	fi
	
done
if [ $flag -eq 0 ]
then
	echo "Element not found."
fi

