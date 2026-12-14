# Roadmap for running code

## Step 1. Data Curation and Processing

| Step | Script Name | Description | Run location | Dependencies | Output |
| --- | --- | --- | --- | --- | --- |
| 1 | `parse_validation.R` | Pare warnings + errors from CuBIDS validation | CUBIC |  | v0_codes_by_mod.csv

v0_SIDECAR_KEY_RECOMMENDED_subCodes_by_mod.csv
 |
| 2 | `compare_CuBIDS_22q_PNC.R` | Compare CuBIDS groups between 22q and PNC datasets | Local |  | *_22q_vs_PNC_CuBIDS.csv |
| 3 | `babs_fmriprep_anat-25-0-0.yaml` | Config file to run **fmriprep_anat** via BABS on 22q | CUBIC | BABS + dependencies via `environment_hpc.yml` | Pre-processed structural data |
| 4 | `babs_freesurfer-post-0-1-2.yaml` | Config file to run **freesurfer-post** via BABS on 22q | CUBIC | BABS + dependencies via `environment_hpc.yml` | Post-processed structural data |
| 5 | `babs_fmriprep_func-25-0-0.yaml` | Config file to run **fmriprep_func** via BABS on 22q | CUBIC | BABS + dependencies via `environment_hpc.yml` | Pre-processed functional data |
| 6 | `babs_xcpd-0-10-6.yaml` | Config file to run **xcp-d** via BABS on 22q | CUBIC | BABS + dependencies via `environment_hpc.yml` | Post-processed functional data |
| 7 | `unzip_files_keep_dir.sh` | Extract needed files from ephemeral clone | CUBIC |  | Needed files from dataset |
| 8 | `extract_files_from_datalad.sh` | Extract needed files from datalad | CUBIC |  | Needed files from dataset |
| 9 | `stage_symlinks.py` | Stage symlinks for running pNet:
`python stage_symlinks.py \ --root /cbica/projects/bbl_22q/data/22q_xcpd_extracted \ --stage-out /cbica/projects/bbl_22q/analysis/pfn/pnet_inputs/22q_pnet_stage_symlinks \ --scans-out /cbica/projects/bbl_22q/analysis/pfn/pnet_inputs/22q_pnet_stage_symlinks/Scan_List.txt \ --group subject` | CUBIC |  | Symlinks to scans organized by subject and txt file of symlink paths |
| 10 | `config_22q.toml` | Config file to run **pNet** on 22q | CUBIC | pNet + dependencies via `environment_pnet.yml` | FN.mat per subject |
| 11 | `config_PNC.toml` | Config file to run **pNet** on PNC | CUBIC | pNet + dependencies via `environment_pnet.yml` | FN.mat per subject |

## Step 2. Quality Control / Demographics

| Step | Script Name | Description | Run location | Dependencies | Output |
| --- | --- | --- | --- | --- | --- |
| 1 | `median_fd_from_xcpd.py` | Calculate median FD for idemo and rest scans separately, as well as concantenated:
`python median_fd_from_xcpd.py \ --base /cbica/projects/bbl_22q/data/PNC_xcpd_extracted/xcpd \ --out /cbica/projects/bbl_22q/data/PNC_xcpd_extracted/PNC_median_fd_summary.csv` | CUBIC | *task-idemo_*motion.tsv +
*task-rest_*motion.tsv | 22q_median_fd_summary.csv
PNC_median_fd_summary.csv |
| 2 | `Get_motion_dists_22q_PNC.Rmd` | Visualize motion distribution for 22q and PNC | Local | 22q_median_fd_summary.csv +
PNC_median_fd_summary.csv | PNC + 22q distribution histograms of motion stats |
| 3 | `demographics_22q_median-FD.Rmd` | Get and visualize demographics and age-filtered motion stats for 22q | Local | subject_scrubbed.csv +
22q_scan_dates.csv +
22q_median_fd_summary.csv | demo_22q.csv

+ 22q distribution histograms of age + motion stats filtered by age |
| 4 | `demographics_PNC_median-FD.Rmd` | Get and visualize demographics and age-filtered motion stats for PNC | Local | study-PNC_desc-participants.tsv +
PNC_median_fd_summary.csv | demo_PNC.csv

+ PNC distribution histograms of age + motion stats filtered by age |
| 5 | `euler_from_fs_post.py` | Get Euler number per T1 for PNC and 22q (run separately- toggle pattern based on cohort):
`python euler_from_fs_post.py \ /cbica/projects/bbl_22q/data/derivatives_2025/PNC_freesurfer-post_QC/PNC_freesurfer_qc_euler_summary.csv` | CUBIC | sub-*_ses-PNC1_desc-FreeSurfer_qc.tsv +
sub-*_*ses*-*_desc-FreeSurfer_qc.tsv | PNC_freesurfer_qc_euler_summary.csv +
22q_freesurfer_qc_euler_summary.csv |
| 6 | `slice_raw_T1.sh` | Get T1 QC images from fmriprep-anat | CUBIC | antsApplyTransforms via qsiprep | {sub}_{ses}_S1.png
{sub}_{ses}_S3.png
{sub}_{ses}_A2png
{sub}_{ses}_A3.png |
| 7 | `generate_T1_rating_html.py` | Format pngs produced by `slice_raw_T1.sh` into html UI for rating, ratings can be exported into csv:
`python /cbica/projects/bbl_22q/data/scripts/T1_QC_scripts/generate_T1_rating_html.py \ --root /cbica/projects/bbl_22q/data/T1_QC/slices \ --out /cbica/projects/bbl_22q/data/T1_QC/22q_T1_QC_ratings.html \ --portable \ --allow-missing` | CUBIC | {sub}_{ses}_S1.png
{sub}_{ses}_S3.png
{sub}_{ses}_A2png
{sub}_{ses}_A3.png | 22q_T1_QC_ratings.html  |
| 8 | `22q_T1_QC_ratings_calc.Rmd` | Get average across 4 images, taking tiebreaker score if there was a tie | Local | 22q_T1_QC_ratings.html | T1_QC_22q_with_avg.csv |
| 9a | `pNet_QC_PNC.Rmd` | Get pNet QC (delta spatial correponsdence, functional coherence) for PNC | Local | PNC_QC_Results_Extracted.csv | Delta_Spatial_Correspondence_PNC_filtered.pdf +
Functional_Coherence_PNC_filtered.pdf
**SFIg 10a** |
| 9b | `pNet_QC_22q.Rmd` | Get pNet QC (delta spatial correponsdence, functional coherence) for 22q | Local | 22q_QC_Results_Extracted.csv | Delta_Spatial_Correspondence_22q_filtered.pdf +
Functional_Coherence_22q_filtered.pdf
**SFIg 10b** |

## Step 3a. Get metrics- Norming of atlas loadings to sum to 1

| Step | Script Name | Description | Run location | Dependencies | Output |
| --- | --- | --- | --- | --- | --- |
| 1 | `Norm_atlas_sum_to_1.R` | Norm group atlas so that loadings sum to 1 across networks | Local | PNC_group_atlas.mat +
hardparcel_group.dscalar.nii | PNC_group_atlas_normed.csv + 
PFN{net}_soft_parcel_normed.dscalar.nii |

## Step 3b. Get metrics- PNC functional and anatomical areas

