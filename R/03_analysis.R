library(tidyverse)
library(here)
library(pROC)
source(here("R", "01_clean.R"))

cor.test(clean$confidence, clean$correct)

subj_summary <- clean |>
  summarise(conf = mean(confidence), acc = mean(correct), .by = subj)

between_test <- cor.test(subj_summary$conf, subj_summary$acc)
between_test

within_r <- clean |>
  nest(.by = subj) |>
  mutate(r = map_dbl(data, \(d) cor(d$confidence, d$correct)))

sum(is.na(within_r$r))          # 0

within_test <- t.test(within_r$r, mu = 0)
within_test

sum(within_r$r < 0)

auroc <- clean |>
  nest(.by = subj) |>
  mutate(auc = map_dbl(data, \(d)
                       as.numeric(auc(roc(d$correct, d$confidence, quiet = TRUE)))))

t.test(auroc$auc, mu = 0.5)
sum(auroc$auc <= 0.5)