
library(gifti)
library(R.matlab)
library(RNifti)
library(ciftiTools)
ciftiTools.setOption('wb_path', '/workbench')
library(ggplot2)

dirout <- "C:/Users/kevin/OneDrive/Documents/NGG_PhD/Alexander-Bloch/22q_Project/Analyses/Results/TCA_vert_SA_gam_results/Maps/"
dir.create(dirout)

#Surface files needed for clustering
L_surf_file <- 'C:/Users/kevin/OneDrive/Documents/NGG_PhD/Alexander-Bloch/22q_Project/Analyses/Inputs/tpl-fsLR_den-32k_hemi-L_midthickness.surf.gii'
R_surf_file <- 'C:/Users/kevin/OneDrive/Documents/NGG_PhD/Alexander-Bloch/22q_Project/Analyses/Inputs/tpl-fsLR_den-32k_hemi-R_midthickness.surf.gii'

PFNs_hardparcel<-read_cifti('C:/Users/kevin/OneDrive/Documents/NGG_PhD/Alexander-Bloch/22q_Project/hardparcel_group.dscalar.nii')

#BETA MAP FOR TCA GAM MODEL OF VERTEX SA (ALLOMETRY)

  #read in weights and p-vals of GAMs
  TCA_vert_SA <- read.csv(sprintf("C:/Users/kevin/OneDrive/Documents/NGG_PhD/Alexander-Bloch/22q_Project/Analyses/Results/TCA_vert_SA_gam_results/TCA_gam_vert_SA_smoothed_beta_fdr_ISOMETRY.csv"))
  
  #assign weights to left hemi
  vertex_weights_lh <- matrix(0,29696,1)
  for (i in c(1:29696)) {
    if (is.na(TCA_vert_SA[i,3])) {
      next
    }
    if (TCA_vert_SA[i,3] < 0.05) { #threshold by fdr p-vals
      vertex_weights_lh[i,1] <- TCA_vert_SA[i,2] - 1 # RELATIVE TO 1 FOR ALLOMETRIC INTERPRETATION
    }
  }
  
  #assign weights to right hemi
  vertex_weights_rh <- matrix(0,29716,1)
  for (i in c(1:29716)) {
    if (is.na(TCA_vert_SA[i+29696,3])) {
      next
    }
    if (TCA_vert_SA[i+29696,3] < 0.05) { #threshold by fdr p-vals
      vertex_weights_rh[i,1] <- TCA_vert_SA[i+29696,2] - 1 # RELATIVE TO 1 FOR ALLOMETRIC INTERPRETATION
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
  outfile <- paste0(dirout,'Rel_1_logTCA_vert_SMOOTH_logSA_gam_weights_fdr_thresholded_ISO')
  
  #save out cifti file
  write_cifti(Weight_map_med,outfile)

  #save out ABS beta cifti file (MED WALL NOT ADDED BACK IN)
  abs_dirout <- "C:/Users/kevin/OneDrive/Documents/NGG_PhD/Alexander-Bloch/22q_Project/Analyses/Results/TCA_vert_SA_gam_results/Maps/ABS_maps/"
  dir.create(abs_dirout)
  Weight_map_abs <- PFNs_hardparcel
  abs_vertex_weights_lh <- abs(vertex_weights_lh)
  abs_vertex_weights_rh <- abs(vertex_weights_rh)
  Weight_map_abs$data$cortex_left <- abs_vertex_weights_lh
  Weight_map_abs$data$cortex_right <- abs_vertex_weights_rh
  outfile_abs <- paste0(abs_dirout,'Rel_1_logTCA_vert_SMOOTH_logSA_gam_weights_fdr_thresholded_ISO_ABS')
  write_cifti(Weight_map_abs,outfile_abs)
  
  #find clusters using 50 mm2 surface area threshold in cifti, based on abs value beta maps
  infile <- outfile_abs
  bin_dirout <- "C:/Users/kevin/OneDrive/Documents/NGG_PhD/Alexander-Bloch/22q_Project/Analyses/Results/TCA_vert_SA_gam_results/Maps/Binary_cluster_maps/"
  dir.create(bin_dirout)
  clust_file <- paste0(bin_dirout,'Rel_1_logTCA_vert_SMOOTH_logSA_50mm_cluster_binary.dscalar.nii')
  cmd <- paste0('wb_command -cifti-find-clusters ',infile,'.dscalar.nii ',1e-12,' ',50,' ',0,' ',0,' COLUMN ',clust_file,' -left-surface ',L_surf_file,' -right-surface ',R_surf_file)
  system(cmd)
  
  #read in clustered vertices and relabel them with vertex gam weight
  clust_dirout <- "C:/Users/kevin/OneDrive/Documents/NGG_PhD/Alexander-Bloch/22q_Project/Analyses/Results/TCA_vert_SA_gam_results/Maps/Cluster_maps/"
  dir.create(clust_dirout)
  clust_cifti<-read_cifti(clust_file) #cluster binary cifti
  #L hemi
  vertex_weight_clust_lh <- matrix(0,29696)
  clusts_lh <- clust_cifti$data$cortex_left
  for (i in c(1:29696)) {
    if (clusts_lh[i] > 0){ #if vertex passed cluster threshold
      vertex_weight_clust_lh[i] <- TCA_vert_SA[i,2] - 1 # RELATIVE TO 1 FOR ALLOMETRIC INTERPRETATION
    }
  }
  #R hemi
  vertex_weight_clust_rh <- matrix(0,29716)
  clusts_rh <- clust_cifti$data$cortex_right
  for (i in c(1:29716)) {
    if (clusts_rh[i] > 0){ #if vertex passed cluster threshold
      vertex_weight_clust_rh[i,1] <- TCA_vert_SA[i+29696,2] - 1 # RELATIVE TO 1 FOR ALLOMETRIC INTERPRETATION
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
  clust_outfile <- paste0(clust_dirout,'Rel_1_logTCA_vert_SMOOTH_logSA_fdr_thresholded_ISO_ABS_50mm_CLUST')
  
  #save out cifti file
  write_cifti(Weight_map_clustered_med,clust_outfile)
  
  
#GET ALL ZERO MASK FOR SPIN TESTING
PFNs_all_zero_mask<-read_cifti('C:/Users/kevin/OneDrive/Documents/NGG_PhD/Alexander-Bloch/22q_Project/PNC_data/PNC_PFN_all_zero_mask.dscalar.nii')
all_zero_lh <- PFNs_all_zero_mask$data$cortex_left
all_zero_rh <- PFNs_all_zero_mask$data$cortex_right
  
  #define low sig clustered map variable using weights_cifti file
  Weight_map_clustered_low_sig <- PFNs_hardparcel
  
  #Mask by low fMRI signal regions (for overlap)
  vertex_weight_clust_lh[all_zero_lh == 1] <- NA
  vertex_weight_clust_rh[all_zero_rh == 1] <- NA
  
  #assign weight values into hard parcel as template
  Weight_map_clustered_low_sig$data$cortex_left <- vertex_weight_clust_lh
  Weight_map_clustered_low_sig$data$cortex_right <- vertex_weight_clust_rh
  
  #add back in medial wall
  Weight_map_clustered_low_sig_med <- move_to_mwall(Weight_map_clustered_low_sig)
  
  #define output file for averaged map
  clust_outfile <- paste0(clust_dirout,'Rel_1_logTCA_vert_SMOOTH_logSA_fdr_thresholded_ISO_ABS_50mm_CLUST_low_sig')
  
  #save out cifti file
  write_cifti(Weight_map_clustered_low_sig_med,clust_outfile)
  
  
  
unthres_dirout <- "C:/Users/kevin/OneDrive/Documents/NGG_PhD/Alexander-Bloch/22q_Project/Analyses/Results/TCA_vert_SA_gam_results/Maps/Unthresholded/"
dir.create(unthres_dirout)

#BETA MAP FOR TCA GAM MODELS OF VERTEX SA, UNTHRESHOLDED

  #read in weights and p-vals of GAMs
  TCA_vert_SA <- read.csv(sprintf("C:/Users/kevin/OneDrive/Documents/NGG_PhD/Alexander-Bloch/22q_Project/Analyses/Results/TCA_vert_SA_gam_results/TCA_gam_vert_SA_smoothed_beta_fdr.csv"))
  
  #assign weights to left hemi
  vertex_weights_lh <- matrix(0,29696,1)
  for (i in c(1:29696)) {
    vertex_weights_lh[i,1] <- TCA_vert_SA[i,2] - 1 # RELATIVE TO 1 FOR ALLOMETRIC INTERPRETATION
  }
  
  #assign weights to right hemi
  vertex_weights_rh <- matrix(0,29716,1)
  for (i in c(1:29716)) {
    vertex_weights_rh[i,1] <- TCA_vert_SA[i+29696,2] - 1  # RELATIVE TO 1 FOR ALLOMETRIC INTERPRETATION
  }
  
  #define map variable using hard parcel cifti file
  Weight_map <- PFNs_hardparcel
  
  #assign weight values into hard parcel as template
  Weight_map$data$cortex_left <- vertex_weights_lh
  Weight_map$data$cortex_right <- vertex_weights_rh
  
  #add back in medial wall
  Weight_map_med <- move_from_mwall(Weight_map)
  
  #define output file for averaged map
  outfile_unthres <- paste0(unthres_dirout,'Rel_1_logTCA_vert_SMOOTH_logSA_gam_weights_unthresholded')
  
  #save out cifti file
  write_cifti(Weight_map_med,outfile_unthres)
  

#BETA MAP FOR TCA GAM MODELS OF VERTEX SA, ABS + UNTHRESHOLDED

#read in weights and p-vals of GAMs
TCA_vert_SA <- read.csv(sprintf("C:/Users/kevin/OneDrive/Documents/NGG_PhD/Alexander-Bloch/22q_Project/Analyses/Results/TCA_vert_SA_gam_results/TCA_gam_vert_SA_smoothed_beta_fdr.csv"))

#assign weights to left hemi
vertex_weights_lh <- matrix(0,29696,1)
for (i in c(1:29696)) {
  vertex_weights_lh[i,1] <- abs(TCA_vert_SA[i,2] - 1) # ABS + RELATIVE TO 1 FOR ALLOMETRIC INTERPRETATION
}

#assign weights to right hemi
vertex_weights_rh <- matrix(0,29716,1)
for (i in c(1:29716)) {
  vertex_weights_rh[i,1] <- abs(TCA_vert_SA[i+29696,2] - 1)  # ABS + RELATIVE TO 1 FOR ALLOMETRIC INTERPRETATION
}

#define map variable using hard parcel cifti file
Weight_map <- PFNs_hardparcel

#assign weight values into hard parcel as template
Weight_map$data$cortex_left <- vertex_weights_lh
Weight_map$data$cortex_right <- vertex_weights_rh

#add back in medial wall
Weight_map_med <- move_from_mwall(Weight_map)

#define output file for averaged map
outfile_unthres <- paste0(unthres_dirout,'ABS_Rel_1_logTCA_vert_SMOOTH_logSA_gam_weights_unthresholded')

#save out cifti file
write_cifti(Weight_map_med,outfile_unthres)