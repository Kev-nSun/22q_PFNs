library(readr)
library(dplyr)
library(ggplot2)

#==========================================================
# PATHS
#==========================================================

# TCA
dirout <- paste0(
  "C:/Users/kevin/OneDrive/Documents/NGG_PhD/",
  "Alexander-Bloch/22q_Project/Analyses/Results/",
  "22q_PFN_loadings_gam_results_subclass/Normed_TCA/Chord_diag"
)

cov_mod <- "_TCA"

#no TCA
  # cov_mod <- "_no_TCA"
  # dirout <- paste0(
  #   "C:/Users/kevin/OneDrive/Documents/NGG_PhD/",
  #   "Alexander-Bloch/22q_Project/Analyses/Results/",
  #   "22q_PFN_loadings_gam_results_subclass/Normed_no_TCA/Chord_diag"
  # )


show_network_labels <- cov_mod == "_no_TCA"

filename <- paste0(
  "stat_22q_tradeoff_selected_networks_within90pct_all17",
  cov_mod,
  ".csv"
)

tradeoff_file <- file.path(
  dirout,
  filename
)

dat <- read_csv(
  tradeoff_file,
  show_col_types = FALSE
)

#==========================================================
# NETWORK DEFINITIONS
# Order corresponds to PFN1 ... PFN17
#==========================================================

PFN_names <- c(
  "DM-B",       # PFN1
  "SM-foot",    # PFN2
  "FP-A",       # PFN3
  "SM-face",    # PFN4
  "DA-post",    # PFN5
  "VS-peri",    # PFN6
  "Sal",        # PFN7
  "Lang",       # PFN8
  "CingOp",     # PFN9
  "VS-cent",    # PFN10
  "SM-rh",      # PFN11
  "DM-A",       # PFN12
  "SM-lh",      # PFN13
  "DA-ant",     # PFN14
  "ParM",       # PFN15
  "Aud",        # PFN16
  "FP-B"        # PFN17
)

PFN_ids <- paste0(
  "PFN",
  1:17
)

pfn_name_lookup <- setNames(
  PFN_names,
  PFN_ids
)

#==========================================================
# FULL NETWORK DISPLAY NAMES
#==========================================================

network_full_name <- c(
  "DM-B"    = "Default Mode B",
  "SM-foot" = "Somatomotor Foot",
  "FP-A"    = "Frontoparietal A",
  "SM-face" = "Somatomotor Face",
  "DA-post" = "Posterior Dorsal Attention",
  "VS-peri" = "Visual Peripheral",
  "Sal"     = "Salience",
  "Lang"    = "Language",
  "CingOp"  = "Cingulo-Opercular",
  "VS-cent" = "Visual Central",
  "SM-rh"   = "Somatomotor Right Hand",
  "DM-A"    = "Default Mode A",
  "SM-lh"   = "Somatomotor Left Hand",
  "DA-ant"  = "Anterior Dorsal Attention",
  "ParM"    = "Parietal Memory",
  "Aud"     = "Auditory",
  "FP-B"    = "Frontoparietal B"
)

#==========================================================
# 17-NETWORK COLOR PALETTE
#==========================================================

PFN_colors <- rgb(
  r = c(
    220, 173, 244, 73, 65, 170, 255, 226, 235,
    102, 33, 170, 7, 0, 216, 78, 204
  ),
  g = c(
    95, 216, 197, 143, 171, 105, 175, 57, 70,
    5, 113, 12, 69, 109, 144, 49, 109
  ),
  b = c(
    135, 230, 115, 191, 93, 190, 205, 93, 150,
    122, 181, 61, 132, 44, 72, 168, 14
  ),
  maxColorValue = 255
)

network_color_lookup <- setNames(
  PFN_colors,
  PFN_names
)

#==========================================================
# NETWORK ORDER
#
# Same order on both sides.
# First listed network appears at the TOP.
#==========================================================

network_order <- c(
  "VS-peri",
  "VS-cent",
  "SM-foot",
  "SM-face",
  "SM-rh",
  "SM-lh",
  "Aud",
  "DA-post",
  "DA-ant",
  "Sal",
  "CingOp",
  "FP-A",
  "FP-B",
  "ParM",
  "Lang",
  "DM-B",
  "DM-A"
)

