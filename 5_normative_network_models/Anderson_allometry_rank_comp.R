library(ggplot2)

# ---------------------------
# Input data: Yeo matches with Kong homology
# ---------------------------
dat_yeo <- data.frame(
  PNC = c("PFN 01", "PFN 03", "PFN 06", "PFN 07", "PFN 08",
          "PFN 09", "PFN 12", "PFN 14", "PFN 15", "PFN 16",
          "PFN 17"),
  atlas_label = c("DM-B", "FP-A", "VS-peri", "Salience", "Language",
                  "CingOp", "DM-A", "DA-ant", "ParMem", "Auditory",
                  "FP-B"),
  dice = c(0.6335, 0.6528, 0.92, 0.4214, 0.6947,
           0.6724, 0.497, 0.4145, 0.4801, 0.722,
           0.5416),
  p_val = c(0.034, 0.017, 0.017, 0.034, 0.034,
            0.017, 0.017, 0.017, 0.034, 0.017,
            0.017),
  pnc_rank = c(4, 5, 8, 6, 11, 
               10, 9, 1, 2, 7,
               3),
  hcp_rank = c(6, 3, 4, 9, 8, 
               7, 11, 2, 1, 10,
               5),
  stringsAsFactors = FALSE
)

# ---------------------------
# Input data: Yeo matches with Kong homology
# ---------------------------
dat_yeo_5 <- data.frame(
  PNC = c("PFN 01", "PFN 03", "PFN 05", "PFN 06", "PFN 07", "PFN 08",
          "PFN 09", "PFN 12", "PFN 14", "PFN 15", "PFN 16",
          "PFN 17"),
  atlas_label = c("DM-B", "FP-A",  "DA-post", "VS-peri", "Salience", "Language",
                  "CingOp", "DM-A", "DA-ant", "ParMem", "Auditory",
                  "FP-B"),
  dice = c(0.6335, 0.6528, 0.70, 0.92, 0.4214, 0.6947,
           0.6724, 0.497, 0.4145, 0.4801, 0.722,
           0.5416),
  p_val = c(0.034, 0.017, 0.017, 0.017, 0.034, 0.034,
            0.017, 0.017, 0.017, 0.034, 0.017,
            0.017),
  pnc_rank = c(4, 5, 6, 9, 7, 12, 
               11, 10, 1, 2, 8,
               3),
  hcp_rank = c(6, 3, 12, 4, 9, 8, 
               7, 11, 2, 1, 10,
               5),
  stringsAsFactors = FALSE
)


# ============================================================
# Cross-dataset replication of network allometry rankings
# One-sided Spearman tests
#
# H1: PNC and HCP allometry rankings are positively correlated
#     (directional replication of prior findings)
# ============================================================


# ---------------------------
# Helpers
# ---------------------------

get_system <- function(x) {
  if (grepl("^DM", x) || grepl("^Language", x)) {
    "DM"
  } else if (grepl("^FP", x) || grepl("^ParMem", x)) {
    "FP"
  } else if (grepl("^Salience", x) || grepl("^CingOp", x)) {
    "VA"
  } else if (grepl("^DA", x)) {
    "DA"
  } else if (grepl("^Auditory", x)) {
    "AU"
  } else if (grepl("^VS", x)) {
    "VS"
  } else {
    NA_character_
  }
}


system_order <- c(
  "DM",
  "FP",
  "VA",
  "DA",
  "AU",
  "SM",
  "VS"
)


# ---------------------------
# Network-level Spearman test
# ---------------------------

run_network_spearman <- function(df) {
  
  test <- cor.test(
    df$pnc_rank,
    df$hcp_rank,
    method = "spearman",
    alternative = "greater",
    exact = FALSE
  )
  
  data.frame(
    atlas = unique(df$atlas_name),
    level = "network",
    n = nrow(df),
    rho = unname(test$estimate),
    p_one_sided = test$p.value,
    stringsAsFactors = FALSE
  )
}


# ---------------------------
# System-level Spearman test
# ---------------------------

run_system_spearman <- function(df, system_order) {
  
  df$system <- vapply(
    df$atlas_label,
    get_system,
    character(1)
  )
  
  # Mean rank within each large-scale system
  pnc_system <- tapply(
    df$pnc_rank,
    df$system,
    mean
  )[system_order]
  
  hcp_system <- tapply(
    df$hcp_rank,
    df$system,
    mean
  )[system_order]
  
  # Keep systems represented in both datasets
  keep <- !(is.na(pnc_system) | is.na(hcp_system))
  
  pnc_system <- pnc_system[keep]
  hcp_system <- hcp_system[keep]
  
  test <- cor.test(
    pnc_system,
    hcp_system,
    method = "spearman",
    alternative = "greater",
    exact = FALSE
  )
  
  data.frame(
    atlas = unique(df$atlas_name),
    level = "system",
    n = length(pnc_system),
    rho = unname(test$estimate),
    p_one_sided = test$p.value,
    stringsAsFactors = FALSE
  )
}


# ---------------------------
# Label atlas source
# ---------------------------

dat_yeo$atlas_name <- "Cui_vs_Yeo"
dat_yeo_5$atlas_name <- "Cui_vs_Yeo"


# ---------------------------
# Run analyses
# ---------------------------

results <- rbind(
  
  # Yeo:
  # 11 matched networks
  run_network_spearman(dat_yeo),
  
  # Yeo system analysis:
  run_system_spearman(dat_yeo, system_order)
)


