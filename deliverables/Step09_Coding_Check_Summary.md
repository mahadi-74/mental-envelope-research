# Step 9: Coding and Data-Checking Summary (For Supervisor Review)

**Script Run:** `Mental_Envelope_Analysis.R` (`RUN_ANALYSIS <- FALSE`, `INCLUDE_UNDER18 <- FALSE`)  
**R Version:** `R version 4.6.2 (2026-10-29 ucrt)`  
**Generated Outputs in `Results/`:**
- `Results/All_answers_and_codes.xlsx` (`Pedestrians`: 250 rows × 115 columns; `Riders`: 150 rows × 116 columns; `Checks`: 675 rows)
- `Results/Data_checks.csv` (675 flagged records across expected audit rules)

> **Status:** Stopped before analysis (`RUN_ANALYSIS <- FALSE`) pending supervisor review and approval.

---

## 1. Aggregate Row, Eligibility, and Coding Integrity Checks

| Check | Pedestrians (P) | Riders (M) | Verification Status |
|---|---:|---:|---|
| Total rows preserved in coded workbook | 250 | 150 | Exact match with raw sheets |
| Eligible adults (`eligible = TRUE`) | 236 | 141 | Excludes 14 P (`<18`) and 9 M (`8 <18` + `1` missing age) |
| Eligible adults with recent 30-day exposure/use | 162 | 67 | Exact match with Step 2 table |
| Eligible adults with >= 1 argument (last 6 months) | 140 | 64 | Ready for argument follow-up tables |
| Unexpected single-answer dictionary mismatches | 0 | 0 | All stored answers matched `Codebook` |
| Blank raw answers wrongly coded as `0` (`p19`, `p20`, `m7`, `m8`, all emotions) | 0 | 0 | Confirmed: blanks stay `NA`, real zeros (`Not at all`) = `0` |

---

## 2. Aggregate Summary of `Results/Data_checks.csv` (675 Total Flags)

| Group | Variable | Issue Message | Flagged Count | Handling in Analysis |
|---|---|---|---:|---|
| P | `age` | Check age and consent; excluded from analysis by default | 14 | Excluded (`INCLUDE_UNDER18 <- FALSE`) pending consent confirmation |
| M | `age` | Check age and consent; excluded from analysis by default | 9 | Excluded (`8` `<18` + `1` missing age) pending consent confirmation |
| P | `p14` | Duplicate P13 heading; do not use as P14 without confirmation | 233 | Kept raw (`p14_unverified`), excluded from analysis |
| M | `m_em_unverified` | Unclear extra emotion; exclude | 125 | Kept raw (`m_em_unverified`), excluded from analysis |
| P | `p19` | May be older encounter; exclude from main encounter model | 51 | Excluded from `Pr` main encounter analysis; kept in sensitivity table 26 |
| M | `m7` | May be older use; exclude from main encounter model | 54 | Excluded from `Mr` main encounter analysis |
| P | `p25` | Argument follow-up not eligible | 69 | Excluded from `Pa` argument follow-up analysis |
| M | `m28` | Argument follow-up not eligible | 41 | Excluded from `Ma` argument follow-up analysis |
| P | `priority` | More than 3 choices; exclude from main priority table | 59 | Excluded from Table 11 (main); included in Table 12 (sensitivity) |
| M | `priority` | More than 3 choices; exclude from main priority table | 17 | Excluded from Table 11 (main); included in Table 12 (sensitivity) |
| P | `p8` | Invalid or unknown multiple answer | 2 | `"None"` combined with another obstacle; set to `NA` in obstacle analysis |
| M | `m20` | Invalid or unknown multiple answer | 1 | `"None"` combined with another obstacle; set to `NA` in obstacle analysis |

*Total: `14 + 9 + 233 + 125 + 51 + 54 + 69 + 41 + 59 + 17 + 2 + 1 = 675` rows. Zero unexpected single-choice answers (`0`) and zero `m6` recent-riding-but-never-used conflicts (`0`).*

---

## 3. Unresolved Issues Note (To Confirm With Supervisor Before Step 10)

1. **Under-18 consent (`14` Pedestrians, `8` Riders):** Please confirm whether approved consent/assent exists or whether `INCLUDE_UNDER18 <- FALSE` should remain in place for Steps 10–15.
2. **Two unverified form columns:** Pedestrian Column O (`p14_unverified`, duplicating P13 wording) and Rider Column Y (`m_em_unverified`, truncated to `"tremely"`) remain uncoded and excluded pending confirmation against the original Google Forms.
3. **Contradictory obstacle selections (`2` Pedestrians in `p8`, `1` Rider in `m20`):** Records that selected `"None"` alongside another obstacle are automatically set to `NA` in obstacle analysis.
4. **No site/location ID:** Survey-location footpath dimensions cannot be linked across groups or proven to equal the recalled encounter location.

---

## 4. Manual Spot-Check Checklist (10 Pedestrians + 10 Riders — Complete Locally in Excel)

Open `Results/All_answers_and_codes.xlsx` directly in Excel (do not share raw rows publicly) and manually verify 10 Pedestrian IDs and 10 Rider IDs against the `Codebook` and `Multi_options` sheets—selecting a mix of complete rows, missing/blank rows, multiple-choice rows, under-18 rows, and typo rows (`Ex-tremely`, `Bol-lards/posts`, etc.):

- [ ] **Pedestrians (10 IDs checked):** Confirm `p19_c`, `p20_c`, `p_em_fear_c`, `p_em_anxiety_c`, multiple-choice `0/1` columns (`p8_*`, `p23_reaction_*`, `p27_*`), and `eligible`/`recent`/`argument`/`priority_ok` flags match `Codebook` and `Multi_options`.
- [ ] **Riders (10 IDs checked):** Confirm `m7_c`, `m8_c`, `m_em_guilt_c`, `m_em_anxiety_c`, multiple-choice `0/1` columns (`m20_*`, `m26_*`, `m30_*`), and `eligible`/`recent`/`argument`/`priority_ok` flags match `Codebook` and `Multi_options`.
- [ ] **Blank vs. Zero check:** Confirm every blank cell in raw columns remains blank (`NA`) in `*_c` and `*_1..*_8` columns (never `0`), while `"Not at all"`, `"Never"`, `"No"`, and `"None"` are coded `0`.

**Send to Supervisor for Step 9:**
1. `Results/All_answers_and_codes.xlsx`
2. `Results/Data_checks.csv`
3. Your completed 10+10 manual spot-check sample table
4. This short summary & unresolved issues note