#==========================================================
# CLEAN INPUT
#==========================================================

dat$Reference_PFN <- as.character(
  dat$Reference_PFN
)

dat$Selected_Tradeoff_PFN <- as.character(
  dat$Selected_Tradeoff_PFN
)

ref_mask_col <- "N_Ref_Directional_Sig_Vertices"
overlap_col  <- "N_Overlap"

if (!ref_mask_col %in% names(dat)) {
  
  stop(
    paste0(
      "Could not find column: ",
      ref_mask_col,
      "\nAvailable columns are:\n",
      paste(
        names(dat),
        collapse = ", "
      )
    )
  )
}

if (!overlap_col %in% names(dat)) {
  
  stop(
    paste0(
      "Could not find column: ",
      overlap_col,
      "\nAvailable columns are:\n",
      paste(
        names(dat),
        collapse = ", "
      )
    )
  )
}

#----------------------------------------------------------
# Remove incomplete rows
#----------------------------------------------------------

dat <- dat[
  !is.na(dat$Reference_PFN) &
    !is.na(dat$Selected_Tradeoff_PFN) &
    !is.na(dat$Selected_Tradeoff_Mean_Beta) &
    !is.na(dat$Mean_Beta_Among_All_Sig_Ref_Vertices) &
    !is.na(dat[[ref_mask_col]]) &
    !is.na(dat[[overlap_col]]),
]

#==========================================================
# BUILD REFERENCE-LEVEL METADATA BEFORE LINK FILTERING
#==========================================================

reference_meta <- unique(
  dat[, c(
    "Reference_PFN",
    "Reference_Direction",
    "Mean_Beta_Among_All_Sig_Ref_Vertices",
    ref_mask_col
  )]
)

if (
  any(
    duplicated(
      reference_meta$Reference_PFN
    )
  )
) {
  
  stop(
    paste0(
      "Some reference PFNs have inconsistent ",
      "reference-level metadata across tradeoff rows."
    )
  )
}

#==========================================================
# EFFECT-SIZE + MASK-SIZE THRESHOLDS
#
# Same as current chord script:
#
#   1. |reference mean beta| >= 0.025
#   2. |selected tradeoff mean beta| >= 0.025
#   3. reference mask >= 25 vertices
#
# The >=90%-of-top criterion has already been applied
# when producing the input CSV.
#==========================================================

min_ref_beta <- 0.025

min_tradeoff_beta <- min_ref_beta

min_ref_mask_vertices <- 25

# Reference-only criteria
reference_meta <- reference_meta[
  abs(
    reference_meta$Mean_Beta_Among_All_Sig_Ref_Vertices
  ) >= min_ref_beta &
    reference_meta[[ref_mask_col]] >=
    min_ref_mask_vertices,
]

# Pairwise display criteria
dat <- dat[
  abs(
    dat$Mean_Beta_Among_All_Sig_Ref_Vertices
  ) >= min_ref_beta &
    abs(
      dat$Selected_Tradeoff_Mean_Beta
    ) >= min_tradeoff_beta &
    dat[[ref_mask_col]] >=
    min_ref_mask_vertices,
]

cat(
  "\nDirectional tradeoff links retained with:\n",
  "  |reference mean beta| >=",
  min_ref_beta,
  "\n  |tradeoff mean beta| >=",
  min_tradeoff_beta,
  "\n  reference mask vertices >=",
  min_ref_mask_vertices,
  "\n\n"
)

#==========================================================
# CONVERT PFN# TO READABLE NETWORK NAMES
#==========================================================

dat$Reference_Network <- ifelse(
  dat$Reference_PFN %in% PFN_ids,
  
  unname(
    pfn_name_lookup[
      dat$Reference_PFN
    ]
  ),
  
  dat$Reference_PFN
)

