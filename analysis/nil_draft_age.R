# NIL's Effect on the Age of NBA Draft Picks
# Alex Burgos | HC 301: Data Storytelling | University of Oregon
#
# Question: Did the NCAA's 2021 Name, Image and Likeness (NIL) rules change the
# average age of NBA draft picks?
#
# Run from the repository root:  Rscript analysis/nil_draft_age.R
# Expects data/Draftdata1.csv (first round) and data/Draftdata2.csv (second round),
# each with at least the columns Year and Age. See data/README.md.

# ── Packages ─────────────────────────────────────────────────────────────────
library(ggplot2)   # visualization
library(dplyr)     # grouping and summarising

# ── Data ─────────────────────────────────────────────────────────────────────
first_round  <- read.csv("data/Draftdata1.csv", header = TRUE)  # picks 1-30, 2015-2025
second_round <- read.csv("data/Draftdata2.csv", header = TRUE)  # picks 31-60, 2015-2025

dir.create("figures", showWarnings = FALSE)

# ── Helpers ──────────────────────────────────────────────────────────────────

# Mean draft age for each year
yearly_mean_age <- function(draft) {
  draft %>%
    group_by(Year) %>%
    summarise(mean_age = mean(Age, na.rm = TRUE), .groups = "drop")
}

# Yearly averages with separate pre-NIL (2015-2020) and post-NIL (2021-2025) trend lines
plot_draft_age <- function(yearly, title, label_y) {
  ggplot(yearly, aes(x = Year, y = mean_age)) +
    geom_line(aes(color = "Average Age"), linewidth = 0.8) +
    geom_point(aes(color = "Average Age"), size = 3) +
    geom_smooth(data = subset(yearly, Year <= 2020), method = "lm", se = FALSE,
                aes(color = "Pre-NIL trend")) +
    geom_smooth(data = subset(yearly, Year >= 2021), method = "lm", se = FALSE,
                aes(color = "Post-NIL trend")) +
    scale_color_manual(values = c("Average Age"    = "darkblue",
                                  "Pre-NIL trend"  = "blue",
                                  "Post-NIL trend" = "darkorange"),
                       name = "") +
    geom_vline(xintercept = 2020.5, linetype = "dashed", color = "red", linewidth = 1.5) +
    annotate("text", x = 2020.7, y = label_y, label = "NIL introduced (2021)",
             color = "red", hjust = 0, size = 3) +
    scale_x_continuous(breaks = yearly$Year, limits = c(2015, 2025)) +
    labs(title = title, x = "Draft year", y = "Average age (years)") +
    theme_minimal() +
    theme(legend.position  = "bottom",
          panel.background = element_rect(fill = "white", color = NA),
          plot.background  = element_rect(fill = "white", color = NA))
}

# Three regressions per round:
#   1. pre-NIL trend   (yearly mean age ~ year, 2015-2020)
#   2. post-NIL trend  (yearly mean age ~ year, 2021-2025)
#   3. era comparison  (player age ~ pre/post NIL)
run_models <- function(draft, yearly) {
  draft$NIL <- factor(ifelse(draft$Year >= 2021, "Post-NIL", "Pre-NIL"),
                      levels = c("Pre-NIL", "Post-NIL"))
  list(
    pre_trend  = lm(mean_age ~ Year, data = subset(yearly, Year <= 2020)),
    post_trend = lm(mean_age ~ Year, data = subset(yearly, Year >= 2021)),
    era        = lm(Age ~ NIL, data = draft)
  )
}

# ── First round ──────────────────────────────────────────────────────────────
yearly1 <- yearly_mean_age(first_round)
fig1 <- plot_draft_age(yearly1, "Average age of first round NBA draft picks by year", 20.65)
ggsave("figures/first_round_draft_age.png", fig1, width = 7, height = 7, dpi = 150)

models1 <- run_models(first_round, yearly1)
lapply(models1, summary)
# Results: pre-NIL trend p = 0.559, post-NIL trend p = 0.872, era p = 0.805 (none significant)

# ── Second round ─────────────────────────────────────────────────────────────
yearly2 <- yearly_mean_age(second_round)
fig2 <- plot_draft_age(yearly2, "Average age of second round NBA draft picks by year", 21.8)
ggsave("figures/second_round_draft_age.png", fig2, width = 7, height = 7, dpi = 150)

models2 <- run_models(second_round, yearly2)
lapply(models2, summary)
# Results: pre-NIL trend p = 0.103, post-NIL trend p = 0.033, era p = 0.050
# Post-NIL second round picks were about 0.37 years older (R² = 0.015)

# ── Model checks ─────────────────────────────────────────────────────────────
# Residuals vs. fitted, Q-Q, scale-location and leverage plots for each model
for (m in c(models1, models2)) {
  par(mfrow = c(2, 2))
  plot(m)
}
