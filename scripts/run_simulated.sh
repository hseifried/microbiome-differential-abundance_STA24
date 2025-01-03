#!/bin/bash

studies_dir= ~/OneDrive/Studium/MSc_CBB/Semester_1_2024_HS/STA426/project/project-microbiome-da/simulation_studies/
cd $studies_dir


# Export the function to run Docker images
run_docker() {
    local dataset=$1
    studies_dir="~/OneDrive/Studium/MSc_CBB/Semester_1_2024_HS/STA426/project/project-microbiome-da/simulation_studies/"
    results_dir=No_filt_Results
    #results_dir=Fix_Results_0.1
    
    rm -rf "$studies_dir/$dataset/$results_dir"
    mkdir -p "$studies_dir/$dataset/$results_dir"
    
    docker run --user root -i -e "DATASETTAG=$dataset" -e "DEPTH=2000" -e "FILTER=0.0" \
    #docker run --user root -i -e "DATASETTAG=$dataset" -e "DEPTH=2000" -e "FILTER=0.1"
        -v "$studies_dir/$dataset/:/home/hackathonuser/Input_data" \
        -v "$studies_dir/$dataset/$results_dir:/home/hackathonuser/output" dockerdkd/hackathon2021:latest
    sudo chown -R hannah:hannah "$studies_dir/$dataset/$results_dir"
}

export -f run_docker

datasets=$(ls)

parallel run_docker ::: "$datasets"