| Step | Script Name | Description | Run location | Dependencies | Output |
| --- | --- | --- | --- | --- | --- |
| 1a | `Norm_PFNs_sum_to_1_and_write_ciftis.R` | Norm PFNs so that loadings sum to 1 across networks | CUBIC | XXX_subject_list.txt +
FN.mat per subject +
hardparcel_group.dscalar.nii
+ `module load neuroR/0.2.0` | {sub}_PFN_loadings_normed.csv + 
PFN{net}_soft_parcel_normed.dscalar.nii (per subject) |
| 1b | `norm_PFNs_wrapper_PNC.sbatch` | PNC wrapper for `Norm_PFNs_sum_to_1_and_write_ciftis.R` | CUBIC | `Norm_PFNs_sum_to_1_and_write_ciftis.R` |  |
| 2 | `area_calc_functions_PNC.py` | Functions to get total cortical SA + network weighted SA (group and PFNs) for PNC | CUBIC | S1200.L.atlasroi.32k_fs_LR.shape.gii +
S1200.R.atlasroi.32k_fs_LR.shape.gii |  |
| 3a | `PNC_run_area_calcs_group.py` | Run calculation to get total cortical SA + group atlas weighted SA for PNC | CUBIC | `area_calc_functions_PNC.py`  + PFN{net}_soft_parcel_normed.dscalar.nii (group atlas) +
sub-XXXX_ses-PNC1_acq-refaced_hemi-L/R_space-fsLR_den-32k_midthickness.surf.gii | PNC_summary_group.csv- total and group atlas network SAs per subject |
| 3b | `PNC_run_area_group.sbatch` | Batch script to run `PNC_run_area_calcs_group.py` on slurm | CUBIC | `PNC_run_area_calcs_group.py`
`area_calc_functions_PNC.py` |  |
| 4a | `PNC_run_area_calcs_PFNs.py` | Run calculation to get total cortical SA + PFN weighted SA for PNC | CUBIC | `area_calc_functions_PNC.py`+ 
PFN{net}_soft_parcel_normed.dscalar.nii (per subject) +
sub-XXXX_ses-PNC1_acq-refaced_hemi-L/R_space-fsLR_den-32k_midthickness.surf.gii | PNC_summary_PFNs.csv- total and PFN SAs per subject |
| 4b | `PNC_run_area_PFNs.sbatch` | Batch script to run `PNC_run_area_calcs_PFNs.py` on slurm | CUBIC | `PNC_run_area_calcs_PFNs.py`
`area_calc_functions_PNC.py` |  |
| 5a | `template_surf_area_calc_functions_PNC.py` | Functions to get PFN weighted SAs using template for PNC (functional extent) | CUBIC | template fslr midthickness.surf.gii L and R + PFN{net}_soft_parcel_normed.dscalar.nii (per subject) |  |
| 5b | `PNC_run_template_area_calcs_PFNs.py` | Run calculation to get PFN template SA | CUBIC | `template_surf_area_calc_functions_PNC.py` | PNC_template_summary_PFNs.csv |
| 5c | `PNC_run_template_area_PFNs.sbatch` | Batch script to run `PNC_run_template_area_calcs_PFNs.py` | CUBIC | `template_surf_area_calc_functions_PNC.py
PNC_run_template_area_PFNs.sbatch` |  |
| 6a | `smooth_vert_areas_cifti_PNC.py` | Functions to smooth midthickness vertex-wise surface areas per subject | CUBIC | S1200.L.atlasroi.32k_fs_LR.shape.gii +
S1200.R.atlasroi.32k_fs_LR.shape.gii |  |
| 6b | `run_smooth_vert_areas_PNC.py` | Run smoothing per subject midthickness | CUBIC | `smooth_vert_areas_cifti_PNC.py` +
sub-XXXX_ses-PNC1_acq-refaced_hemi-L/R_space-fsLR_den-32k_midthickness.surf.gii +
sub-XXXX_ses-PNC1_space-fsLR_den-32k_hemi-L/R_vertex_area_metric.func.gii | sub-XXXX_ses-PNC1_space-fsLR_den-32k_vertex_area_map_smoothFWHM-10.dscalar.nii |
| 6c | `run_smoothing_PNC.sbatch` | Sbatch wrapper for `run_smooth_vert_areas_PNC.py` | CUBIC | `smooth_vert_areas_cifti_PNC.py` +
`run_smooth_vert_areas_PNC.py` |  |

## Step 3c. Get metrics- 22q functional and anatomical areas

| Step | Script Name | Description | Run location | Dependencies | Output |
| --- | --- | --- | --- | --- | --- |
| 1a | `Norm_PFNs_sum_to_1_and_write_ciftis.R` | Norm PFNs so that loadings sum to 1 across networks | CUBIC | XXX_subject_list.txt +
FN.mat per subject +
hardparcel_group.dscalar.nii
+ `module load neuroR/0.2.0` | {sub}_PFN_loadings_normed.csv + 
PFN{net}_soft_parcel_normed.dscalar.nii (per subject) |
| 1b | `norm_PFNs_wrapper_22q.sbatch` | 22q wrapper for `Norm_PFNs_sum_to_1_and_write_ciftis.R` | CUBIC | `Norm_PFNs_sum_to_1_and_write_ciftis.R` |  |
| 2 | `area_calc_functions_22q.py` | Functions to get total cortical SA + network weighted SA (group and PFNs) for 22q | CUBIC | S1200.L.atlasroi.32k_fs_LR.shape.gii +
S1200.R.atlasroi.32k_fs_LR.shape.gii |  |
| 3a | `22q_run_area_calcs_group.py` | Run calculation to get total cortical SA + group atlas weighted SA for 22q | CUBIC | `area_calc_functions_22q.py`+ PFN{net}_soft_parcel_normed.dscalar.nii (group atlas) +
sub-XXX/ses-YYY/anat/sub-XXX_ses-YYY_hemi-L/R_space-fsLR_den-32k_midthickness.surf.gii | 22q_summary_group.csv- total and group atlas network SAs per subject |
| 3b | `22q_run_area_group.sbatch` | Batch script to run `22q_run_area_calcs_group.py`  | CUBIC | `22q_run_area_calcs_group.py`
`area_calc_functions_22q.py` |  |
| 4a | `22q_run_area_calcs_PFNs.py` | Run calculation to get total cortical SA + PFN weighted SA | CUBIC | `area_calc_functions_22q.py`+ 
PFN{net}_soft_parcel_normed.dscalar.nii (per subject) +
sub-XXX/ses-YYY/anat/sub-XXX_ses-YYY_hemi-L/R_space-fsLR_den-32k_midthickness.surf.gii | 22q_summary_PFNs.csv- total and PFN SAs per subject |
| 4b | `22q_run_area_PFNs.sbatch` | Batch script to run `22q_run_area_calcs_PFNs.py` on slurm | CUBIC | `22q_run_area_calcs_PFNs.py`
`area_calc_functions_22q.py` |  |
| 5a | `template_surf_area_calc_functions_22q.py` | Functions to get PFN weighted SAs using template for 22q (functional extent) | CUBIC | template fslr midthickness.surf.gii L and R + PFN{net}_soft_parcel_normed.dscalar.nii (per subject) |  |
| 5b | `22q_run_template_area_calcs_PFNs.py` | Run calculation to get PFN template SA | CUBIC | `template_surf_area_calc_functions_22q.py` | 22q_template_summary_PFNs.csv |
| 5c | `22q_run_template_area_PFNs.sbatch` | Batch script to run `22q_run_template_area_calcs_PFNs.py` | CUBIC | `template_surf_area_calc_functions_22q.py
22q_run_template_area_calcs_PFNs.py` |  |
| 6a | `smooth_vert_areas_cifti_22q.py` | Functions to smooth midthickness vertex-wise surface areas per subject | CUBIC | S1200.L.atlasroi.32k_fs_LR.shape.gii +
S1200.R.atlasroi.32k_fs_LR.shape.gii |  |
| 6b | `run_smooth_vert_areas_22q.py` | Run smoothing per subject midthickness | CUBIC | `smooth_vert_areas_cifti_22q.py` +
sub-XXX_ses-YYY_hemi-L/R_space-fsLR_den-32k_midthickness.surf.gii +
sub-XXX_ses-YYY_space-fsLR_den-32k_hemi-L/R_vertex_area_metric.func.gii | sub-XXX_ses-YYY_space-fsLR_den-32k_vertex_area_map_smoothFWHM-10.dscalar.nii |
| 6c | `run_smoothing_22q.sbatch` | Sbatch wrapper for `run_smooth_vert_areas_22q.py` | CUBIC | `smooth_vert_areas_cifti_22q.py` +
`run_smooth_vert_areas_22q.py` |  |

## Step 4. Get final samples

| Step | Script Name | Description | Run location | Dependencies | Output |
| --- | --- | --- | --- | --- | --- |
| 1 | `get_PNC_sample.Rmd` | Get final sample list for PNC subjects based on QC criteria | Local | demo_PNC.csv + PNC_freesurfer_qc_euler_summary.csv + 
study-PNC_desc-T1_qc.tsv | filtered_demo_PNC.csv |
| 2 | `get_22q_sample.Rmd` | Get final sample list for 22q subjects based on QC criteria | Local | demo_22q.csv + 22q_freesurfer_qc_euler_summary.csv + 
T1_QC_22q_with_avg.csv | filtered_demo_22q.csv |
| 3 | `22q_PNC_demo_matching_cleaned.Rmd` | Get demographically matched sample by three rounds of matching  | Local | filtered_demo_PNC.csv + 
filtered_demo_22q.csv +
 | matched_all_demo_QC_median_fd_r1x3.csv + stats_matched_all_demo_QC_median_fd_r1x3 **STable 5** |

## Step 5. Network-level models of normative scaling (Fig 2)

