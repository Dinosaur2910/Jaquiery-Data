library(tidyverse)
library(here)

dat <- read_csv(here("data", "raw", "data_Jaquiery_unpub.csv"),
                show_col_types = FALSE) |>
  rename(
    subj           = Subj_idx,
    stimulus       = Stimulus,
    response       = Response,
    confidence     = Confidence,
    rt             = RT_decConf,
    dot_difference = Difficulty,
    correct        = Accuracy,
    trial_in_block = Trial_in_block
  ) |>
  mutate(subj = factor(subj))

clean <- dat |> filter(rt >= 0.5, rt <= 30)

dat |> filter(rt < 0.5) |> nrow()
dat |> filter(rt > 30)  |> nrow()
nrow(clean)

subject_stats <- dat |>
  summarise(n_trials = n(),
            acc      = mean(correct),
            conf_sd  = sd(confidence),
            .by      = subj)

good_subjects <- subject_stats |>
  filter(acc > 0.5, conf_sd >= 2, n_trials >= 120)

clean <- clean |> semi_join(good_subjects, by = "subj")

nrow(clean)
n_distinct(clean$subj)

exclusions <- tibble(
  step         = c("Raw", "RT 0.5-30 s", "Subject quality filters"),
  trials       = c(nrow(dat), 73017, nrow(clean)),
  participants = c(n_distinct(dat$subj), n_distinct(dat$subj), n_distinct(clean$subj))
)