from __future__ import annotations
import subprocess, shutil, os
from pathlib import Path

def subject_dir(deriv: Path, sub: str, ses: str | None) -> Path:
    d = deriv / f"sub-{sub}"
    if ses:
        d = d / f"ses-{ses}"
    return d

def anat_dir(deriv: Path, sub: str, ses: str | None) -> Path:
    return subject_dir(deriv, sub, ses) / "anat"

def name_vertex_area_metric(sub, ses, den, hemi):
    ses_ent = f"_ses-{ses}" if ses else ""
    return f"sub-{sub}{ses_ent}_space-fsLR_den-{den}_hemi-{hemi}_vertex_area_metric.func.gii"

def name_vertex_area_metric_smoothed(sub, ses, den, hemi, fwhm: float):
    ses_ent = f"_ses-{ses}" if ses else ""
    return f"sub-{sub}{ses_ent}_space-fsLR_den-{den}_hemi-{hemi}_vertex_area_metric_smoothFWHM-{fwhm:g}.func.gii"

def name_vertex_area_dscalar_smoothed(sub, ses, den, fwhm: float):
    ses_ent = f"_ses-{ses}" if ses else ""
    return f"sub-{sub}{ses_ent}_space-fsLR_den-{den}_vertex_area_map_smoothFWHM-{fwhm:g}.dscalar.nii"

def _resolve_wb(wb_command: str | None = None) -> str:
    if wb_command:
        return wb_command
    return shutil.which("wb_command") or os.environ.get("WB_COMMAND") or "/path/to/wb_command"

def run_wb(*args, capture: bool = False, wb_command: str | None = None) -> str:
    WB = _resolve_wb(wb_command)
    cmd = [WB, *map(str, args)]
    try:
        res = subprocess.run(
            cmd, check=True, text=True,
            stdout=subprocess.PIPE if capture else None,
            stderr=subprocess.PIPE
        )
    except subprocess.CalledProcessError as e:
        raise RuntimeError(f"wb_command failed:\n{' '.join(cmd)}\nSTDERR:\n{e.stderr}") from e
    return res.stdout if capture else ""

def cifti_create_dense_scalar(out_dscalar: Path, left_metric: Path, right_metric: Path,
                              roi_left: Path, roi_right: Path, wb_command: str | None = None):
    run_wb("-cifti-create-dense-scalar", out_dscalar,
        "-left-metric", left_metric, "-roi-left", roi_left,
        "-right-metric", right_metric, "-roi-right", roi_right,
        wb_command=wb_command)

def metric_smoothing(
    surf: Path,
    in_metric: Path,
    out_metric: Path,
    roi_metric: Path,
    fwhm: float = 10.0,
    wb_command: str | None = None,
):
    out_metric.parent.mkdir(parents=True, exist_ok=True)
    args = ["-metric-smoothing", surf, in_metric, str(fwhm), out_metric, "-fwhm", "-roi", roi_metric]
    run_wb(*args, wb_command=wb_command)

def process_subject(
    sub: str,
    surf_dir: Path,
    roi_dir: Path,
    deriv_dir: Path,
    roi_l: str | Path | None = None,
    roi_r: str | Path | None = None,
    wb_command: str | None = None,
    ses: str | None = "PNC1",
    acq: str = "refaced",
    density: str = "32k",
    smooth_fwhm: float = 10.0,
):
    # Resolve BIDS-like directories
    ANAT = anat_dir(deriv_dir, sub, ses); ANAT.mkdir(parents=True, exist_ok=True)

    # Input surface paths
    ses_ent = f"_ses-{ses}" if ses else ""
    surf_l = Path(surf_dir) / f"sub-{sub}{ses_ent}_acq-{acq}_hemi-L_space-fsLR_den-{density}_midthickness.surf.gii"
    surf_r = Path(surf_dir) / f"sub-{sub}{ses_ent}_acq-{acq}_hemi-R_space-fsLR_den-{density}_midthickness.surf.gii"

    # ROI paths
    roi_l = Path(roi_l) if roi_l is not None else Path(roi_dir) / f"S1200.L.atlasroi.{density}_fs_LR.shape.gii"
    roi_r = Path(roi_r) if roi_r is not None else Path(roi_dir) / f"S1200.R.atlasroi.{density}_fs_LR.shape.gii"
        
    # Inputs
    area_l = ANAT / name_vertex_area_metric(sub, ses, density, "L")
    area_r = ANAT / name_vertex_area_metric(sub, ses, density, "R")

    # Check for inputs
    for p in (surf_l, surf_r, roi_l, roi_r, area_l, area_r):
        if not p.exists():
            raise FileNotFoundError(f"Missing required file: {p}")
        
    # Outputs
    area_l_smoothed = ANAT / name_vertex_area_metric_smoothed(sub, ses, density, "L", smooth_fwhm)
    area_r_smoothed = ANAT / name_vertex_area_metric_smoothed(sub, ses, density, "R", smooth_fwhm)
    area_cifti_smoothed = ANAT / name_vertex_area_dscalar_smoothed(sub, ses, density, smooth_fwhm)

    # Smooth the area map (FWHM=10 by default)
    if not area_l_smoothed.exists():
        metric_smoothing(surf_l, area_l, area_l_smoothed, fwhm=smooth_fwhm, roi_metric=roi_l, wb_command=wb_command)
    if not area_r_smoothed.exists():
        metric_smoothing(surf_r, area_r, area_r_smoothed, fwhm=smooth_fwhm, roi_metric=roi_r, wb_command=wb_command)
    
    # Combine SMOOTHED L and R metric files
    if not area_cifti_smoothed.exists():
        cifti_create_dense_scalar(area_cifti_smoothed, area_l_smoothed, area_r_smoothed, roi_l, roi_r, wb_command)