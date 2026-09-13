#!/bin/bash

n=$1
if [ $n -le 0 ]
then
	echo "INVALID INTERGER."
else
	sqroot=$(echo "scale=2;sqrt($n)" | bc -l)
	echo "The Square root of $ = $sqroot."
	binary=$(echo "obase=2; $n" | bc)
	hex=$(printf "%X" $n)
	oct=$(printf "%o" $n)
	echo "Hexadecimal of $n = $hex."
	echo "Octadecimal of $n = $oct."
	echo "Binary of $n = $binary."


fi

