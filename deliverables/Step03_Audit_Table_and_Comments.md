# Step 3: Data Audit Table and Comments Before Coding

**Source:** `Audit` sheet of `Mental_Envelope_Excel.xlsx` and Step 3 instructions.  
**Core Rule:** Keep all original responses intact. Never alter an answer simply to force it to agree with another answer.

---

## 1. Audit Table with Comments

| Audit Check / Issue | Pedestrians (P) | Riders (M) | Supervisor Action Rule | Status & Comments (What Was Checked vs. What Remains Unclear) |
|---|---:|---:|---|---|
| **Original rows** | 250 | 150 | Keep separate; copies in taxonomy sheets are identical. | **Checked:** Verified 250 pedestrian rows and 150 rider rows. Taxonomy sheets are excluded from R input so no sample is duplicated. |
| **Under 18 (plus 1 rider missing age)** | 14 | 8 (+1 missing age) | Confirm approved consent/assent; default R excludes pending confirmation. | **Unclear / Pending confirmation:** Excluded via `INCLUDE_UNDER18 <- FALSE` until approved consent/assent documentation for minors is confirmed with the supervisor. |
| **Duplicate P14 heading / truncated rider emotion** | Column O (`p14_unverified`) | Column Y (`m_em_unverified`) | Keep raw; do not use until verified against the actual form. | **Unclear / Needs form check:** Column O repeats P13 wording; Column Y reads only `"[tremely]"`. Both are kept uncoded and excluded from analysis pending verification of the original Google Form. |
| **Never in last 30 days** | 79 | 82 | Not the same as never in lifetime; could reflect an older encounter/use. | **Checked:** Retained in overall eligible sample for general attitudes and 6-month argument frequency, but excluded from the main 30-day recent encounter subgroup (`Pr`, `Mr`). |
| **Never in last 30 days + known recalled speed** | 51 | 54 | Not necessarily wrong (could be an older event); exclude from main recent encounter analysis. | **Checked:** Explained by differing recall windows (`P4`/`M5` = 30 days; last encounter/use has no fixed date). Excluded from main encounter tables (`Pr`, `Mr`); included in sensitivity table `26_all_known_clearance_fear`. |
| **Never argued (6 months) + filled most serious argument follow-up** | 69 | 41 | Exclude these follow-up answers from argument analysis. | **Checked:** Flagged in `Data_checks.csv` (`p25`, `m28`). Argument follow-up tables (`Pa`, `Ma`) restrict strictly to eligible respondents reporting at least one argument (`p24_c > 0` / `m27_c > 0`). |
| **Priority selections > 3 choices** | 59 | 17 | Exclude from main priority table; also show all-answer sensitivity table. | **Checked:** Flagged (`priority_ok == FALSE`) rather than silently truncated. Main table (`11_priority_main.csv`) uses <= 3 choices; sensitivity table (`12_priority_all_answers_sensitivity.csv`) includes all valid selections. |
| **Total footpath width "Not measured"** | 18 | 48 | Keep missing (`NA`) in width analysis. | **Checked:** Coded as blank/`NA` in `Codebook`—never recoded to `0`. |
| **No location / site ID** | Yes | Yes | No paired or site-level model; survey width is not proven encounter width. | **Unclear / Needs field sheets:** No site ID column exists in the workbook. Cannot match pedestrian and rider rows or claim survey width equals encounter width. `[Check whether separate field sheets record locations]` |
| **No measured mental-envelope boundaries** | Yes | Yes | Cannot estimate minimum safe distance or exact mental envelope size. | **Checked:** Confirmed by study design (self-reported categorical questionnaire only). Report will avoid claiming safe design distances or measured boundaries. |

---

## 2. Additional Data-Quality Notes Checked

1. **Form spelling and punctuation typos:**
   - Raw Google Form entries contain typos such as `"Ex-tremely"`, `"Bol-lards/posts"`, `"Easy at a few curb cuts/drivewaysng"` / `"drivewaysg"`, `"Con-struction/materials"`, `"By-standers intervened"`, `"No last-ing effect"`, `"Avoided/changed the footpath or routen"`, `"Folowing other riders"`, and `"Strongly disagree 1"`.
   - The `Codebook` sheet and the R `cleanmulti()` function map these exact stored spellings to standardized codes/labels while preserving the original raw columns untouched.
2. **Co-occurring / sequential multiple-choice answers:**
   - Some pedestrians selected both `"Continued normally"` and an avoidance response (e.g., `"Moved aside"`, `"Stopped"`), which can happen sequentially during an encounter. Some riders selected both `"I apologized/left"` and an escalation item. Both are preserved as reported without forcing edits.
   - Records selecting `"None"` *plus* another obstacle in `P8`/`M20` are flagged by R as invalid and set to `NA` for obstacle analysis.
   - Any rider reporting recent footpath riding (`M5 > 0`) while selecting `"Never used"` as the reason (`M6 = 0`) is flagged in `Data_checks.csv` for review.
3. **Different recall periods and question scopes (to state clearly in report):**
   - **Last 30 days:** `P4` (pedestrian encounters) and `M5` (rider footpath use).
   - **Last 6 months:** `P5` (near collision/contact), `P24` and `M27` (verbal arguments).
   - **Most recent / last event (no fixed date):** `P19–P23` (pedestrian speed, clearance, emotions, immediate reactions) and `M7–M8` (rider speed, clearance).
   - **Usual reactions (not necessarily the last event):** `M25` (rider emotions) and `M26` (rider actions when a pedestrian does not move aside).
4. **Analysis denominators:**
   - **All eligible adults (`P`, `M`):** General attitudes, profiles, and 6-month argument frequency.
   - **Eligible adults with recent 30-day exposure/use (`Pr`, `Mr`):** Main encounter analysis (speed, clearance, emotions, immediate reactions).
   - **Eligible adults with >= 1 argument (`Pa`, `Ma`):** Follow-up analysis of what happened during and after the most serious argument.
   - Every table must explicitly display the valid count (`n`) because missingness varies by question.
