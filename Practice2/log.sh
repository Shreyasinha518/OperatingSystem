#!/bin/bash
echo "Enter the number:"
n=$1
if [ $n -le 0 ]
then 
	echo "INVALID INPUT."
else
	result=$(echo "scale=2; l($n)/l(10)" | bc -l)
	echo "The logirihm of $n is $result"
fi




