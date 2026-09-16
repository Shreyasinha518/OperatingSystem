#!/bin/bash
arr=("$@")
n=${#arr[@]}
echo "The original array: ${arr[@]}."
for ((i=0; i<n-1; i++))
do
	min=$i
	for ((j=i+1; j<n; j++))
	do
		if [ ${arr[$j]} -lt ${arr[$min]} ]
		then 
			min=$j
		fi
	done
		temp=${arr[$i]}
		arr[$i]=${arr[$min]}
		arr[$min]=$temp
	
done
echo "Sorted array: ${arr[@]}"


