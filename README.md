
# Confidence and Accuracy in a Dot-Discrimination Task

This is an analysis of 73,251 trials from 328 online participants (Jaquiery & 
Yeung, unpublished; Confidence Database). Participants judged which of two 
squares contained more dots, indicating their decision and confidence 
simultaneously on a single −50 to +50 scale.

## Key finding

The confidence–accuracy relationship reverses across levels of analysis.

| Level | r value | 95% CI |
|---|---|---|
| Within participants | +0.134 | [0.123, 0.145] |
| Between participants | −0.227 | [−0.33, −0.12] |

On a given person's trials, higher confidence predicts being correct. Across
all people, those reporting higher average confidence were slightly less
accurate. Pooling all 70,755 trials gives r = +0.085.

Metacognitive sensitivity (type-2 AUROC) averaged 0.582, 95% CI [0.575, 0.589],
with 27 of 311 participants at or below chance.

![Within vs pooled](figures/04_within_vs_pooled.png)

## Design constraints

- Better performers received harder trials which may have driven the
  negative between-participant correlation.
- Decision and confidence shared a single click, so `RT_decConf` cannot be read
  as decision time.

## Exclusions

This was the exclusion criteria of the analyses.

| Step | Trials | Participants |
|---|---|---|
| Raw | 73,251 | 328 |
| RT outside 0.5–30 s | 73,017 | 328 |
| Accuracy ≤ 50% (5), confidence SD < 2 (12), < 120 trials (10) | 70,755 | 311 |

## Reproducing

Copy and paste this to reproduce the result in R.

```r
install.packages(c("tidyverse", "here", "pROC"))
source("R/01_clean.R")
source("R/02_figures.R")
source("R/03_analysis.R")
```

## Files

- `R/01_clean.R` — import, renaming, exclusions
- `R/02_figures.R` — five figures written to `figures/`
- `R/03_analysis.R` — between- and within-participant correlations, type-2 AUROC

## Data

Confidence Database (Rahnev et al., 2020, Nature Human Behaviour, 4,
317–325), CC0. Source project: https://osf.io/qtngm/

## Graphs

![Response time distribution](figures/01_rt_distribution.png)

![Confidence distribution](figures/02_confidence_distribution.png)

![Between-participant relationship](figures/03_between_subject.png)

![Within vs pooled](figures/04_within_vs_pooled.png)

![Calibration](figures/05_calibration.png)