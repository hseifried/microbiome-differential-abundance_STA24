#!/bin/bash

studies_dir=/home/jonah/DA_COMPARE_DATA_21_03_08/Hackathon/Studies/
cd $studies_dir

# Export the function to run Docker images
metadata_to_meta() {
    local dataset=$1
    studies_dir="/home/jonah/DA_COMPARE_DATA_21_03_08/Hackathon/Studies/"
    cd $studies_dir
    cp $dataset/${dataset}_metadata.tsv $dataset/${dataset}_meta.tsv
}

export -f metadata_to_meta

datasets=$(ls)

parallel metadata_to_meta ::: "$datasets"