#!/usr/bin/env python3
"""
python Wald_test_FDR_correct_TCA_vert_SAs_gams.py\
    --h5 "/cbica/projects/bbl_22q/analysis/morphometry/results/TCA_vert_smoothed_gam_results.h5" \
    --outdir "/cbica/projects/bbl_22q/analysis/morphometry/results/TCA_vert_smoothed_FDR_pval_beta"

Compute Wald based isometry p-vals and FDR corrected them, and save them out along with betas
"""

import argparse
import numpy as np
import pandas as pd
import h5py
import scipy
from pathlib import Path
from scipy.stats import false_discovery_control

V = 59412

def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--h5", required=True, help="Path to compiled GAM results HDF5")
    parser.add_argument("--outdir", required=True, help="Output directory for csvs")
    args = parser.parse_args()

    h5_path = Path(args.h5)
    outdir = Path(args.outdir)
    outdir.mkdir(parents=True, exist_ok=True)

    with h5py.File(h5_path, "r") as f:

        # --- read in values ---
        vertex_id = f["vertex_id"][:].astype(np.int32)    # (TOTAL_LEN,)
        beta = f["beta_logTC"][:].astype(np.float64)   # (TOTAL_LEN,)
        SE = f["se_logTC"][:].astype(np.float64)   # (TOTAL_LEN,)

        total_len = vertex_id.shape[0]
        if total_len != V or beta.shape[0] != total_len or SE.shape[0] != total_len:
            raise ValueError("Vertex_id/beta/SE does not equal number of vertices (59,412)")
        
        # Validate ranges
        if vertex_id.min() < 1 or vertex_id.max() > V:
            raise ValueError(f"vertex_id out of range. min={vertex_id.min()} max={vertex_id.max()} expected [1,{V}]")
        
        # Check validity of SE values
        if np.any(~np.isfinite(SE)) or np.any(SE <= 0):
            print(f"Warning: found {(~np.isfinite(SE) | (SE <= 0)).sum()} invalid SE values")

        z_vals = (beta - 1) / SE
        iso_pvals = 2 * (1- scipy.stats.norm.cdf(np.abs(z_vals)))

        # --- FDR correction of p-values, accounting for if any iso_p values are NA ---
        fdr_p_vals = np.full_like(iso_pvals, np.nan)
        mask = np.isfinite(iso_pvals) & (iso_pvals >= 0) & (iso_pvals <= 1)
        print(f"Valid iso pvals for FDR: {mask.sum()} / {total_len}")
        if mask.any():
            fdr_p_vals[mask] = false_discovery_control(iso_pvals[mask], method="bh")

        if np.unique(vertex_id).size != total_len:
            raise ValueError("Duplicate vertex_id entries detected.")

        df = pd.DataFrame(
            {"beta": beta, "fdr_p": fdr_p_vals},
            index=vertex_id
        )
        df.index.name = "vertex_id"
        df = df.sort_index()

        out_path = outdir / f"TCA_gam_vert_SA_beta_fdr_ISOMETRY.csv"
        df.to_csv(out_path, na_rep="NA")
        print(f"Wrote {out_path}  (filled {np.isfinite(beta).sum()} / {total_len})")

    print("\nDone.")

if __name__ == "__main__":
    main()
