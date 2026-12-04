
library(gifti)
library(R.matlab)
library(RNifti)
library(ciftiTools)
ciftiTools.setOption('wb_path', '/workbench')
library(ggplot2)

dirout <- "C:/Users/kevin/OneDrive/Documents/NGG_PhD/Alexander-Bloch/22q_Project/Analyses/Results/22q_vert_SA_gam_results/Maps/"
dir.create(dirout)

#Surface files needed for clustering
L_surf_file <- 'C:/Users/kevin/OneDrive/Documents/NGG_PhD/Alexander-Bloch/22q_Project/Analyses/Inputs/tpl-fsLR_den-32k_hemi-L_midthickness.surf.gii'
R_surf_file <- 'C:/Users/kevin/OneDrive/Documents/NGG_PhD/Alexander-Bloch/22q_Project/Analyses/Inputs/tpl-fsLR_den-32k_hemi-R_midthickness.surf.gii'

PFNs_hardparcel<-read_cifti('C:/Users/kevin/OneDrive/Documents/NGG_PhD/Alexander-Bloch/22q_Project/hardparcel_group.dscalar.nii')

#BETA MAP FOR 22Q GAM MODEL OF VERTEX SA, EXP LOG BETAS

  #read in weights and p-vals of GAMs
  stat_22q_vert_SA <- read.csv(sprintf("C:/Users/kevin/OneDrive/Documents/NGG_PhD/Alexander-Bloch/22q_Project/Analyses/Results/22q_vert_SA_gam_results/22q_gam_vert_SA_smoothed_no_TCA_subclass_beta_fdr.csv"))
  
  #assign weights to left hemi
  vertex_weights_lh <- matrix(0,29696,1)
  for (i in c(1:29696)) {
    if (is.na(stat_22q_vert_SA[i,3])) {
      next
    }
    if (stat_22q_vert_SA[i,3] < 0.05) { #threshold by fdr p-vals
      vertex_weights_lh[i,1] <- exp(stat_22q_vert_SA[i,2]) - 1 # set vertex to EXP'd beta weight relative to 1
    }
  }
  
  #assign weights to right hemi
  vertex_weights_rh <- matrix(0,29716,1)
  for (i in c(1:29716)) {
    if (is.na(stat_22q_vert_SA[i+29696,3])) {
      next
    }
    if (stat_22q_vert_SA[i+29696,3] < 0.05) { #threshold by fdr p-vals
      vertex_weights_rh[i,1] <- exp(stat_22q_vert_SA[i+29696,2]) - 1 # set vertex to EXP'd beta weight relative to 1
    }
  }
  
  #define map variable using hard parcel cifti file
  Weight_map <- PFNs_hardparcel
  
  #assign weight values into hard parcel as template
  Weight_map$data$cortex_left <- vertex_weights_lh
  Weight_map$data$cortex_right <- vertex_weights_rh
  
  #add back in medial wall
  Weight_map_med <- move_from_mwall(Weight_map)
  
  #define output file for averaged map
  outfile <- paste0(dirout,'22q_vert_SA_SMOOTH_no_TCA_subclass_gam_weights_EXP_REL_1_fdr_thresholded')
  
  #save out cifti file
  write_cifti(Weight_map_med,outfile)
  
  #save out ABS beta cifti file (MED WALL NOT ADDED BACK IN)
  abs_dirout <- "C:/Users/kevin/OneDrive/Documents/NGG_PhD/Alexander-Bloch/22q_Project/Analyses/Results/22q_vert_SA_gam_results/Maps/ABS_maps/"
  dir.create(abs_dirout)
  Weight_map_abs <- PFNs_hardparcel
  abs_vertex_weights_lh <- abs(vertex_weights_lh)
  abs_vertex_weights_rh <- abs(vertex_weights_rh)
  Weight_map_abs$data$cortex_left <- abs_vertex_weights_lh
  Weight_map_abs$data$cortex_right <- abs_vertex_weights_rh
  outfile_abs <- paste0(abs_dirout,'22q_vert_SA_SMOOTH_no_TCA_subclass_gam_weights_EXP_REL_1_fdr_thresholded_ABS')
  write_cifti(Weight_map_abs,outfile_abs)

  #find clusters using 50 mm2 surface area threshold in cifti, based on abs value beta maps
  infile <- outfile_abs
  bin_dirout <- "C:/Users/kevin/OneDrive/Documents/NGG_PhD/Alexander-Bloch/22q_Project/Analyses/Results/22q_vert_SA_gam_results/Maps/Binary_cluster_maps/"
  dir.create(bin_dirout)
  clust_file <- paste0(bin_dirout,'22q_vert_SA_SMOOTH_no_TCA_subclass_50mm_cluster_binary.dscalar.nii')
  cmd <- paste0('wb_command -cifti-find-clusters ',infile,'.dscalar.nii ',1e-12,' ',50,' ',0,' ',0,' COLUMN ',clust_file,' -left-surface ',L_surf_file,' -right-surface ',R_surf_file)
  system(cmd)

  #read in clustered vertices and relabel them with vertex gam weight
  clust_dirout <- "C:/Users/kevin/OneDrive/Documents/NGG_PhD/Alexander-Bloch/22q_Project/Analyses/Results/22q_vert_SA_gam_results/Maps/Cluster_maps/"
  dir.create(clust_dirout)
  clust_cifti<-read_cifti(clust_file) #cluster binary cifti
  #L hemi
  vertex_weight_clust_lh <- matrix(0,29696)
  clusts_lh <- clust_cifti$data$cortex_left
  for (i in c(1:29696)) {
    if (clusts_lh[i] > 0){ #if vertex passed cluster threshold
      vertex_weight_clust_lh[i] <- exp(stat_22q_vert_SA[i,2]) - 1 #if in cluster, set vertex to EXP'd beta weight relative to 1
    }
  }
  #R hemi
  vertex_weight_clust_rh <- matrix(0,29716)
  clusts_rh <- clust_cifti$data$cortex_right
  for (i in c(1:29716)) {
    if (clusts_rh[i] > 0){ #if vertex passed cluster threshold
      vertex_weight_clust_rh[i,1] <- exp(stat_22q_vert_SA[i+29696,2]) - 1 #if in cluster, set vertex to EXP'd beta weight relative to 1
    }
  }

  #define clustered map variable using weights_cifti file
  Weight_map_clustered <- PFNs_hardparcel

  #assign weight values into hard parcel as template
  Weight_map_clustered$data$cortex_left <- vertex_weight_clust_lh
  Weight_map_clustered$data$cortex_right <- vertex_weight_clust_rh

  #add back in medial wall
  Weight_map_clustered_med <- move_to_mwall(Weight_map_clustered)

  #define output file for averaged map
  clust_outfile <- paste0(clust_dirout,'22q_vert_SA_SMOOTH_no_TCA_subclass_gam_weights_EXP_REL_1_fdr_thresholded_50mm_CLUST')

  #save out cifti file
  write_cifti(Weight_map_clustered_med,clust_outfile)