dat$Tradeoff_Network <- ifelse(
  dat$Selected_Tradeoff_PFN %in% PFN_ids,
  
  unname(
    pfn_name_lookup[
      dat$Selected_Tradeoff_PFN
    ]
  ),
  
  dat$Selected_Tradeoff_PFN
)

reference_meta$Reference_Network <- ifelse(
  reference_meta$Reference_PFN %in% PFN_ids,
  
  unname(
    pfn_name_lookup[
      reference_meta$Reference_PFN
    ]
  ),
  
  reference_meta$Reference_PFN
)

#==========================================================
# CHECK NETWORK NAMES
#==========================================================

bad_names <- unique(
  c(
    dat$Reference_Network[
      !dat$Reference_Network %in%
        network_order
    ],
    
    dat$Tradeoff_Network[
      !dat$Tradeoff_Network %in%
        network_order
    ],
    
    reference_meta$Reference_Network[
      !reference_meta$Reference_Network %in%
        network_order
    ]
  )
)

bad_names <- bad_names[
  !is.na(bad_names)
]

if (length(bad_names) > 0) {
  
  stop(
    paste(
      "Unrecognized network names:",
      paste(
        bad_names,
        collapse = ", "
      )
    )
  )
}

#==========================================================
# DETERMINE CONTROL / 22q11DS SIDE
#
# Current model interpretation:
#
# Positive reference:
#   reference network shows increasing loading in 22q11DS
#   reference = 22q11DS side
#   tradeoff  = Control side
#
# Negative reference:
#   reference network shows decreasing loading in 22q11DS
#   reference = Control side
#   tradeoff  = 22q11DS side
#==========================================================

dat$DS22q_Network <- ifelse(
  dat$Reference_Direction == "positive",
  dat$Reference_Network,
  dat$Tradeoff_Network
)

dat$Control_Network <- ifelse(
  dat$Reference_Direction == "positive",
  dat$Tradeoff_Network,
  dat$Reference_Network
)

#==========================================================
# TRADEOFF STRENGTH
#
# Same as current chord script:
#
#   Tradeoff_Beta_Sum =
#       selected tradeoff mean beta
#       x
#       number of overlapping vertices
#
# Absolute value determines ribbon width.
#==========================================================

dat$Tradeoff_Beta_Sum <- (
  dat$Selected_Tradeoff_Mean_Beta *
    dat[[overlap_col]]
)

dat$Tradeoff_Strength <- abs(
  dat$Tradeoff_Beta_Sum
)

dat$Tradeoff_Strength_Type <-
  "abs_mean_beta_times_overlapping_vertices"

#==========================================================
# CREATE UNDIRECTED NETWORK-PAIR ID
#==========================================================

network_index <- setNames(
  seq_along(network_order),
  network_order
)

ref_index <- unname(
  network_index[
    dat$Reference_Network
  ]
)

target_index <- unname(
  network_index[
    dat$Tradeoff_Network
  ]
)

dat$Pair_A <- ifelse(
  ref_index < target_index,
  dat$Reference_Network,
  dat$Tradeoff_Network
)

dat$Pair_B <- ifelse(
  ref_index < target_index,
  dat$Tradeoff_Network,
  dat$Reference_Network
)

dat$Pair_ID <- paste(
  dat$Pair_A,
  dat$Pair_B,
  sep = "__"
)

#==========================================================
# COLLAPSE RECIPROCAL RELATIONSHIPS
#
# Reciprocal:
#   A selects B AND B selects A
#
# Width:
#   mean aggregate tradeoff burden across directions
#
# Mean rather than sum avoids automatically doubling
# reciprocal ribbon thickness.
#==========================================================

pair_ids <- unique(
  dat$Pair_ID
)

collapsed_list <- vector(
  "list",
  length(pair_ids)
)