| Step | Script Name | Description | Run location | Dependencies | Output |
| --- | --- | --- | --- | --- | --- |
| 1 | `Test_diff_PFNs_vs_group.Rmd` | Test difference between PFN + group atlas scaling effects | Local
(~3 hours each) | PNC_summary_PFNs.csv +
PNC_summary_group.csv | PNC_Group_vs_PFN_boot_results_two_sided.csv **STable 1** |
| 2 | `Models_PNC_group_cleaned.Rmd` | Get allometry betas between log(group atlas area) and log(TCA)
**Fig 2a** (+ sensitivity analyses) | Local | PNC_summary_group.csv +
filtered_demo_PNC.csv | PNC_group_log_log_summary_results_bonf_REML_netnames.csv +
PNC_group_log_log_scaling_plot_starred_REML_netnames_gray.png **Fig 2a** |
| 3 | `Models_PNC_PFNs_cleaned.Rmd` | Get allometry betas between log(PFN area) and log(TCA)
**Fig 2b** (+ sensitivity analyses) | Local | PNC_summary_PFNs.csv +
22q_summary_PFNs.csv +
22q_Group_vs_PFN_cont_matched_boot_results_two_sided.csv +
22q_Group_vs_PFN_uncont_matched_boot_results_two_sided.csv +
matched_all_demo_QC_median_fd_r1x3.csv | PNC_filtered_all.csv +
PNC_PFNs_log_log_summary_results_bonf_REML_netnames.csv S**Table 1** +
PNC_PFNs_log_log_scaling_plot_starred_REML_netnames_gray.png **Fig 2b** |
| 4 | `Cross_method_scaling_scatterplots.Rmd` | Get visualization of comparison between allometric effects of PFNs and group atlas **Fig 2c** | Local | PNC_PFNs_log_log_summary_results_bonf_REML_netnames.csv
PNC_group_log_log_summary_results_bonf_REML_netnames.csv
log_log_temp_func_area_summary_results.csv +
PNC_Group_atlas_PFN_sizes_and_avg_loading.csv +
PNC_Group_vs_PFN_boot_results_two_sided.csv | All_networks_group_vs_PFN_scaling_effects_with_corr_points_3_8_outlines_equality_residual_lines.png **Fig 2c** |
| 5 | `Get_scaling_effect_maps.R` | Get effect size maps of allometric effects of both PFNs and group atlas **Fig 2d, e** | Local | PNC_group_hard_parcellation.dscalar.nii +
PNC_PFNs_log_log_summary_results_bonf_REML_netnames.csv +
PNC_group_log_log_summary_results_bonf_REML_netnames.csv +
PNC_Group_vs_PFN_boot_results_two_sided.csv +
log_log_temp_func_area_summary_results.csv | PNC_PFN_scaling_effect_map_relative_0_unthres.dscalar.nii +
PNC_group_scaling_effect_map_relative_0_unthres.dscalar.nii
**Fig 2d, e** |
| 6 | `Plotting_log_log_scatterplots_cleaned.Rmd` | Get log-log plots of both group and atlas network allometry **Fig 2f** | Local | PNC_summary_group.csv +
PNC_summary_PFNs.csv +
filtered_demo_PNC.csv | PNC_Group_PFNXX_adj_log_log_scatterplot_isometric_diag_anchored.png +
PNC_PFNs_PFNXX_adj_log_log_scatterplot_isometric_diag_anchored.png  **Fig 2f; SFig 2** |
| 7 | `Models_PNC_PFNs_func_template_size_cleaned.Rmd` | Functional extent models | Local | PNC_template_summary_PFNs.csv +
PNC_summary_PFNs.csv +
filtered_demo_PNC.csv | PNC_temp_func_log_log_scaling_plot_0.8-1.31_bonf_REML_netnames_gray.pdf +
log_log_temp_func_area_summary_results.csv **STable 1** |
| 8 | `Age_sensitivity_scatterplots_scaling.Rmd` | Plot age covariate sensitivity scatterplots | Local | PNC_PFNs_log_log_summary_results_bonf_REML_netnames.csv +
PNC_group_log_log_summary_results_bonf_REML_netnames.csv +
PNC_PFNs_log_log_no_age_summary_results_bonf_REML_netnames.csv +
PNC_group_log_log_no_age_summary_results_bonf_REML_netnames.csv | PFN_age_sensitivity_scatter_3_8_outlines_equality_residual_lines_no_legend.pdf +
Group_age_sensitivity_scatter_3_8_outlines_equality_residual_lines_no_legend.pdf +
Age_cov_model_corrs_PFN+Group.csv **SFig 3** |
| 9 | `Anderson_allometry_rank_comp.R` | Run comparison with Anderson allometry results | Local | PNC_PFNs_log_log_summary_results_bonf_REML_netnames.csv +
PNC_Group_atlas_PFN_sizes_and_avg_loading.csv  | Anderson_Spearman_11.csv +
Anderson_v_Sun_Yeo_11_size_3_8_outline.pdf **SFig 4** |

## Step 6. Network-level models of 22q11DS effect (Fig 4)

| Step | Script Name | Description | Run location | Dependencies | Output |
| --- | --- | --- | --- | --- | --- |
| 1 | `Models_22q_group_cleaned.Rmd` | Get relationship between TCA and 22q **Fig 4a** as well as 22q effects on group atlas networks with and without scaling control **Fig 4b** | Local | PNC_summary_group.csv
22q_summary_group.csv
matched_all_demo_QC_median_fd_r1x3.csv | 22q_impact_on_TCA_adj_raw_binary_plot_ggavg_REML_flipped_subclass.pdf  **Fig 4a**
22q_Group_no_TCA_age_summary_results_bonf_REML_netnames_subclass.csv **STable 2** +
22q_Group_no_TCA_plot_REML_bonf_EXP_REL_100perc_subclass.pdf **Fig 4b**
22q_Group_TCA_euler_age_summary_results_bonf_REML_netnames_subclass.csv **STable 2** +
22q_Group_TCA_euler_age_plot_REML_bonf_EXP_REL_100perc_subclass.pdf  **Fig 4b** |
| 2 | `Models_22q_PFN_cleaned.Rmd` | Get 22q effects on PFNs with and without scaling control **Fig 4c** | Local | PNC_summary_PFNs.csv
22q_summary_PFNs.csv
matched_all_demo_QC_median_fd_r1x3.csv | 22q_PNC_matched_all.csv +
22q_PFN_no_TCA_summary_results_bonf_REML_subclass.csv **STable 2** +
22q_PFN_no_TCA_plot_REML_bonf_EXP_REL_100perc_subclass.pdf  **Fig 4c**
22q_PFN_TCA_euler_age_summary_results_bonf_REML_subclass.csv **STable 2** +
22q_PFN_TCA_euler_age_plot_REML_bonf_EXP_REL_100perc_subclass.pdf **Fig 4c** |
| 3 | `Get_22q_effect_maps.R` | Get effect size maps of 22q effects of both PFNs and group atlas  **Fig 4d,e** | Local | hardparcel_group.dscalar.nii + 22q_Group_no_TCA_age_summary_results_bonf_REML_netnames_subclass.csv +
22q_Group_TCA_euler_age_summary_results_bonf_REML_netnames_subclass.csv +
22q_PFN_no_TCA_summary_results_bonf_REML_subclass.csv +
22q_PFN_TCA_euler_age_summary_results_bonf_REML_subclass.csv | 22q_group_TCA_uncont_unthres_subclass.dscalar.nii +
22q_group_TCA_unthres_subclass.dscalar.nii **Fig 4d** + 
22q_effect_on_PFNs_TCA_uncont_unthres_subclass.dscalar.nii +
22q_effect_on_PFNs_TCA_unthres_subclass.dscalar.nii  **Fig 4e** |
| 4 | `Test_diff_PFNs_v_group_22q_models.Rmd` | Test difference between PFN + group atlas 22q effect (debatable if needed to re-run; result is null across all networks) | Local
(~3 hours) | PNC_summary_PFNs.csv +
22q_summary_PFNs.csv +
PNC_summary_group.csv +
22q_summary_group.csv +
matched_all_demo_QC_median_fd_r1x3.csv | 22q_Group_vs_PFN_raw_matched_boot_results_two_sided.csv
Table **STable 2** |
| 5 | `Models_22q_PFNs_func_template_size_cleaned.Rmd` | Functional extent models (both with and without scaling control) | Local | PNC_template_summary_PFNs.csv +
22q_template_summary_PFNs.csv +
matched_all_demo_QC_median_fd_r1x3.csv +
PNC_summary_group.csv
22q_summary_group.csv | log_log_22q_temp_func_area_plot_subclass_bonf.png +
log_log_22q_temp_func_area_summary_results_subclass.csv +
log_log_22q_temp_func_area_no_TCA_plot_subclass_bonf.pdf +
log_log_22q_temp_func_area_no_TCA_summary_results_subclass.csv |
| 6 | `Models_22q_PFN_interX.Rmd` | Test interaction effects of 22q effects with scaling, sex, and age on PFN network areas | Local | PNC_summary_PFNs.csv +
22q_summary_PFNs.csv +
matched_all_demo_QC_median_fd_r1x3.csv | PFN_22qxTCA_interaction_summary_results_bonf_REML_netnames_subclass.csv +
22q_strat_PFNs_log_log_summary_results_bonf_REML_netnames.csv +
PNC_strat_PFNs_log_log_summary_results_bonf_REML_netnames.csv +
PNC_22q_PFN3_pooled_interaction_log_log_PFN_scaling.pdf +
PFN_22qxSex_interaction_summary_results_REML_bonf_netnames_subclass.csv +
PFN_22qxAge_interaction_summary_results_REML_bonf_netnames_subclass.csv +
PFN9_age_nteraction_standardized_rawscale_REML_subclass.pdf +
PFN6_age_interaction_standardized_rawscale_REML_subclass.pdf **EFig 3, STable 3** |
| 7 | `Models_22q_group_interX.Rmd` | Test interaction effects of 22q effects with scaling, sex, and age on group atlas network areas | Local | PNC_summary_group.csv +
22q_summary_group.csv +
matched_all_demo_QC_median_fd_r1x3.csv | Group_22qxTCA_interaction_summary_results_bonf_REML_netnames_subclass.csv +
22q_strat_Group_log_log_summary_results_bonf_REML_netnames.csv +
PNC_strat_Group_log_log_summary_results_bonf_REML_netnames.csv +
PNC_22q_PFN3_pooled_interaction_log_log_Group_scaling.pdf +
Group_22qxSex_interaction_summary_results_REML_bonf_netnames_subclass.csv +
Group_22qxAge_interaction_summary_results_REML_bonf_netnames_subclass.csv **EFig 3, STable 3** |
| 8 | `Age_sensitivity_scatterplots_22q.Rmd` | Plot age covariate sensitivity scatterplots | Local | 22q_PFN_TCA_euler_age_summary_results_bonf_REML_subclass.csv +
22q_Group_TCA_euler_age_summary_results_bonf_REML_netnames_subclass.csv +
22q_PFN_TCA_no_age_summary_results_bonf_REML_subclass.csv +
22q_Group_TCA_no_age_summary_results_bonf_REML_netnames_subclass.csv | 22q_PFN_age_sensitivity_scatter_3_8_outlines_equality_residual_lines_no_legend.pdf +
22q_Group_age_sensitivity_scatter_3_8_outlines_equality_residual_lines_no_legend.pdf +
22q_age_cov_model_corrs_PFN+Group.csv **SFig 7** |

