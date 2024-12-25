dataset=sw_plastic_frere
studies_dir="/home/jonah/DA_COMPARE_DATA_21_03_08/Hackathon/Studies/"
results_dir=Fix_Results_0.1
rm -rf "$studies_dir/$dataset/$results_dir"
mkdir -p "$studies_dir/$dataset/$results_dir"
docker run --user root -i -e "DATASETTAG=$dataset" -e "DEPTH=2000" -e "FILTER=0.1" \
    -v "$studies_dir/$dataset/:/home/hackathonuser/Input_data" \
    -v "$studies_dir/$dataset/$results_dir:/home/hackathonuser/output" dockerdkd/hackathon2021:latest
sudo chown -R jonah:jonah "$studies_dir/$dataset/$results_dir"