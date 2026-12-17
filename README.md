# Did NIL Change the Age of NBA Draft Picks?

**Tools:** R, ggplot2, dplyr, linear regression
**Course:** HC 301: Data Storytelling, Clark Honors College, University of Oregon (Spring 2026)

## Question

In July 2021 the NCAA started letting college athletes earn money from their Name, Image and Likeness (NIL). Before that, top basketball players had little reason to stay in college once they were draft eligible. This project asks whether NIL changed the average age of players taken in the NBA draft, and whether the effect differs between the first round (guaranteed contracts) and the second round (no guaranteed money).

## Key findings

| | First round (picks 1 to 30) | Second round (picks 31 to 60) |
|---|---|---|
| Pre-NIL trend, 2015 to 2020 | p = 0.559, not significant | p = 0.103, not significant |
| Post-NIL trend, 2021 to 2025 | p = 0.872, not significant | **p = 0.033, significant** |
| Pre vs. post NIL comparison | p = 0.805, not significant | **p = 0.050, significant** (+0.37 years) |

- **First round: no change.** Elite prospects still leave after one year. A first round rookie deal is guaranteed (about $14M to $63M over four years), which far outweighs even the largest NIL deals.
- **Second round: picks got older.** After NIL, second round picks were about 0.37 years older on average, and the post-NIL trend rose sharply from 2023 to 2025. With no guaranteed NBA money, NIL makes staying in college a safer financial choice for fringe prospects.

NIL isn't changing who goes first. It's changing who stays. This matches McDaniel et al. (2025), who found NIL most strongly affected players projected outside the first round.

![First round average draft age by year](figures/first_round_draft_age.png)

![Second round average draft age by year](figures/second_round_draft_age.png)

## Data

First and second round picks from the 2015 to 2025 NBA drafts, from the [Basketball-Reference Draft Index](https://www.basketball-reference.com/draft/). Each player's age on draft night was recorded and exported to CSV. See [data/README.md](data/README.md).

## Methods

1. Grouped players by draft year with `dplyr` and calculated the mean draft age per year for each round.
2. Labeled each year as pre-NIL (2015 to 2020) or post-NIL (2021 to 2025).
3. Plotted yearly averages with `ggplot2`, with separate linear trend lines for each era and a marker at the 2021 rule change.
4. Ran three linear regressions per round: the pre-NIL trend, the post-NIL trend, and a direct comparison of player ages between eras.
5. Checked residual, Q-Q, scale-location and leverage plots. All six models met the assumptions of linear regression.

## Limitations

- Only 11 yearly averages per round, so trends are hard to confirm.
- This shows correlation, not cause. The COVID extra year of eligibility and transfer portal changes happened around the same time.
- The second round era comparison (p = 0.050) sits right at the significance threshold, so it should be read with caution.

## Next steps

- Test whether NIL has a similar effect on NFL or MLB draft ages for fringe prospects.
- Track whether the largest NIL deals grow enough to affect first round decisions.
- Study whether older post-NIL second round picks perform differently in the NBA.

## Repository

```
analysis/nil_draft_age.R           Full analysis: data prep, figures, regressions
figures/                           Charts used in the presentation
report/NIL_draft_age_presentation.pdf   Final slide presentation
data/README.md                     Data source and expected CSV format
```

To reproduce, add the two CSVs to `data/` and run `Rscript analysis/nil_draft_age.R` from the repository root.

## References

- McDaniel, C., Meehan, B., & Stephenson, E. F. (2025). Should I Stay or Should I Go? The Effect of NIL and Transfer Rule Changes on College Basketball Players Entering the NBA Draft. *Journal of Sports Economics*, 26(5), 543 to 561. https://doi.org/10.1177/15270025251328254
- Paulsen, R. J. (2022). Peer effects and human capital accumulation: Time spent in college and productivity in the National Basketball Association. *Managerial and Decision Economics*, 43(8), 3611 to 3619. https://doi.org/10.1002/mde.3617
- Perloff, A. (2022). College Athletes Cash In. *Education Next*, 22(1), 38 to 47.

Claude (Anthropic) assisted with R code construction and debugging. All code was reviewed and verified by the author, and no data were entered into the model.

---
**Alex Burgos** · Data Science, University of Oregon · [LinkedIn](https://www.linkedin.com/in/alex-burgos-517aa234b)