## Step 3d. Get metrics- get features ready for vertex-level PFN models for PNC and 22q

| Step | Script Name | Description | Run location | Dependencies | Output |
| --- | --- | --- | --- | --- | --- |
| 1 | `build_feature_idx_mask.py` | Get non-all-zero across all participants indices (exlcudes low-signal regions):
`python build_feature_idx_mask.py \ --csv-path /cbica/projects/bbl_22q/analysis/allometry/inputs/filtered_demo_PNC.csv \ --fn-dir /cbica/projects/bbl_22q/analysis/pfn/data/PNC_PFNs/Personalized_FN \ --out-path /cbica/projects/bbl_22q/analysis/allometry/inputs/PNC_features_indices.npy` | CUBIC | filtered_demo_PNC.csv
+ /cbica/projects/bbl_22q/analysis/pfn/data/PNC_PFNs/Personalized_FN/sub*/FN.mat | PNC_features_indices.npy |
| 2 | `extract_PFN_loadings_normed.py` | Get variable normed PFN loadings | CUBIC | {sub}_PFN_loadings_normed.csv + PNC_features_indices.npy  |  |
| 2a | `PNC_run_extract_PFN_loadings_normed.sbatch` | PNC batch script for `extract_PFN_loadings_normed.py` | CUBIC | `extract_PFN_loadings_normed.py`  + filtered_demo_PNC.csv | PNC_PFNs_nonzero_normed_npz/sub-XXXX/ses-PNC1/PFN/sub-XXXX_ses-PNC1_PFN_loadings_masked_235355.npz |
| 2b | `22q_run_extract_PFN_loadings_normed.sbatch` | 22q batch script for `extract_PFN_loadings_normed.py` | CUBIC | `extract_PFN_loadings_normed.py`  + filtered_demo_22q.csv + area directory to resolve sub/sess directory structure | Final_PFNs_22q_nonzero_normed_npz/sub-XXXX/ses-YYYY/PFN/sub-XXXX_ses-YYYY_PFN_loadings_masked_235355.npz |

## Step 7a. Run vertex-level gams for normative scaling

