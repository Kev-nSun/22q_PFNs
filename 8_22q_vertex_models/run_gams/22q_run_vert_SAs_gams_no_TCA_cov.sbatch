#!/bin/bash
#SBATCH --job-name=22q_vert_gams
#SBATCH --output=smooth_SA_gam_logs/22q_vert_gams_%A_%a.out
#SBATCH --error=smooth_SA_gam_logs/22q_vert_gams_%A_%a.err
#SBATCH --time=08:00:00
#SBATCH --mem=10G
#SBATCH --cpus-per-task=1
#SBATCH --array=0-59%20

set -euo pipefail

module load neuroR/0.2.0

H5="/cbica/projects/bbl_22q/analysis/morphometry/inputs/22q_PNC_matched_compiled_vertex_SAs_smoothed_10mm.h5"
CSV="/cbica/projects/bbl_22q/analysis/allometry/inputs/22q_PNC_matched_all.csv"
OUTDIR="/cbica/projects/bbl_22q/analysis/morphometry/results/092026_22q_vert_smoothed_gam_results_no_TCA_subclass"

mkdir -p smooth_SA_gam_logs "${OUTDIR}"

DONEFILE="${OUTDIR}/gam_chunk_$(printf "%04d" ${SLURM_ARRAY_TASK_ID})_DONE.txt"
if [ -f "${DONEFILE}" ]; then
  echo "Chunk ${SLURM_ARRAY_TASK_ID}: DONE exists, skipping."
  exit 0
fi

echo "Job: ${SLURM_JOB_ID}  Task: ${SLURM_ARRAY_TASK_ID}"
echo "Host: $(hostname)"
echo "H5: ${H5}"
echo "CSV: ${CSV}"
echo "OUTDIR: ${OUTDIR}"

Rscript 22q_vert_SAs_gams_chunk_no_TCA_cov.R \
  --h5 "${H5}" \
  --csv "${CSV}" \
  --outdir "${OUTDIR}" \
  --chunk-id "${SLURM_ARRAY_TASK_ID}" \
  --chunk-size 1000

touch "${DONEFILE}"