unthres_dirout <- "C:/Users/kevin/OneDrive/Documents/NGG_PhD/Alexander-Bloch/22q_Project/Analyses/Results/22q_vert_SA_gam_results/Maps/Unthresholded/"
dir.create(unthres_dirout)

#BETA MAP FOR 22Q GAM MODELS OF VERTEX SA, UNTHRESHOLDED

  #read in weights and p-vals of GAMs
  stat_22q_vert_SA <- read.csv(sprintf("C:/Users/kevin/OneDrive/Documents/NGG_PhD/Alexander-Bloch/22q_Project/Analyses/Results/22q_vert_SA_gam_results/22q_gam_vert_SA_smoothed_no_TCA_subclass_beta_fdr.csv"))
  
  #assign weights to left hemi
  vertex_weights_lh <- matrix(0,29696,1)
  for (i in c(1:29696)) {
    vertex_weights_lh[i,1] <- exp(stat_22q_vert_SA[i,2]) - 1 # set vertex to EXP'd beta weight relative to 1
  }
  
  #assign weights to right hemi
  vertex_weights_rh <- matrix(0,29716,1)
  for (i in c(1:29716)) {
    vertex_weights_rh[i,1] <- exp(stat_22q_vert_SA[i+29696,2]) - 1 # set vertex to EXP'd beta weight relative to 1
  }
  
  #define map variable using hard parcel cifti file
  Weight_map <- PFNs_hardparcel
  
  #assign weight values into hard parcel as template
  Weight_map$data$cortex_left <- vertex_weights_lh
  Weight_map$data$cortex_right <- vertex_weights_rh
  
  #add back in medial wall
  Weight_map_med <- move_from_mwall(Weight_map)
  
  #define output file for averaged map
  outfile_unthres <- paste0(unthres_dirout,'22q_vert_SA_SMOOTH_no_TCA_subclass_gam_weights_EXP_REL_1_unthresholded')
  
  #save out cifti file
  write_cifti(Weight_map_med,outfile_unthres)