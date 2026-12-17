# Data

Source: [Basketball-Reference NBA Draft Index](https://www.basketball-reference.com/draft/), first and second round picks for the 2015 to 2025 drafts.

The analysis expects two CSV files in this folder:

| File | Contents |
|---|---|
| `Draftdata1.csv` | First round picks (1 to 30), 2015 to 2025 |
| `Draftdata2.csv` | Second round picks (31 to 60), 2015 to 2025 |

Each file needs at least these columns:

| Column | Meaning |
|---|---|
| `Year` | Draft year |
| `Age` | Player's age on draft night, in years |

Player ages were entered by hand in Excel from the draft records, then exported as CSV.
