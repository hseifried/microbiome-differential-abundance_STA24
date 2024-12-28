#!/bin/bash

#This script should count the overall time of the run_all.sh script

count_time () {
	local file="time_file.txt"
	local total=0
	
	#check if file exists
	if [[ -f $file ]]; then
		total=$(grep -oE '[0-9]+' "$file" | awk '{sum += $1} END {print sum}')
        echo $total
    else 
    	echo 0
    fi 
}

overall_total=0

for dir in Studies/*
do
    cd $dir/Fix_Results_0.1
    
    result=$(count_time)
    overall_total=$((overall_total + result))
    
    cd ..
    cd No_filt_Results
    
    result=$(count_time)
    overall_total=$((overall_total + result))
    
    cd ../../..
done

echo "Overall total time: $overall_total seconds"