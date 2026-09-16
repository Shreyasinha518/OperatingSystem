#!/bin/bash
echo "Enter the number:"
a=$1
b=$2
if [ $a -le 0 ]
then 
	echo "INVALID INPUT."
elif [ $b -le 0 ] && [ $b -eq 1 ]
then
	echo "INVALID INPUT."
else
	result=$(echo "scale=2; l($a)/l($b)" | bc -l)
	echo "The logirihm of $a base $b is $result"
fi




