library(tidyverse)
library(here)
source(here("R", "01_clean.R"))

p1 <- dat |>
  filter(rt < 15) |>
  ggplot(aes(x = rt)) +
  geom_histogram(bins = 80, fill = "#3C6E8F") +
  geom_vline(xintercept = c(0.5, 30), linetype = "dashed", colour = "firebrick") +
  labs(x = "Response time (s)", y = "Trials",
       title = "Trials vs Response Time",
       subtitle = "") +
  theme_minimal(base_size = 12)

print(p1)

ggsave(here("figures", "01_rt_distribution.png"), p1,
       width = 7, height = 4.5, dpi = 300, bg = "white")

p2 <- clean |>
  ggplot(aes(x = confidence)) +
  geom_bar(fill = "#3C6E8F") +
  labs(x = "Confidence (1-50)", y = "Trials",
       title = "Trials vs Confidence",
       subtitle = "") +
  theme_minimal(base_size = 12)

ggsave(here("figures", "02_confidence_distribution.png"), p2,
       width = 7, height = 4.5, dpi = 300, bg = "white")

subj_summary <- clean |>
  summarise(conf = mean(confidence),
            acc  = mean(correct),
            .by  = subj)

print(p2)

p3 <- ggplot(subj_summary, aes(x = conf, y = acc)) +
  geom_hline(yintercept = 0.5, linetype = "dotted", colour = "grey50") +
  geom_point(alpha = 0.6, size = 2, colour = "#3C6E8F") +
  geom_smooth(method = "lm", colour = "firebrick", fill = "firebrick", alpha = 0.15) +
  scale_y_continuous(limits = c(0.4, 1), labels = scales::percent) +
  labs(x = "Mean confidence (1-50)", y = "Proportion correct",
       title = "Proportion Correct vs Mean Confidence",
       subtitle = "Each point is one participant (n = 311)",
       caption = "Dotted line = chance.") +
  theme_minimal(base_size = 12)

print(p3)

ggsave(here("figures", "03_between_subject.png"), p3,
       width = 7, height = 5, dpi = 300, bg = "white")

p4 <- ggplot(clean, aes(x = confidence, y = correct)) +
  geom_smooth(aes(group = subj), method = "lm", formula = y ~ x, se = FALSE,
              linewidth = 0.2, colour = "grey65") +
  geom_smooth(method = "lm", formula = y ~ x,
              colour = "firebrick", linewidth = 1.2) +
  coord_cartesian(ylim = c(0, 1)) +
  scale_y_continuous(labels = scales::percent) +
  labs(x = "Confidence (1-50)", y = "Proportion correct",
       title = "Proportion Correct vs Confidence",
       subtitle = "Grey = each of the 311 participants. Red = all participants pooled across all trials.",
       caption = "Individual slopes are positive; the between-participant relationship is negative.") +
  theme_minimal(base_size = 12)

ggsave(here("figures", "04_within_vs_pooled.png"), p4,
       width = 7, height = 5, dpi = 300, bg = "white")

print(p4)

p5 <- clean |>
  mutate(decile = ntile(confidence, 10), .by = subj) |>
  summarise(conf = mean(confidence), acc = mean(correct), .by = decile) |>
  ggplot(aes(x = conf, y = acc)) +
  geom_hline(yintercept = 0.5, linetype = "dotted", colour = "grey50") +
  geom_line(colour = "#3C6E8F", linewidth = 0.9) +
  geom_point(size = 2.5, colour = "#3C6E8F") +
  scale_y_continuous(limits = c(0.5, 0.9), labels = scales::percent) +
  labs(x = "Mean confidence in decile", y = "Proportion correct",
       title = "Proportion Correct vs Mean confidence",
       subtitle = "Each 10% decile is within the confidence ranges of 11.1 to 40.1",
       caption = "Accuracy rises 60% to 82% from the confidence range of 11.1 to 40.1") +
  theme_minimal(base_size = 12)

ggsave(here("figures", "05_calibration.png"), p5,
       width = 7, height = 5, dpi = 300, bg = "white")

print(p5)
