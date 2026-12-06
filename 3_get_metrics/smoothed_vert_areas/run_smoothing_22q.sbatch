#!/bin/bash
#SBATCH --job-name=smooth_22q
#SBATCH --cpus-per-task=8
#SBATCH --mem=32G
#SBATCH --time=8:00:00
#SBATCH --output=smooth_22q_%j.log

export WB_COMMAND=/cbica/software/workbench/bin_linux64/wb_command

python run_smooth_vert_areas_22q.py