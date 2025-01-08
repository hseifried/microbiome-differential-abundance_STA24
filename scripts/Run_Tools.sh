#!/bin/bash
#Runs all qmd files for unfiltered data

files=("Run_tools_ANCOM_1.qmd" "Run_tools_ANCOM_2.qmd" "Run_tools_Filtering_ANCOM_1.qmd" "Run_tools_Filtering_ANCOM_2.qmd")

for file in "${files[@]}"; 
do
    quarto render "$file" & 
done

wait