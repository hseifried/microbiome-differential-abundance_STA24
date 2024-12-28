#!/bin/bash

studies_dir=/home/hannah/OneDrive/Studium/MSc_CBB/Semester_1_2024_HS/STA426/project/project-microbiome-da/Studies/
cd $studies_dir

# Export the function to run Docker images
metadata_to_meta() {
    local dataset=$1
    studies_dir="/home/hannah/OneDrive/Studium/MSc_CBB/Semester_1_2024_HS/STA426/project/project-microbiome-da/Studies/"
    cd $studies_dir
    cp $dataset/${dataset}_metadata.tsv $dataset/${dataset}_meta.tsv
}

export -f metadata_to_meta

datasets=$(ls)

parallel metadata_to_meta ::: "$datasets"