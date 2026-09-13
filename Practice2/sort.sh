#!/bin/bash
read -p "Enter the number of elements in array:" n
for (( i=0;i<n;i++ ))
do
	read arr[$i]
done
echo "The unsorted array is : ${arr[*]}"

for (( i=0;i<n-1;i++ ))
do
	min=$i
	for (( j=i+1;j<n;j++ ))
	do
		if [ ${arr[j]} -lt ${arr[min]} ]
		then 
			min=$j
		fi
	done
		temp=${arr[i]}
		arr[i]=${arr[min]}
		arr[min]=$temp

done
echo "The sorted array is : ${arr[@]}"
	
