#!/bin/bash
#Runs all qmd files 
#all datatool run on all datasets defined in each qmd file below 

files=("Run_tools_Filtering.qmd" "Run_tools_NoFiltering.qmd" "Run_tools_simulated_studies_Filtering.qmd" "Run_tools_simulated_studies_NoFiltering.qmd")

for file in "${files[@]}"; 
do
    quarto render "$file" & 
done

wait