for (i in seq_along(pair_ids)) {
  
  this_pair <- dat[
    dat$Pair_ID == pair_ids[i],
  ]
  
  pair_a <- unname(
    this_pair$Pair_A[1]
  )
  
  pair_b <- unname(
    this_pair$Pair_B[1]
  )
  
  #--------------------------------------------------------
  # Reciprocal?
  #--------------------------------------------------------
  
  has_a_to_b <- any(
    this_pair$Reference_Network == pair_a &
      this_pair$Tradeoff_Network == pair_b
  )
  
  has_b_to_a <- any(
    this_pair$Reference_Network == pair_b &
      this_pair$Tradeoff_Network == pair_a
  )
  
  reciprocal <- (
    has_a_to_b &
      has_b_to_a
  )
  
  #--------------------------------------------------------
  # Identify 22q11DS / gaining network
  #--------------------------------------------------------
  
  gaining_networks <- unique(
    this_pair$DS22q_Network
  )
  
  gaining_networks <- gaining_networks[
    !is.na(gaining_networks)
  ]
  
  if (length(gaining_networks) == 1) {
    
    gaining_network <-
      gaining_networks[1]
    
  } else {
    
    strongest_row <- which.max(
      this_pair$Tradeoff_Strength
    )
    
    gaining_network <-
      this_pair$DS22q_Network[
        strongest_row
      ]
    
    warning(
      paste0(
        "Pair ",
        pair_a,
        " - ",
        pair_b,
        " has inconsistent 22q11DS-side assignments. ",
        "Using ",
        gaining_network,
        " from the strongest directional result."
      )
    )
  }
  
  #--------------------------------------------------------
  # Other member = Control-side network
  #--------------------------------------------------------
  
  control_network <- ifelse(
    gaining_network == pair_a,
    pair_b,
    pair_a
  )
  
  #--------------------------------------------------------
  # Combined strength
  #--------------------------------------------------------
  
  combined_strength <- mean(
    this_pair$Tradeoff_Strength,
    na.rm = TRUE
  )
  
  collapsed_list[[i]] <- data.frame(
    
    Control_Network =
      control_network,
    
    DS22q_Network =
      gaining_network,
    
    value =
      combined_strength,
    
    Mean_Directional_Tradeoff_Beta_Sum =
      mean(
        this_pair$Tradeoff_Beta_Sum,
        na.rm = TRUE
      ),
    
    Mean_Directional_Tradeoff_Beta_SumAbs =
      mean(
        abs(
          this_pair$Tradeoff_Beta_Sum
        ),
        na.rm = TRUE
      ),
    
    Max_Directional_Tradeoff_Beta_SumAbs =
      max(
        abs(
          this_pair$Tradeoff_Beta_Sum
        ),
        na.rm = TRUE
      ),
    
    Mean_Directional_Tradeoff_MeanBetaAbs =
      mean(
        abs(
          this_pair$Selected_Tradeoff_Mean_Beta
        ),
        na.rm = TRUE
      ),
    
    Mean_Overlap_Mask_Vertices =
      mean(
        this_pair[[overlap_col]],
        na.rm = TRUE
      ),
    
    Reciprocal =
      reciprocal,
    
    N_Directional_Links =
      nrow(this_pair),
    
    Tradeoff_Strength_Type =
      "abs_mean_beta_times_overlapping_vertices",
    
    stringsAsFactors = FALSE
  )
}

links <- do.call(
  rbind,
  collapsed_list
)

# Weaker first; reciprocal last
links <- links[
  order(
    links$Reciprocal,
    links$value
  ),
]

#==========================================================
# SAVE COLLAPSED TABLE
#==========================================================

filename <- paste0(
  "22q_tradeoff_sankey_collapsed_links_territory",
  cov_mod,
  ".csv"
)

write_csv(
  links,
  file.path(
    dirout,
    filename
  )
)

#==========================================================
# MANUAL SANKEY GEOMETRY
#==========================================================

n_networks <- length(
  network_order
)

segment_height <- 1

# First network in network_order appears at top
network_center_y <- setNames(
  rev(
    seq_len(
      n_networks
    )
  ) - 0.5,
  network_order
)

#==========================================================
# HORIZONTAL POSITIONS
#
# Compressed horizontal distance to give ribbons
# greater visual weight.
#==========================================================

x_control <- 1

x_22q <- 1.65

# Short network segments
node_width <- 0.02

#==========================================================
# TOTAL FLOW BURDEN AT EACH NETWORK
#==========================================================

