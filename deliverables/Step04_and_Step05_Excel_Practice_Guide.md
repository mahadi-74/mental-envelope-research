# Steps 4 & 5: Excel Coding Practice (`VLOOKUP`) and Summary Table (`COUNTIFS`)

*Note: All rows in `Practice` and `Practice_table` are made-up examples—not real survey data. Do not edit `Pedestrian_raw` or `Rider_raw`.*

---

## Step 4: Coding Practice in Excel (`Practice` & `Practice_key`)

### 1. Coding Key (`Practice_key`)

| Answer | Code |
|---|---:|
| Strongly disagree | 1 |
| Disagree | 2 |
| Neutral | 3 |
| Agree | 4 |
| Strongly agree | 5 |

### 2. Formula to Enter in `Practice!D2` (and Fill Down to `D7`)

```excel
=IF(C2="","",IFERROR(VLOOKUP(C2,Practice_key!$A$2:$B$6,2,FALSE),"CHECK"))
```

### 3. Expected Six-Row Practice Table

| ID | Group | Answer | Code |
|---|---|---|---:|
| P01 | Pedestrian | Strongly agree | 5 |
| P02 | Pedestrian | Agree | 4 |
| P03 | Pedestrian | Neutral | 3 |
| M01 | Rider | Agree | 4 |
| M02 | Rider | Strongly disagree | 1 |
| M03 | Rider | *(blank)* | *(blank)* |

### 4. Short Explanation of What `VLOOKUP` Does (Send to Supervisor)

`VLOOKUP(C2, Practice_key!$A$2:$B$6, 2, FALSE)` looks up the respondent's exact text answer in cell `C2` inside the first column of the locked lookup table `Practice_key!$A$2:$B$6` and returns the matching numeric code from column `2` of that table. Setting the fourth argument to `FALSE` enforces an **exact match** (case-insensitive in Excel). Wrapping it inside `IF(C2="", "", ...)` keeps blank cells blank instead of treating them as errors or zeros, and wrapping `VLOOKUP` inside `IFERROR(..., "CHECK")` flags any unrecognized or misspelled text answer with `"CHECK"` so typos are caught immediately rather than silently miscoded.

### 5. Quick Self-Check Before Taking Your Screenshot
1. Change `P03` (`C4`) from `Neutral` to `Agree` → verify `D4` updates from `3` to `4`, then change it back to `Neutral`.
2. Temporarily type an unlisted word (e.g., `Maybe`) → verify `"CHECK"` appears, then undo it.
3. Take a screenshot of the six-row `Practice` table (`A1:D7`) to send to your supervisor.

---

## Step 5: Summary Table and Column Chart in Excel (`Practice_table`)

### 1. Formulas for `Practice_table` (Row 2 = Pedestrian; Copy `B2:D2` Down to `B3:D3` for Rider)

- **Cell `B2` (Valid count — codes 1 to 5; Neutral counts, blanks do not):**
  ```excel
  =COUNTIFS(Practice!$B$2:$B$7,A2,Practice!$D$2:$D$7,">=1",Practice!$D$2:$D$7,"<=5")
  ```
- **Cell `C2` (Agree or Strongly agree — codes 4 or 5):**
  ```excel
  =COUNTIFS(Practice!$B$2:$B$7,A2,Practice!$D$2:$D$7,">=4",Practice!$D$2:$D$7,"<=5")
  ```
- **Cell `D2` (Percent agreeing out of valid answers):**
  ```excel
  =IF(B2=0,"",C2/B2)
  ```
- Format `D2:D3` as **Percentage** with **1 decimal place** (`66.7%` and `50.0%`).

### 2. Expected Practice Summary Table

| Group | Valid | Agree or strongly agree | Percent |
|---|---:|---:|---:|
| Pedestrian | 3 | 2 | 66.7% |
| Rider | 2 | 1 | 50.0% |

*Key principle:* Always divide by the count of **valid answers** (`B2`), never by the total number of rows when blanks exist (for Rider, `1 / 2 = 50.0%`, not `1 / 3`).

### 3. Plain Column Chart Instructions
1. Select `A1:A3` (Group) and hold `Ctrl` to select `D1:D3` (Percent).
2. Click **Insert → Column Chart → 2-D Clustered Column** (do **not** use a 3-D chart).
3. Double-click the vertical axis and set **Minimum = 0** and **Maximum = 1** (which displays `0%` to `100%`).
4. Add a clear chart title naming the question.

### 4. Follow-Up Task (After Step 9 R Coding Is Reviewed)
Once `Results/All_answers_and_codes.xlsx` is generated, repeat this exact `COUNTIFS` method on the **eligible adult** rows (`eligible = TRUE`) for:
- **Pedestrians (`p16_c`):** *"If there is not enough room, the rider should stop or wait"*
- **Riders (`m11_c`):** *"I should stop or wait rather than make a pedestrian move aside."*

Keep Pedestrian and Rider percentages separate (do **not** pool them into one combined average) and cross-check your Excel percentages against `Results/08_attitude_comparison.csv` once Step 10 runs.