| Step | Script Name | Description | Run location | Dependencies | Output |
| --- | --- | --- | --- | --- | --- |
| 1 | `PNC_build_feature_mat_vert_loadings.py` | Compiles subject-level PFN feature list npz files into hdf5 for PNC to facilitate gam models:
`python PNC_build_feature_mat_vert_loadings.py` | CUBIC | PNC_PFNs_nonzero_normed_npz/sub-XXXX/ses-PNC1/PFN/sub-XXXX_ses-PNC1_PFN_loadings_masked_235355.npz +
filtered_demo_PNC.csv | PNC_filtered_compiled_vert_normed_loadings.h5 |
| 2a | `TCA_log_PFN_vert_loadings_gams_chunk.R` | Run PFN gam models via chunks, also gives model-fit predictions based on inputs of 100 evenly spaced values between 1st and 99th percentile TSA | CUBIC
(~4 hours) | PNC_filtered_compiled_vert_normed_loadings.h5 +
PNC_filtered_all.csv +
`module load neuroR/0.2.0` | 091426_normed_TCA_vert_gam_results_nonstd_sex_avg_logTC/gam_chunk_%04d_feat_%d_%d.rds |
| 2b | `TCA_log_run_PFN_vert_loadings_gams.sbatch` | Batch script for `TCA_log_PFN_vert_loadings_gams_chunk.R` | CUBIC | `TCA_log_PFN_vert_loadings_gams_chunk.R`  |  |
| 2c | `TCA_log_compile_PFN_loadings_gam_chunks_into_hdf5.R` | Compiles rds gam result files into hdf5 file:
`Rscript TCA_log_compile_PFN_loadings_gam_chunks_into_hdf5.R \
--indir "/cbica/projects/bbl_22q/analysis/topography/results/091426_normed_TCA_vert_gam_results_nonstd_sex_avg_logTC/" \
--out-h5 "/cbica/projects/bbl_22q/analysis/topography/results/091426_normed_TCA_vert_gam_results_nonstd_sex_avg_logTC_compiled.h5" \
--total-len 235355 \
--compression-level 4 \
--chunk-rows 5000` | CUBIC | `module load neuroR/0.2.0` | 091426_normed_TCA_vert_gam_results_nonstd_sex_avg_logTC_compiled.h5 |
| 3 | `PNC_build_feature_mat_vert_SAs.py` | Compiles subject-level vertex SA feature list npz files across matched sample into hdf5 to facilitate gam models | CUBIC | PNC_areas/sub-XXXX/ses-PNC1/*fsLR_den-32k_vertex_area_map_smoothFWHM-10.dscalar.nii +
filtered_demo_PNC.csv | PNC_filtered_compiled_vertex_SAs_smoothed_10mm.h5 |
| 4a | `TCA_vert_SAs_gams_chunk.R` | Run vertex SA gam models via chunks | CUBIC
(~2 hours) | PNC_filtered_compiled_vertex_SAs_smoothed_10mm.h5 +
PNC_filtered_all.csv +
`module load neuroR/0.2.0` | TCA_vert_smoothed_gam_results/gam_chunk_%04d_feat_%d_%d.rds |
| 4b | `TCA_run_vert_SAs_gams.sbatch` | Batch script for `TCA_vert_SAs_gams_chunk.R` | CUBIC | `TCA_vert_SAs_gams_chunk.R` |  |
| 4c | `TCA_compile_vert_SAs_gam_chunks_into_hdf5.R` | Compiles rds files into hdf5 file:
`Rscript TCA_compile_vert_SAs_gam_chunks_into_hdf5.R \
--indir "/cbica/projects/bbl_22q/analysis/morphometry/results/TCA_vert_smoothed_gam_results/" \
--out-h5 "/cbica/projects/bbl_22q/analysis/morphometry/results/TCA_vert_smoothed_gam_results.h5" \
--total-len 59412 \
--compression-level 4 \
--chunk-rows 5000` | CUBIC | TCA_vert_smoothed_gam_results/gam_chunk_%04d_feat_%d_%d.rds +
`module load neuroR/0.2.0` | TCA_vert_smoothed_gam_results.h5 |

## Step 7b. Analyze effects- get beta effects size maps + cluster maps

| Step | Script Name | Description | Run location | Dependencies | Output |
| --- | --- | --- | --- | --- | --- |
| 1 | `FDR_correct_TCA_log_vert_loading_gams.py` | Compute FDR corrected p-vals from PFN vertex-level gam loading models and save them out along with betas:
`python FDR_correct_TCA_log_vert_loading_gams.py \ --h5 "/cbica/projects/bbl_22q/analysis/topography/results/091426_normed_TCA_vert_gam_results_nonstd_sex_avg_logTC_compiled.h5" \ --outdir "/cbica/projects/bbl_22q/analysis/topography/results/091426_TCA_vert_normed_loadings_FDR_pval_beta_logTC"` | CUBIC | 091426_normed_TCA_vert_gam_results_nonstd_sex_avg_logTC_compiled.h5 | 091426_TCA_vert_normed_loadings_FDR_pval_beta_logTC/logTC_gam_vert_loadings_PFN_XX_beta_fdr.csv |
| 2 | `TCA_count_sig_PFN_loadings_gams.R` | Counts number of significant vertices per network in each direction | Local | 091426_TCA_vert_normed_loadings_FDR_pval_beta_logTC/logTC_gam_vert_loadings_PFN_XX_beta_fdr.csv +
PFN_var_verts.csv | logTC_gam_vert_normed_loadings_FDR_beta_summary.csv
**ETable 1** |
| 3 | `TCA_write_cifti_PFN_loadings_gams.R` | Create effect size loading maps for each network (thresholded + unthresholded) + 50 mm clusters within effect size maps of each network, as well as maximum maps of abs value, pos, and neg effect sizes **Fig 3C** | Local | 091426_TCA_vert_normed_loadings_FDR_pval_beta_logTC/logTC_gam_vert_loadings_PFN_XX_beta_fdr.csv +
hardparcel_group.dscalar.nii + PNC_PFN_all_zero_mask.dscalar.nii +
tpl-fsLR_den-32k_hemi-L_midthickness.surf.gii +
tpl-fsLR_den-32k_hemi-R_midthickness.surf.gii | PFNX_50mm_cluster_binary_TCA.dscalar.nii +
ABS_MAX_logTC_PFN_loading_gam_weights_LOG1.5_unthres **Fig 3C + 6A** +
PFNX_logTC_PFN_loading_gam_weights_LOG1.5_unthresholded **SFig 6**
 |
| 4a-i | `TCA_POS_NEG_clusters_PFNID_main_effects.R` | Creates POS and NEG cluster mat files based on main effect networks from area models, taking maximum effect size if vertex passes cluster threshold | Local | PFNX_50mm_cluster_binary_TCA.dscalar.nii +
091426_TCA_vert_normed_loadings_FDR_pval_beta_logTC/logTC_gam_vert_loadings_PFN_XX_beta_fdr.csv | logTC_POS_PFN_ID_clust_main_effects_50mm_L.mat +
logTC_POS_PFN_ID_clust_main_effects_50mm_R.mat +
logTC_NEG_PFN_ID_clust_main_effects_50mm_L.mat +
logTC_NEG_PFN_ID_clust_main_effects_50mm_R.mat |
| 4a-ii | `TCA_POS_NEG_clusters_PFNID.R` | Same as 4a-i, but includes all networks | Local | PFNX_50mm_cluster_binary_TCA.dscalar.nii +
091426_TCA_vert_normed_loadings_FDR_pval_beta_logTC/logTC_gam_vert_loadings_PFN_XX_beta_fdr.csv | logTC_POS_PFN_ID_clust_50mm_L.mat +
logTC_POS_PFN_ID_clust_50mm_R.mat +
logTC_NEG_PFN_ID_clust_50mm_L.mat +
logTC_NEG_PFN_ID_clust_50mm_R.mat |
| 4b | `Labeling_PFNs_into_cifti_POS_NEG.m` | Assigns clusters to network colors in cifti files based on mat files
*(comment in/out main effects vs all)* | Local | logTC_POS_PFN_ID_clust_main_effects_50mm_L.mat +
logTC_POS_PFN_ID_clust_main_effects_50mm_R.mat +
logTC_NEG_PFN_ID_clust_main_effects_50mm_L.mat +
logTC_NEG_PFN_ID_clust_main_effects_50mm_R.mat
(same for all effects) | logTC_NEG_PFN_ID_clust_main_effects_50mm_AtlasLabel.dlabel.nii + 
logTC_POS_PFN_ID_clust_main_effects_50mm_AtlasLabel.dlabel.nii
(same for all effects) |
| 4c | `TCA_processing_cluster_ciftis.R` | Final processing step (medial wall) **Fig 3A**
*(comment in/out main effects vs all)* | Local | logTC_NEG_PFN_ID_clust_main_effects_50mm_AtlasLabel.dlabel.nii + 
logTC_POS_PFN_ID_clust_main_effects_50mm_AtlasLabel.dlabel.nii + (same for all effects)
hardparcel_group.dscalar.nii  | logTC_NEG_PFN_ID_clust_main_effects_50mm_mwall.dlabel.nii +
logTC_POS_PFN_ID_clust_main_effects_50mm_mwall.dlabel.nii **Fig 3A**
logTC_NEG_PFN_ID_clust_main_effects_50mm_mwall.dlabel.nii +
logTC_POS_PFN_ID_clust_main_effects_50mm_mwall.dlabel.nii **SFig 5** |
| 5a | `TCA_get_sig_PFN_net_tradeoffs_all.R` | Output directional tradeoff partners of each network based on vertex-level gam beta coefficients | Local | 091426_TCA_vert_normed_loadings_FDR_pval_beta_logTC/logTC_gam_vert_loadings_PFN_%02d_beta_fdr.csv
 | logTC_tradeoff_selected_networks_within90pct_all17.csv |
| 5b | `TCA_PFN_sankey_diagram_tradeoffs_territory.R` | Produce Sankey diagram of tradeoff partners | Local | logTC_tradeoff_selected_networks_within90pct_all17.csv | logTC_tradeoff_sankey_small_large_cortex_full_left_labels.pdf **EFig 1** |
| 6a | `Wald_test_FDR_correct_TCA_vert_SAs_gams.py` | Get sig via Wald test and FDR correct vertex SA allometry effects | CUBIC | TCA_vert_smoothed_gam_results.h5 | TCA_gam_vert_SA_beta_fdr_ISOMETRY.csv |
| 6b | `TCA_write_cifti_vert_SA_gams.R` | Create thresholded and unthresholded map of vert SA | Local | tpl-fsLR_den-32k_hemi-L_midthickness.surf.gii +
tpl-fsLR_den-32k_hemi-R_midthickness.surf.gii +
hardparcel_group.dscalar.nii +
TCA_gam_vert_SA_smoothed_beta_fdr_ISOMETRY.csv | Rel_1_logTCA_vert_SMOOTH_logSA_gam_weights_unthresholded.dscalar.nii +
Rel_1_logTCA_vert_SMOOTH_logSA_fdr_thresholded_ISO_ABS_50mm_CLUST.dscalar.nii **EFig 2**
 |

## Step 7c. Get predictions for 100 reference TCA levels→ 1st and 99th percentile maps (Fig 3) + movie:

| Step | Script Name | Description | Run location | Dependencies | Output |
| --- | --- | --- | --- | --- | --- |
| 1 | `hard_parcellate_loading_gam_predictions_100_frames_normed.py` | Computes winner-take-all PFN parcellation per cortical vertex for a range of TC area values (1st to 99th percentile)
based on compiled GAM predictions stored in an HDF5:
`python hard_parcellate_loading_gam_predictions_100_frames_normed.py \ --h5 "/cbica/projects/bbl_22q/analysis/topography/results/091426_normed_TCA_vert_gam_results_nonstd_sex_avg_logTC_compiled.h5" \ --outdir "/cbica/projects/bbl_22q/analysis/topography/results/091426_normed_gam_hard_parcellation_frames"` | CUBIC | 091426_normed_TCA_vert_gam_results_nonstd_sex_avg_logTC_compiled.h5 | Frame_###_PFN_GAM_hard_parcellation_L.mat
Frame_###_PFN_GAM_hard_parcellation_R.mat |
| 2a | `Labeling_vertex_gam_frames_into_ciftis.m` | Creates hard parcel cifti files based on 17 color maps for each of the 100 frames from 1st to 99th percentile
*(can edit to just produce maps of 1st frame and 100th frame if not making movie)* | Local | Frame_###_PFN_GAM_hard_parcellation_L.mat
Frame_###_PFN_GAM_hard_parcellation_R.mat | Frame_XXX/Frame_XXX_AtlasLabel.dlabel.nii |
| 2b | `Processing_vertex_gam_frame_ciftis.R` | Final processing step (add medial mall vertices)
(can edit code to just produce maps of 1st frame and 100th frame if not making movie) | Local | hardparcel_group.dscalar.nii + Frame_XXX/Frame_XXX_AtlasLabel.dlabel.nii | Frame_XXX/Frame_XXX_mwall.dlabel.nii |
| 3a | `Make_diff_maps_1st_99th_perc_preds.R` | Read in 1st and 99th percentile hard parcellation frames to calculate difference between maps for visualization | Local | 091426_VisualizeFolder/Frame_001/Frame_001_mwall.dlabel.nii +
091426_VisualizeFolder/Frame_100/Frame_100_mwall.dlabel.nii | stable_scaling_pred_topo_L.mat +
stable_scaling_pred_topo_R.mat +
delta_1st_scaling_pred_topo_L.mat +
delta_1st_scaling_pred_topo_R.mat +
delta_99th_scaling_pred_topo_L.mat +
delta_99th_scaling_pred_topo_R.mat |
| 3b | `Labeling_PFNs_into_cifti_PRED.m` | Labeling hard parcellation maps into cifti files based on 17 color maps | Local | stable_scaling_pred_topo_L.mat +
stable_scaling_pred_topo_R.mat +
delta_1st_scaling_pred_topo_L.mat +
delta_1st_scaling_pred_topo_R.mat +
delta_99th_scaling_pred_topo_L.mat +
delta_99th_scaling_pred_topo_R.mat | stable_scaling_pred_topo_AtlasLabel.dlabel.nii +
delta_1st_scaling_pred_topo_AtlasLabel.dlabel.nii +
delta_99th_scaling_pred_topo_AtlasLabel.dlabel.nii |
| 3c | `Processing_vertex_gam_pred_diff_ciftis.R` | Final processing step (add medial wall vertices) **Fig 3b** | Local | stable_scaling_pred_topo_AtlasLabel.dlabel.nii +
delta_1st_scaling_pred_topo_AtlasLabel.dlabel.nii +
delta_99th_scaling_pred_topo_AtlasLabel.dlabel.nii + hardparcel_group.dscalar.nii | stable_scaling_pred_topo_AtlasLabel_mwall.dlabel.nii +
delta_1st_scaling_pred_topo_AtlasLabel_mwall.dlabel.nii +
delta_99th_scaling_pred_topo_AtlasLabel_mwall.dlabel.nii **Fig 3b (overlay stable and delta maps in workbench)** |
| 4 | `Use_cifti-merge_create_dlabel_for_movie_with_group_atlas_fill.py` | Merge frames together into concatenated dlabel to create movie (as well as PNC hard parcellation for regions with no variability- invariant cores) | Local | Frame_XXX/Frame_XXX_mwall.dlabel.nii +
PNC_group_hard_parcellation_mwall.dlabel.nii | PFN_loading_normed_movie_frames_1-99q_mwall.dlabel.nii +
group_atlas_100frames.dlabel.nii
**Supplementary Video 1** |

## Step 8a. Run 22q vertex-level gams (with and without TCA covariate):

| Step | Script Name | Description | Run location | Dependencies | Output |
| --- | --- | --- | --- | --- | --- |
| 1 | `22q_build_feature_mat_vert_loadings.py` | Compiles subject-level PFN feature list npz files across matched sample into hdf5 to facilitate gam models:
`python 22q_build_feature_mat_vert_loadings.py` | CUBIC | PNC_PFNs_nonzero_normed_npz/sub-XXXX/ses-PNC1/PFN/sub-XXXX_ses-PNC1_PFN_loadings_masked_235355.npz +
Final_PFNs_22q_nonzero_normed_npz/sub-XXXX/ses-YYYY/PFN/sub-XXXX_ses-YYYY_PFN_loadings_masked_235355.npz +
matched_all_demo_QC_median_fd_r1x3.csv | 22q_PNC_215_matched_compiled_vert_normed_loadings.h5 |
| 2a | `22q_PFN_vert_loadings_gams_chunk.R` | Run PFN gam models via chunks, also gives model-fit predictions based 22q status | CUBIC
(~4 hours) | 22q_PNC_215_matched_compiled_vert_normed_loadings.h5 +
22q_PNC_matched_all.csv +
`module load neuroR/0.2.0` | 091426_normed_22q_vert_gam_results_nonstd_sex_avg_logTC_subclass/gam_chunk_%04d_feat_%d_%d.rds |
| 2b | `22q_run_PFN_vert_loadings_gams.sbatch` | Batch script for `22q_PFN_vert_loadings_gams_chunk.R` | CUBIC | `22q_PFN_vert_loadings_gams_chunk.R` |  |
| 2c | `22q_compile_PFN_loadings_gam_chunks_into_hdf5.R` | Compiles rds files into hdf5 file:
`Rscript 22q_compile_PFN_loadings_gam_chunks_into_hdf5.R \
--indir "/cbica/projects/bbl_22q/analysis/topography/results/091426_normed_22q_vert_gam_results_nonstd_sex_avg_logTC_subclass/" \
--out-h5 "/cbica/projects/bbl_22q/analysis/topography/results/091426_normed_22q_vert_gam_results_nonstd_sex_avg_logTC_subclass.h5" \
--total-len 235355 \
--compression-level 4 \
--chunk-rows 5000` | CUBIC | 091426_normed_22q_vert_gam_results_nonstd_sex_avg_logTC_subclass/gam_chunk_%04d_feat_%d_%d.rds + `module load neuroR/0.2.0` | 091426_normed_22q_vert_gam_results_nonstd_sex_avg_logTC_subclass.h5 |
| 3a | `22q_PFN_vert_loadings_gams_chunk_no_TCA_cov.R` | Same as 2a, with no TSA control | CUBIC
(~4 hours) | 22q_PNC_215_matched_compiled_vert_normed_loadings.h5 +
22q_PNC_matched_all.csv +
`module load neuroR/0.2.0` | 091426_normed_22q_vert_gam_results_nonstd_sex_avg_no_TCA_subclass/gam_chunk_%04d_feat_%d_%d.rds |
| 3b | `22q_run_PFN_vert_loadings_gams_no_TCA_cov.sbatch` | Same as 2b, with no TSA control | CUBIC | `22q_PFN_vert_loadings_gams_chunk_no_TCA_cov.R` |  |
| 3c | `22q_compile_PFN_loadings_gam_chunks_into_hdf5_no_TCA_cov.R` | Same as 2c, with no TSA control:
`Rscript 22q_compile_PFN_loadings_gam_chunks_into_hdf5_no_TCA_cov.R \
--indir "/cbica/projects/bbl_22q/analysis/topography/results/091426_normed_22q_vert_gam_results_nonstd_sex_avg_no_TCA_subclass/" \
--out-h5 "/cbica/projects/bbl_22q/analysis/topography/results/091426_normed_22q_vert_gam_results_nonstd_sex_avg_no_TCA_subclass.h5" \
--total-len 235355 \
--compression-level 4 \
--chunk-rows 5000` | CUBIC | 091426_normed_22q_vert_gam_results_nonstd_sex_avg_no_TCA_subclass/gam_chunk_%04d_feat_%d_%d.rds + `module load neuroR/0.2.0` | 091426_normed_22q_vert_gam_results_nonstd_sex_avg_no_TCA_subclass.h5 |
| 4 | `22q_build_feature_mat_vert_SAs.py` | Compiles subject-level vertex SA feature list npz files across matched sample into hdf5 to facilitate gam models:
`22q_build_feature_mat_vert_SAs.py` | CUBIC | PNC_areas/sub-XXXX/ses-PNC1/*fsLR_den-32k_vertex_area_map_smoothFWHM-10.dscalar.nii +
22q_areas/sub-XXXX/ses-YYYY/PFN/*fsLR_den-32k_vertex_area_map_smoothFWHM-10.dscalar.nii +
matched_all_demo_QC_median_fd_r1x3.csv | 22q_PNC_matched_compiled_vertex_SAs_smoothed_10mm.h5 |
| 5a | `22q_vert_SAs_gams_chunk.R` | Run vertex SA gam models via chunks | CUBIC
(~2 hours) | 22q_PNC_matched_compiled_vertex_SAs_smoothed_10mm.h5 +
22q_PNC_matched_all.csv +
`module load neuroR/0.2.0` | 092026_22q_vert_smoothed_gam_results_subclass/gam_chunk_%04d_feat_%d_%d.rds |
| 5b | `22q_run_vert_SAs_gams.sbatch` | Batch script for `22q_vert_SAs_gams_chunk.R` | CUBIC | `22q_vert_SAs_gams_chunk.R` |  |
| 5c | `22q_compile_vert_SAs_gam_chunks_into_hdf5.R` | Compiles rds files into hdf5 file:
`Rscript 22q_compile_vert_SAs_gam_chunks_into_hdf5.R \
--indir "/cbica/projects/bbl_22q/analysis/morphometry/results/092026_22q_vert_smoothed_gam_results_subclass/" \
--out-h5 "/cbica/projects/bbl_22q/analysis/morphometry/results/092026_22q_vert_smoothed_gam_results_subclass.h5" \
--total-len 59412 \
--compression-level 4 \
--chunk-rows 5000` | CUBIC | 092026_22q_vert_smoothed_gam_results_subclass/gam_chunk_%04d_feat_%d_%d.rds +
`module load neuroR/0.2.0` | 092026_22q_vert_smoothed_gam_results_subclass.h5 |
| 6a | `22q_vert_SAs_gams_chunk_no_TCA_cov.R` | Same as 2a, with no TSA control | CUBIC
(~2 hours) | 22q_PNC_matched_compiled_vertex_SAs_smoothed_10mm.h5 +
22q_PNC_matched_all.csv +
`module load neuroR/0.2.0` | 092026_22q_vert_smoothed_gam_results_no_TCA_subclass/gam_chunk_%04d_feat_*%*d_%d.rds |
| 6b | `22q_run_vert_SAs_gams_no_TCA_cov.sbatch` | Same as 2b, with no TSA control | CUBIC | `22q_vert_SAs_gams_chunk_no_TCA_cov.R` |  |
| 6c | `22q_compile_vert_SAs_gam_chunks_into_hdf5_no_TCA.R` | Same as 2c, with no TSA control:
`Rscript 22q_compile_vert_SAs_gam_chunks_into_hdf5_no_TCA.R \
--indir "/cbica/projects/bbl_22q/analysis/morphometry/results/092026_22q_vert_smoothed_gam_results_no_TCA_subclass/" \
--out-h5 "/cbica/projects/bbl_22q/analysis/morphometry/results/092026_22q_vert_smoothed_gam_results_no_TCA_subclass.h5" \
--total-len 59412 \
--compression-level 4 \
--chunk-rows 5000` | CUBIC | 092026_22q_vert_smoothed_gam_results_subclass_no_TCA/gam_chunk_%04d_feat_*%*d_%d.rds +
`module load neuroR/0.2.0` | 092026_22q_vert_smoothed_gam_results_no_TCA_subclass.h5 |

## Step 8b. Analyze effects for TCA controlled- get beta effect size maps + cluster maps:

| Step | Script Name | Description | Run location | Dependencies | Output |
| --- | --- | --- | --- | --- | --- |
| 1 | `FDR_correct_22q_vert_loading_gams.py` | Compute FDR corrected p-vals from PFN vertex-level gam loading models and save them out along with betas:
`python FDR_correct_22q_vert_loading_gams.py \
    --h5 "/cbica/projects/bbl_22q/analysis/topography/results/091426_normed_22q_vert_gam_results_nonstd_sex_avg_logTC_subclass.h5" \
    --outdir "/cbica/projects/bbl_22q/analysis/topography/results/091426_22q_logTC_vert_normed_loadings_FDR_pval_beta_subclass/"` | CUBIC | 091426_normed_22q_vert_gam_results_nonstd_sex_avg_logTC_subclass.h5 | 091426_22q_logTC_vert_normed_loadings_FDR_pval_beta_subclass/stat_22q_gam_vert_loadings_PFN_XX_beta_fdr.csv |
| 2 | `22q_count_sig_PFN_loadings_gams.R` | Counts number of significant vertices per network in each direction
*(comment in/out TCA vs no TCA control)* | Local | 091426_22q_logTC_vert_normed_loadings_FDR_pval_beta_subclass/stat_22q_gam_vert_loadings_PFN_XX_beta_fdr.csv +
PFN_var_verts.csv | 22q_gam_vert_normed_loadings_FDR_beta_summary_TCA.csv **ETable 2** |
| 3 | `22q_write_cifti_PFN_loadings_gams.R` | Create effect size loading maps for each network (thresholded + unthresholded) + 50 mm clusters within effect size maps of each network **Fig 5B**, as well as maximum maps of abs effect sizes | Local | 091426_22q_logTC_vert_normed_loadings_FDR_pval_beta_subclass/stat_22q_gam_vert_loadings_PFN_##_beta_fdr.csv +
hardparcel_group.dscalar.nii + PNC_PFN_all_zero_mask.dscalar.nii +
tpl-fsLR_den-32k_hemi-L_midthickness.surf.gii +
tpl-fsLR_den-32k_hemi-R_midthickness.surf.gii | PFNX_50mm_cluster_binary_22q.dscalar.nii +
PFNX_22q_PFN_loading_gam_weights_unthresholded **Fig 5B- networks 9, 7, 5, 14, 6, 10** +
ABS_MAX_22q_PFN_loading_gam_weights_unthres  F**ig 6A;**
**SFig 9** |
| 4a | `22q_POS_NEG_clusters_PFNID.R` | Creates POS and NEG clusters, taking maximum effect size if vertex passes cluster threshold | Local | PFNX_50mm_cluster_binary_22q.dscalar.nii +
091426_22q_logTC_vert_normed_loadings_FDR_pval_beta_subclass/stat_22q_gam_vert_loadings_PFN_##_beta_fdr.csv  | 22q_POS_PFN_ID_clust_50mm_L.mat +
22q_POS_PFN_ID_clust_50mm_R.mat +
22q_NEG_PFN_ID_clust_50mm_L.mat +
22q_NEG_PFN_ID_clust_50mm_R.mat |
| 4b | `Labeling_PFNs_into_cifti_POS_NEG.m` | Assigns clusters to network colors in cifti files based on mat files
*(comment in/out TCA vs no TCA VisualizeFolder + MapSuffix)* | Local | 22q_POS_PFN_ID_clust_50mm_L.mat +
22q_POS_PFN_ID_clust_50mm_R.mat +
22q_NEG_PFN_ID_clust_50mm_L.mat +
22q_NEG_PFN_ID_clust_50mm_R.mat | 22q_NEG_PFN_ID_clust_50mm_AtlasLabel.dlabel.nii + 
22q_POS_PFN_ID_clust_50mm_AtlasLabel.dlabel.nii |
| 4c | `22q_processing_cluster_ciftis.R` | Final processing step (medial wall) **Fig 5A** | Local | 22q_NEG_PFN_ID_clust_50mm_AtlasLabel.dlabel.nii + 
22q_POS_PFN_ID_clust_50mm_AtlasLabel.dlabel.nii +
hardparcel_group.dscalar.nii  | 22q_NEG_PFN_ID_clust_50mm_AtlasLabel_mwall.dlabel.nii + 
22q_POS_PFN_ID_clust_50mm_AtlasLabel_mwall.dlabel.nii  **Fig 5A** |
| 5a | `22q_get_sig_PFN_net_tradeoffs_all.R` | Output directional tradeoff partners of each network based on vertex-level gam beta coefficients | Local | 091426_22q_logTC_vert_normed_loadings_FDR_pval_beta_subclass/stat_22q_gam_vert_loadings_PFN_%02d_beta_fdr.csv
 | stat_22q_tradeoff_selected_networks_within90pct_all17_TCA.csv |
| 5b | `22q_PFN_sankey_diagram_tradeoffs_territory.R` | Produce Sankey diagram of tradeoff partners | Local | 22q_tradeoff_selected_networks_within90pct_all17_TCA.csv | 22q_tradeoff_sankey_control_22q11DS_TCA.pdf **EFig 4**  |
| 6a | `FDR_correct_22q_vert_SAs_gams.py` | Compute FDR corrected p-vals from vertex-level SA gam loading models and save them out along with betas:
`python FDR_correct_22q_vert_SAs_gams.py \
--h5 "/cbica/projects/bbl_22q/analysis/morphometry/results/092026_22q_vert_smoothed_gam_results_subclass.h5" \
--outdir "/cbica/projects/bbl_22q/analysis/morphometry/results/092026_22q_vert_smoothed_FDR_pval_beta_subclass"` | CUBIC | 092026_22q_vert_smoothed_gam_results_subclass.h5 | 092026_22q_vert_smoothed_FDR_pval_beta_subclass/22q_gam_vert_SA_smoothed_subclass_beta_fdr.csv |
| 6b | `22q_write_cifti_vert_SA_gams_exp_log.R` | Create thresholded and unthresholded map of vert SA | Local | tpl-fsLR_den-32k_hemi-L_midthickness.surf.gii +
tpl-fsLR_den-32k_hemi-R_midthickness.surf.gii +
hardparcel_group.dscalar.nii +
092026_22q_vert_smoothed_FDR_pval_beta_subclass/22q_gam_vert_SA_smoothed_subclass_beta_fdr.csv | 22q_vert_SA_SMOOTH_subclass_gam_weights_EXP_REL_1_unthresholded.dscalar.nii +
22q_vert_SA_SMOOTH_subclass_gam_weights_EXP_REL_1_fdr_thresholded_50mm_CLUST.dscalar.nii **EFig 5**
 |

## Step 8c. Analyze effects for TCA uncontrolled- get beta effect size maps + cluster maps (can run alongside step 8b):

| Step | Script Name | Description | Run location | Dependencies | Output |
| --- | --- | --- | --- | --- | --- |
| 1 | `FDR_correct_22q_vert_loading_gams.py` | Compute FDR corrected p-vals from PFN vertex-level gam loading models (no TCA) and save them out along with betas:
`python FDR_correct_22q_vert_loading_gams.py \
    --h5 "/cbica/projects/bbl_22q/analysis/topography/results/091426_normed_22q_vert_gam_results_nonstd_sex_avg_no_TCA_subclass.h5" \
    --outdir "/cbica/projects/bbl_22q/analysis/topography/results/091426_22q_no_TCA_vert_normed_loadings_FDR_pval_beta_subclass/"` | CUBIC | 091426_normed_22q_vert_gam_results_nonstd_sex_avg_no_TCA_subclass.h5 | 091426_22q_no_TCA_vert_normed_loadings_FDR_pval_beta_subclass/stat_22q_gam_vert_loadings_PFN_XX_beta_fdr.csv |
| 2 | `22q_count_sig_PFN_loadings_gams.R` | Counts number of significant vertices per network in each direction
*(comment in/out TCA vs no TCA control)* | Local | 091426_22q_no_TCA_vert_normed_loadings_FDR_pval_beta_subclass/stat_22q_gam_vert_loadings_PFN_XX_beta_fdr.csv +
PFN_var_verts.csv | 22q_gam_vert_normed_loadings_FDR_beta_summary_no_TCA.csv **ETable 2** |
| 3 | `22q_write_cifti_PFN_loadings_gams_no_TCA.R` | Create effect size loading maps for each network (thresholded + unthresholded) + 50 mm clusters within effect size maps of each network, as well as maximum maps of abs effect sizes  | Local | 091426_22q_no_TCA_vert_normed_loadings_FDR_pval_beta_subclass/stat_22q_gam_vert_loadings_PFN_XX_beta_fdr.csv +
hardparcel_group.dscalar.nii + PNC_PFN_all_zero_mask.dscalar.nii +
tpl-fsLR_den-32k_hemi-L_midthickness.surf.gii +
tpl-fsLR_den-32k_hemi-R_midthickness.surf.gii | PFNX_50mm_cluster_binary_no_TCA.dscalar.nii +
ABS_MAX_22q_PFN_loading_gam_weights_unthres_no_TCA
 |
| 4a | `22q_POS_NEG_clusters_PFNID_no_TCA.R` | Creates POS and NEG clusters, taking maximum effect size if vertex passes cluster threshold | Local | PFNX_50mm_cluster_binary_no_TCA.dscalar.nii +
091426_22q_no_TCA_vert_normed_loadings_FDR_pval_beta_subclass/stat_22q_gam_vert_loadings_PFN_XX_beta_fdr.csv | 22q_POS_PFN_ID_clust_50mm_no_TCA_L.mat +
22q_POS_PFN_ID_clust_50mm_no_TCA_R.mat +
22q_NEG_PFN_ID_clust_50mm_no_TCA_L.mat +
22q_NEG_PFN_ID_clust_50mm_no_TCA_R.mat |
| 4b | `Labeling_PFNs_into_cifti_POS_NEG.m` | Assigns clusters to network colors in cifti files based on mat files
*(comment in/out TCA vs no TCA VisualizeFolder + MapSuffix)* | Local | 22q_POS_PFN_ID_clust_50mm_no_TCA_L.mat +
22q_POS_PFN_ID_clust_50mm_no_TCA_R.mat +
22q_NEG_PFN_ID_clust_50mm_no_TCA_L.mat +
22q_NEG_PFN_ID_clust_50mm_no_TCA_R.mat | 22q_NEG_PFN_ID_clust_50mm_no_TCA_AtlasLabel.dlabel.nii + 
22q_POS_PFN_ID_clust_50mm_no_TCA_AtlasLabel.dlabel.nii |
| 4c | `22q_processing_cluster_ciftis.R` | Final processing step (medial wall) | Local | 22q_NEG_PFN_ID_clust_50mm_no_TCA_AtlasLabel.dlabel.nii + 
22q_POS_PFN_ID_clust_50mm_no_TCA_AtlasLabel.dlabel.nii+
hardparcel_group.dscalar.nii  | 22q_NEG_PFN_ID_clust_50mm_no_TCA_mwall.dlabel.nii +
22q_POS_PFN_ID_clust_50mm_no_TCA_mwall.dlabel.nii **SFig 8** |
| 5a | `22q_get_sig_PFN_net_tradeoffs_all.R` | Output directional tradeoff partners of each network based on vertex-level gam beta coefficients | Local | 091426_22q_logTC_vert_normed_loadings_FDR_pval_beta_subclass/stat_22q_gam_vert_loadings_PFN_%02d_beta_fdr.csv
 | stat_22q_tradeoff_selected_networks_within90pct_all17_no_TCA.csv |
| 5b | `22q_PFN_sankey_diagram_tradeoffs_territory.R` | Produce Sankey diagram of tradeoff partners | Local | 22q_tradeoff_selected_networks_within90pct_all17_no_TCA.csv | 22q_tradeoff_sankey_control_22q11DS_no_TCA.svg
**EFig 4** |
| 6 | `FDR_correct_22q_vert_SAs_gams.py` | Compute FDR corrected p-vals from vertex-level SA gam loading models and save them out along with betas:
`python FDR_correct_22q_vert_SAs_gams.py \
--h5 "/cbica/projects/bbl_22q/analysis/morphometry/results/092026_22q_vert_smoothed_gam_results_no_TCA_subclass.h5" \
--outdir "/cbica/projects/bbl_22q/analysis/morphometry/results/092026_22q_vert_smoothed_FDR_pval_beta_no_TCA_subclass"` | CUBIC | 092026_22q_vert_smoothed_gam_results_no_TCA_subclass.h5 | 092026_22q_vert_smoothed_FDR_pval_beta_no_TCA_subclass/22q_gam_vert_SA_smoothed_subclass_beta_fdr.csv |
| 6b | `22q_write_cifti_vert_SA_gams_exp_log.R` | Create thresholded and unthresholded map of vert SA | Local | tpl-fsLR_den-32k_hemi-L_midthickness.surf.gii +
tpl-fsLR_den-32k_hemi-R_midthickness.surf.gii +
hardparcel_group.dscalar.nii +
092026_22q_vert_smoothed_FDR_pval_beta_no_TCA_subclass/22q_gam_vert_SA_smoothed_subclass_beta_fdr.csv | 22q_vert_SA_SMOOTH_no_TCA_subclass_gam_weights_EXP_REL_1_unthresholded.dscalar.nii +
22q_vert_SA_SMOOTH_no_TCA_subclass_gam_weights_EXP_REL_1_fdr_thresholded_50mm_CLUST.dscalar.nii **EFig 5**
 |

## Step 9. Cross-effect spin testing and correlations (Fig 6):

| Step | Script Name | Description | Run location | Dependencies | Output |
| --- | --- | --- | --- | --- | --- |
| 1a | `PFN_loading_MAD_var.py` | Compute median absolute deviation (MAD) of each PFN loading across PNC participants | CUBIC | filtered_demo_PNC.csv +
FN.mat per subject | PFN_loading_normed_MAD.mat |
| 1b | `run_PFN_loading_MAD_var.sbatch` | Wrapper script for `PFN_loading_MAD_var.py` | CUBIC | `PFN_loading_MAD_var.py` |  |
| 2 | `write_MAD_map.R` | Save out ciftis of MAD maps of PFN variability | Local | hardparcel_group.dscalar.nii +
PNC_PFN_all_zero_mask.dscalar.nii +
PFN_loading_normed_MAD.mat | PFN_X_MAD.dscalar.nii +
Avg_MAD.csv +
MAD_Avg.dscalar.nii |
| 3 | `Regress_out_MAD_from_PFN_beta_maps.R` | Regress out PFN variability from both scaling and 22q beta maps | Local | hardparcel_group.dscalar.nii +
ABS_MAX_logTC_PFN_loading_gam_weights_LOG1.5_unthres.dscalar.nii +
ABS_MAX_22q_PFN_loading_gam_weights_unthres.dscalar.nii +
MAD_avg.dscalar.nii | Scaling_MAD_resid_normed.dscalar.nii
del_22q_MAD_resid_normed.dscalar.nii |
| 4 | `Convert.bat` | Convert dscalars into giftis for spin testing | Local | Input dscalar in same folder as script + Output subdirectory named GIFTI | Converted gifti files |
| 5 | `Spin_testing_effect_size_and_annotated_maps.py` | Spin test all effect size maps against each other (**Fig 6a**) as well as against 8 cortical hierarchy maps | Local | Scaling_MAD_resid_normed.gii + 
del_22q_MAD_resid_normed.gii +
MAD_Avg.gii +
Rel_1_logTCA_vert_SMOOTH_logSA_gam_weights_unthresholded.gii +
ABS_MAX_logTC_PFN_loading_gam_weights_LOG1.5_unthres.gii +
22q_vert_SA_SMOOTH_subclass_gam_weights_EXP_REL_1_unthresholded.gii +
ABS_MAX_22q_PFN_loading_gam_weights_unthres.gii

 | {source_map}_spin_results_w_MAD_5000.csv
(Stats of **Fig 6a**)
**STable 4** |
| 6 | `Plot_22q_v_PNC_func_ext_scatter.Rmd` | Get scatter plot and correlation between template-based network functional extent effects of normative scaling and 22q **Fig 6b** | Local | log_log_22q_temp_func_area_summary_results_subclass.csv +
log_log_temp_func_area_summary_results.csv | Func_size_Scaling_vs_22q_effects_points_3_8_subclass_log_log.pdf **Fig 6b**
+ Func_ext_temp_scaling_v_22q_corr_subclass_log_log.csv  |
| 7 | `Bootstrap_22q_v_PNC_func_ext.Rmd` | Bootstrap test of cross-effect functional extent correlation (step 6) via matched-subclass bootstrap resampling for 22q functional extent effects and recalculating Pearson r with fixed normative allometry coefficients | Local | PNC_template_summary_PFNs.csv +
22q_template_summary_PFNs.csv +
matched_all_demo_QC_median_fd_r1x3.csv +
PNC_summary_group.csv +
22q_summary_group.csv +
log_log_temp_func_area_summary_results.csv +
 | Figure6B_boot_BCa_summary.csv **Fig 6b** |