control_totals <- setNames(
  rep(
    0,
    n_networks
  ),
  network_order
)

ds22q_totals <- setNames(
  rep(
    0,
    n_networks
  ),
  network_order
)

for (i in seq_len(nrow(links))) {
  
  control_net <- as.character(
    links$Control_Network[i]
  )
  
  ds22q_net <- as.character(
    links$DS22q_Network[i]
  )
  
  control_totals[control_net] <-
    control_totals[control_net] +
    links$value[i]
  
  ds22q_totals[ds22q_net] <-
    ds22q_totals[ds22q_net] +
    links$value[i]
}

#==========================================================
# FIXED FLOW SCALING
#
# Match original 22q chord diagram:
# common_sector_width = 40
#
# Therefore a ribbon with value = 4 occupies
# 4 / 40 = 10% of a network segment.
#==========================================================

common_segment_scale <- 40

links$plot_width <- (
  links$value /
    common_segment_scale
) * segment_height

#==========================================================
# ORDER FLOWS WITHIN NETWORK SEGMENTS
#==========================================================

network_rank <- setNames(
  seq_along(
    network_order
  ),
  network_order
)

links$control_rank <- unname(
  network_rank[
    as.character(
      links$Control_Network
    )
  ]
)

links$ds22q_rank <- unname(
  network_rank[
    as.character(
      links$DS22q_Network
    )
  ]
)

#==========================================================
# ALLOCATE NON-OVERLAPPING ENDPOINT POSITIONS
#==========================================================

links$control_ymin <- NA_real_
links$control_ymax <- NA_real_

links$ds22q_ymin <- NA_real_
links$ds22q_ymax <- NA_real_

#----------------------------------------------------------
# CONTROL SIDE
#----------------------------------------------------------

for (network in network_order) {
  
  idx <- which(
    as.character(
      links$Control_Network
    ) == network
  )
  
  if (length(idx) == 0) {
    next
  }
  
  # Sort according to destination position
  idx <- idx[
    order(
      links$ds22q_rank[idx],
      decreasing = TRUE
    )
  ]
  
  total_width <- sum(
    links$plot_width[idx]
  )
  
  center_y <-
    network_center_y[
      network
    ]
  
  current_y <-
    center_y -
    total_width / 2
  
  for (j in idx) {
    
    links$control_ymin[j] <-
      current_y
    
    links$control_ymax[j] <-
      current_y +
      links$plot_width[j]
    
    current_y <-
      current_y +
      links$plot_width[j]
  }
}

#----------------------------------------------------------
# 22q11DS SIDE
#----------------------------------------------------------

for (network in network_order) {
  
  idx <- which(
    as.character(
      links$DS22q_Network
    ) == network
  )
  
  if (length(idx) == 0) {
    next
  }
  
  # Sort according to source position
  idx <- idx[
    order(
      links$control_rank[idx],
      decreasing = TRUE
    )
  ]
  
  total_width <- sum(
    links$plot_width[idx]
  )
  
  center_y <-
    network_center_y[
      network
    ]
  
  current_y <-
    center_y -
    total_width / 2
  
  for (j in idx) {
    
    links$ds22q_ymin[j] <-
      current_y
    
    links$ds22q_ymax[j] <-
      current_y +
      links$plot_width[j]
    
    current_y <-
      current_y +
      links$plot_width[j]
  }
}

#==========================================================
# SMOOTH RIBBON FUNCTION
#
# Returns:
#   polygon
#   top edge
#   bottom edge
#
# Allows reciprocal outlines only along top/bottom,
# without black end caps.
#==========================================================

make_ribbon <- function(
    x0,
    x1,
    y0_min,
    y0_max,
    y1_min,
    y1_max,
    n = 100
) {
  
  t <- seq(
    0,
    1,
    length.out = n
  )
  
  smooth <-
    3 * t^2 -
    2 * t^3
  
  x <-
    x0 +
    (x1 - x0) * t
  
  y_top <-
    y0_max +
    (y1_max - y0_max) *
    smooth
  
  y_bottom <-
    y0_min +
    (y1_min - y0_min) *
    smooth
  
  polygon <- data.frame(
    x = c(
      x,
      rev(x)
    ),
    y = c(
      y_top,
      rev(y_bottom)
    )
  )
  
  top_edge <- data.frame(
    x = x,
    y = y_top
  )
  
  bottom_edge <- data.frame(
    x = x,
    y = y_bottom
  )
  
  list(
    polygon = polygon,
    top = top_edge,
    bottom = bottom_edge
  )
}

