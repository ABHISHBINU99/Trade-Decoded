# Trade Decoded, Edition 1: chart generator (R / ggplot2)
# Run:  Rscript trade_decoded_charts.R     (or source() it in RStudio)
# Output: six PNG files in ./charts_r/
# Data: Ministry of Commerce & Industry (FY 2025-26, provisional) and DGCI&S.

# install.packages(c("ggplot2", "dplyr", "tidyr", "scales"))   # run once if needed
library(ggplot2)
library(dplyr)
library(tidyr)

dir.create("charts_r", showWarnings = FALSE)

navy <- "#1F3A5F"; teal <- "#0E7C86"; gold <- "#E3A008"; rose <- "#C2415D"; sky <- "#7FB7D9"
theme_set(theme_minimal(base_size = 12) +
            theme(plot.title = element_text(face = "bold"),
                  panel.grid.minor = element_blank(),
                  plot.caption = element_text(color = "#5A6B80", size = 8)))

save <- function(p, name, w = 8, h = 4.5) {
  ggsave(file.path("charts_r", paste0(name, ".png")), p, width = w, height = h, dpi = 200, bg = "white")
}

# ---- Data (US$ billion) ----
fy <- tibble(
  type = factor(c("Goods exports", "Goods imports", "Services exports", "Services imports"),
                levels = c("Goods exports", "Goods imports", "Services exports", "Services imports")),
  FY25 = c(437.70, 721.20, 387.55, 198.72),
  FY26 = c(441.78, 774.98, 418.31, 204.42)
)
fy_long <- fy %>% pivot_longer(c(FY25, FY26), names_to = "year", values_to = "value")

# Chart 1: grouped bars
p1 <- ggplot(fy_long, aes(type, value, fill = year)) +
  geom_col(position = position_dodge(0.8), width = 0.75) +
  geom_text(aes(label = round(value)), position = position_dodge(0.8), vjust = -0.4, size = 3.2) +
  scale_fill_manual(values = c(FY25 = sky, FY26 = teal)) +
  labs(title = "Trade by type, FY25 vs FY26", x = NULL, y = "US$ billion", fill = NULL,
       caption = "Source: Ministry of Commerce & Industry (provisional)")
save(p1, "chart1_trade_by_type")

# Pie helper
pie_chart <- function(df, title, caption, colors) {
  df <- df %>% mutate(pct = value / sum(value), label = paste0(round(pct * 100, 1), "%"))
  ggplot(df, aes("", value, fill = name)) +
    geom_col(width = 1, color = "white", linewidth = 1) +
    coord_polar("y", start = 0) +
    geom_text(aes(label = label), position = position_stack(vjust = 0.5), color = "white",
              fontface = "bold", size = 4) +
    scale_fill_manual(values = colors) +
    labs(title = title, fill = NULL, caption = caption) +
    theme_void(base_size = 12) +
    theme(plot.title = element_text(face = "bold"),
          plot.caption = element_text(color = "#5A6B80", size = 8))
}

# Chart 2: export mix
mix <- tibble(name = c("Goods", "Services"), value = c(441.78, 418.31))
save(pie_chart(mix, "Share of total exports, FY26 ($860bn)",
               "Source: Ministry of Commerce & Industry; shares computed", c(Goods = navy, Services = gold)),
     "chart2_export_mix", 6, 5)

# Chart 3: balances
bal <- tibble(
  item = factor(c("Goods balance", "Services balance", "Net balance"),
                levels = c("Goods balance", "Services balance", "Net balance")),
  FY25 = c(437.70 - 721.20, 387.55 - 198.72, (437.70 - 721.20) + (387.55 - 198.72)),
  FY26 = c(441.78 - 774.98, 418.31 - 204.42, (441.78 - 774.98) + (418.31 - 204.42))
) %>% pivot_longer(c(FY25, FY26), names_to = "year", values_to = "value")

p3 <- ggplot(bal, aes(item, value, fill = year)) +
  geom_col(position = position_dodge(0.8), width = 0.75) +
  geom_text(aes(label = round(value), vjust = ifelse(value < 0, 1.4, -0.4)),
            position = position_dodge(0.8), size = 3.2) +
  geom_hline(yintercept = 0) +
  scale_fill_manual(values = c(FY25 = sky, FY26 = rose)) +
  labs(title = "Goods deficit vs services surplus", x = NULL, y = "US$ billion", fill = NULL,
       caption = "Source: Ministry of Commerce & Industry; balances computed")
save(p3, "chart3_balances")

# Chart 4: import basket
crude <- 174; gold_imp <- 71.97; goods_imp <- 774.98
imp <- tibble(name = c("Crude oil", "Gold", "Everything else"),
              value = c(crude, gold_imp, goods_imp - crude - gold_imp))
save(pie_chart(imp, "Goods imports by category, FY26 ($775bn)",
               "Source: Ministry of Commerce & Industry; 'everything else' computed",
               c("Crude oil" = navy, Gold = gold, "Everything else" = sky)),
     "chart4_import_basket", 6.5, 5)

# Chart 5: destinations (Apr-Jun 2026 share of goods exports, %)
dest <- tibble(name = c("USA", "UAE", "Singapore", "China", "Others"),
               value = c(19.66, 6.14, 5.02, 4.31, NA))
dest$value[5] <- 100 - sum(dest$value, na.rm = TRUE)
save(pie_chart(dest, "Goods exports by destination, Apr-Jun 2026",
               "Source: DGCI&S quick estimates (provisional); 'Others' computed",
               c(USA = navy, UAE = teal, Singapore = gold, China = rose, Others = sky)),
     "chart5_destinations", 6.5, 5)

# Chart 6: monthly line
m <- tibble(
  month = factor(c("Apr 25", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec",
                   "Jan 26", "Feb", "Mar", "Apr", "May ", "Jun "),
                 levels = c("Apr 25", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec",
                            "Jan 26", "Feb", "Mar", "Apr", "May ", "Jun ")),
  value = c(38.28, 38.30, 34.98, 37.02, 34.77, 36.13, 34.11, 37.90, 38.28,
            36.48, 36.61, 38.92, 43.72, 45.19, 40.41)
)
p6 <- ggplot(m, aes(month, value, group = 1)) +
  geom_line(color = teal, linewidth = 1.2) + geom_point(color = teal, size = 2.5) +
  annotate("rect", xmin = 12.5, xmax = 15.5, ymin = -Inf, ymax = Inf, fill = gold, alpha = 0.15) +
  scale_y_continuous(limits = c(30, 48)) +
  labs(title = "Monthly goods exports, Apr 2025 to Jun 2026", x = NULL, y = "US$ billion",
       caption = "Source: DGCI&S (Apr-Jun 2026 provisional, shaded)") +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))
save(p6, "chart6_monthly_exports")

message("Saved 6 charts to ", normalizePath("charts_r"))