# Format output
results$rho <- round(results$rho, 2)
results$p_one_sided <- signif(results$p_one_sided, 2)

print(results)

write.csv(results,"../../Results/Scatterplots/Anderson_Spearman_11.csv")


# ---------------------------
# Plot output directory
# ---------------------------

dout <- "../../Results/Scatterplots"

dir.create(
  dout,
  recursive = TRUE,
  showWarnings = FALSE
)


# ---------------------------
# PNC network metadata
# ---------------------------

Group_atlas_size <- read.csv(
  "../../../PNC_data/PNC_group_atlas/PNC_Group_atlas_PFN_sizes_and_avg_loading.csv"
)

PNC_PFN_scaling_effects <- read.csv(
  "../../Results/PNC_PFN_Age/PNC_PFNs_log_log_summary_results_bonf_REML_netnames.csv"
  )

# Build metadata for all 17 PNC PFNs.
# Assumes both vectors are ordered PFN 01 -> PFN 17.

pfn_metadata <- data.frame(
  PNC = sprintf("PFN %02d", 1:17),
  network_size = Group_atlas_size$PFN_size / 1000,
  sig_scaling = PNC_PFN_scaling_effects$pvals_bonf < 0.05,
  stringsAsFactors = FALSE
)


# ---------------------------
# Network colors
# ---------------------------

net_colors <- c(
  "DM" = "#E76178",
  "FP" = "#F5BA2E",
  "VA" = "#E443FF",
  "DA" = "#00A131",
  "AU" = "#4E31A8",
  "VS" = "#AF33AD"
)

network_levels <- c(
  "DM",
  "FP",
  "VA",
  "DA",
  "AU",
  "VS"
)


# ---------------------------
# Plotting function
# ---------------------------

plot_rank_replication <- function(
    df,
    network,
    title,
    filename
) {
  
  plot_df <- data.frame(
    PNC = df$PNC,
    PNC_rank = df$pnc_rank,
    HCP_rank = df$hcp_rank,
    network = factor(
      network,
      levels = network_levels
    ),
    stringsAsFactors = FALSE
  )
  
  # Add PNC network size and scaling significance
  plot_df <- merge(
    plot_df,
    pfn_metadata,
    by = "PNC",
    all.x = TRUE,
    sort = FALSE
  )
  
  # Restore the original plotting order after merge
  plot_df <- plot_df[
    match(df$PNC, plot_df$PNC),
  ]
  
  # Black outline for significant PNC scaling,
  # transparent outline otherwise
  plot_df$outline <- ifelse(
    plot_df$sig_scaling,
    "Black",
    "Transparent"
  )
  
  # ---------------------------
  # Axis range
  # ---------------------------
  
  max_rank <- max(
    plot_df$PNC_rank,
    plot_df$HCP_rank,
    na.rm = TRUE
  )
  
  # ---------------------------
  # Plot
  # ---------------------------
  
  fig <- ggplot(
    plot_df,
    aes(
      x = PNC_rank,
      y = HCP_rank
    )
  ) +
  geom_abline(
    intercept = 0,
    slope = 1,
    color = "#474747",
    linewidth = 1
  ) +
  geom_point(
    aes(
      fill = network,
      color = outline,
      size = network_size
    ),
    shape = 21,
    stroke = 1.5,
    show.legend = FALSE
  ) +
  scale_fill_manual(
    values = net_colors
  ) +
  scale_color_manual(
    values = c(
      "Black" = "black",
      "Transparent" = "transparent"
    ),
    guide = "none"
  ) +
  scale_size_continuous(
    range = c(3, 8),
    guide = "none"
  ) +
  scale_x_reverse(
    limits = c(max_rank + 0.5, 0.5),
    breaks = seq_len(max_rank)
  ) +
  scale_y_reverse(
    limits = c(max_rank + 0.5, 0.5),
    breaks = seq_len(max_rank)
  ) +
  labs(
    x = "PNC Allometry Rank",
    y = "HCP Allometry Rank"
  ) +
  coord_equal() +
  theme_classic() +
  theme(
    plot.title = NULL,
    axis.text.x = element_text(
      size = 25,
      color = "black"
    ),
    axis.text.y = element_text(
      size = 25,
      color = "black"
    ),
    axis.title = element_text(
      size = 25
    ),
    legend.position = "none"
  )

  print(fig)
  
  
  # ---------------------------
  # Save PNG
  # ---------------------------
  
  ggsave(
    filename = file.path(
      dout,
      paste0(filename, ".png")
    ),
    plot = fig,
    width = 21,
    height = 16,
    dpi = 600,
    units = "cm"
  )
  
  
  # ---------------------------
  # Save PDF
  # ---------------------------
  
  ggsave(
    filename = file.path(
      dout,
      paste0(filename, ".pdf")
    ),
    plot = fig,
    device = cairo_pdf,
    width = 21,
    height = 16,
    units = "cm"
  )
}


# ---------------------------
# Yeo matched networks
# ---------------------------

plot_rank_replication(
  df = dat_yeo,
  
  network = c(
    "DM",
    "FP",
    "VS",
    "VA",
    "DM",
    "VA",
    "DM",
    "DA",
    "FP",
    "AU",
    "FP"
  ),
  
  title = NULL,
  
  filename = "Anderson_v_Sun_Yeo_11_size_3_8_outline"
)