#==========================================================
# BUILD RIBBON POLYGONS + RECIPROCAL EDGE PATHS
#==========================================================

ribbon_list <- vector(
  "list",
  nrow(links)
)

edge_list <- list()

edge_counter <- 1

for (i in seq_len(nrow(links))) {
  
  ribbon_i <- make_ribbon(
    
    x0 =
      x_control +
      node_width / 2,
    
    x1 =
      x_22q -
      node_width / 2,
    
    y0_min =
      links$control_ymin[i],
    
    y0_max =
      links$control_ymax[i],
    
    y1_min =
      links$ds22q_ymin[i],
    
    y1_max =
      links$ds22q_ymax[i]
  )
  
  #--------------------------------------------------------
  # Ribbon polygon
  #--------------------------------------------------------
  
  poly <- ribbon_i$polygon
  
  poly$Ribbon_ID <- i
  
  poly$DS22q_Network <-
    as.character(
      links$DS22q_Network[i]
    )
  
  poly$Reciprocal <-
    links$Reciprocal[i]
  
  ribbon_list[[i]] <- poly
  
  #--------------------------------------------------------
  # Reciprocal top/bottom edges only
  #--------------------------------------------------------
  
  if (links$Reciprocal[i]) {
    
    top <- ribbon_i$top
    
    top$Ribbon_ID <- i
    top$Edge <- "top"
    
    edge_list[[edge_counter]] <-
      top
    
    edge_counter <-
      edge_counter + 1
    
    
    bottom <- ribbon_i$bottom
    
    bottom$Ribbon_ID <- i
    bottom$Edge <- "bottom"
    
    edge_list[[edge_counter]] <-
      bottom
    
    edge_counter <-
      edge_counter + 1
  }
}

ribbon_df <- bind_rows(
  ribbon_list
)

if (length(edge_list) > 0) {
  
  reciprocal_edge_df <- bind_rows(
    edge_list
  )
  
} else {
  
  reciprocal_edge_df <- data.frame(
    x = numeric(0),
    y = numeric(0),
    Ribbon_ID = integer(0),
    Edge = character(0)
  )
}

#==========================================================
# NETWORK SEGMENT DATA
#
# All 17 networks shown on both sides,
# even if no retained tradeoff occurs.
#
# A true gap is built into each colored segment.
# This avoids rendering artifacts caused by adjacent
# rectangles or explicit separator lines.
#==========================================================

segment_gap <- 0.1

base_ymin <- (
  rev(
    seq_len(
      n_networks
    )
  ) - 1
)

base_ymax <- rev(
  seq_len(
    n_networks
  )
)

control_nodes <- data.frame(
  Network = network_order,
  
  x = x_control,
  
  ymin =
    base_ymin +
    segment_gap / 2,
  
  ymax =
    base_ymax -
    segment_gap / 2,
  
  stringsAsFactors = FALSE
)

ds22q_nodes <- data.frame(
  Network = network_order,
  
  x = x_22q,
  
  ymin =
    base_ymin +
    segment_gap / 2,
  
  ymax =
    base_ymax -
    segment_gap / 2,
  
  stringsAsFactors = FALSE
)

#----------------------------------------------------------
# Node centers
#
# Gap is symmetric, so labels remain centered at the
# original network-segment centers.
#----------------------------------------------------------

control_nodes$y <- (
  control_nodes$ymin +
    control_nodes$ymax
) / 2

ds22q_nodes$y <- (
  ds22q_nodes$ymin +
    ds22q_nodes$ymax
) / 2

#----------------------------------------------------------
# Full network labels shown on Control side
#----------------------------------------------------------

