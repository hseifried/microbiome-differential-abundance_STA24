#!/bin/bash

#This script should reduce the original datasets to only the ones used in this project

declare -a delete_array=("Aldex_out" "Corncob_out" "Lefse_out" "Maaslin2_out" "Maaslin2_rare_out" "metagenomeSeq_out")

delete_dirs () {
    for delete_dir in "${delete_array[@]}"
    do
        echo deleting $delete_dir ...
        rm -rf $delete_dir 
    done
}

for dir in Studies/*
do
    cd $dir/Fix_Results_0.1
    
    delete_dirs
    
    cd ..
    cd No_filt_Results
    
    delete_dirs
    
    cd ../../..
done




