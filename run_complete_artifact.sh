#!/bin/bash

echo "Running the complete artifact for the paper"
echo "Generating the corresponding data"

cmake -B build
make -C build

echo "1. HQC's polynomial multiplication"
./scripts/run_hqc_fia_simulation_data_generation_schoolbook_1fault.sh

echo "2. HQC's vector addition"
./scripts/run_hqc_fia_simulation_data_generation_vect_add_1fault.sh

echo "Finished HQC's data generation. Starting the experiment for BIKE"
echo "3. BIKE's BGF threshold"
./scripts/run_bike_fia_simulation_data_generation.sh

echo "4. BIKE's BIKE-flip"
./scripts/run_bike_bikeflip_fia_simulation_data_generation.sh
echo "Merging BIKE-flip dataset"
python3 /results/bike-new-bikeflip/merge.py
echo "[+] Cleaning partial files of BIKE-flip attack"
rm -rf results/bike-new-bikeflip/bike_new_bikeflip1_seed1_part{1..10}.csv

echo "Finished the data generation phase"
echo "Running the attacks"
python3 key_recovery/spec_rec.py

# This last step for key recovery uses sage to estimate attack cost.
# python --version: Python 3.14.7
python key_recovery/hqc_fia_schoolbook_key_recovery.py