control_nodes$Display_Name <- unname(
  network_full_name[
    control_nodes$Network
  ]
)

#==========================================================
# DRAW SANKEY
#==========================================================

p <- ggplot() +
  
#--------------------------------------------------------
# ALL RIBBON FILLS
#
# Color = network relatively increased in 22q11DS.
# No polygon border.
#--------------------------------------------------------

geom_polygon(
  data = ribbon_df,
  
  aes(
    x = x,
    y = y,
    group = Ribbon_ID,
    fill = DS22q_Network
  ),
  
  alpha = 0.90,
  
  color = NA
) +
  

  
#--------------------------------------------------------
# CONTROL NETWORK SEGMENTS
#--------------------------------------------------------

geom_rect(
  data = control_nodes,
  
  aes(
    xmin =
      x -
      node_width / 2,
    
    xmax =
      x +
      node_width / 2,
    
    ymin =
      ymin,
    
    ymax =
      ymax,
    
    fill =
      Network
  ),
  
  color = NA
) +
  
#--------------------------------------------------------
# 22q11DS NETWORK SEGMENTS
#--------------------------------------------------------

geom_rect(
  data = ds22q_nodes,
  
  aes(
    xmin =
      x -
      node_width / 2,
    
    xmax =
      x +
      node_width / 2,
    
    ymin =
      ymin,
    
    ymax =
      ymax,
    
    fill =
      Network
  ),
  
  color = NA
) +

#--------------------------------------------------------
# COLUMN HEADINGS
#
# Same font size as network labels.
#--------------------------------------------------------

annotate(
  "text",
  
  x = x_control,
  
  y =
    n_networks +
    0.8,
  
  label =
    "Control",
  
  size = 4.5,
  
  fontface = "plain",
  
  family = "Arial"
) +
  
  annotate(
    "text",
    
    x = x_22q,
    
    y =
      n_networks +
      0.8,
    
    label =
      "22q11DS",
    
    size = 4.5,
    
    fontface = "plain",
    
    family = "Arial"
  ) +
  
#--------------------------------------------------------
# NETWORK + RIBBON COLORS
#--------------------------------------------------------

scale_fill_manual(
  values =
    network_color_lookup,
  
  drop = FALSE
) +
  
  #--------------------------------------------------------
# PLOT LIMITS
#--------------------------------------------------------

coord_cartesian(
  
  xlim = c(
    0.25,
    1.90
  ),
  
  ylim = c(
    0,
    n_networks + 1.2
  ),
  
  clip = "off"
) +
  
  theme_void(
    base_family = "Arial"
  ) +
  
  theme(
    
    legend.position =
      "none",
    
    plot.margin = margin(
      t = 25,
      r = 40,
      b = 25,
      l = 190
    )
  )

#--------------------------------------------------------
# FULL NETWORK LABELS 
#
# LEFT / CONTROL SIDE ONLY
#--------------------------------------------------------
if (show_network_labels) {
  p <- p +
    geom_text(
      data = control_nodes,
      
      aes(
        x =
          x -
          node_width / 2 -
          0.035,
        
        y = y,
        
        label =
          Display_Name
      ),
      
      hjust = 1,
      
      size = 4.5,
      
      family = "Arial",
      
      fontface = "plain",
      
      color = "black"
    )
}

#==========================================================
# DISPLAY
#==========================================================

print(p)

#==========================================================
# SAVE PDF
#==========================================================

filename <- paste0(
  "22q_tradeoff_sankey_control_22q11DS",
  cov_mod,
  ".pdf"
)

ggsave(
  filename = file.path(
    dirout,
    filename
  ),
  
  plot = p,
  
  width = 12,
  
  height = 10,
  
  device = cairo_pdf
)

#==========================================================
# SAVE SVG
#==========================================================

filename <- paste0(
  "22q_tradeoff_sankey_control_22q11DS",
  cov_mod,
  ".svg"
)

ggsave(
  filename = file.path(
    dirout,
    filename
  ),
  
  plot = p,
  
  width = 12,
  
  height = 10,
  
  device = "svg"
)