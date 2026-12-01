# Steps 10–15: Analysis & Final Research Report Template

> **Mandatory Checkpoint:** Do **not** change `RUN_ANALYSIS <- FALSE` to `RUN_ANALYSIS <- TRUE` until your supervisor reviews your Step 9 coded workbook (`Results/All_answers_and_codes.xlsx`), `Results/Data_checks.csv`, and your 10+10 manually checked records, and confirms whether `INCLUDE_UNDER18` should remain `FALSE`.

---

## How to Run Steps 10–15 in Antigravity IDE (or RStudio) After Supervisor Approval

1. Open `Mental_Envelope_Analysis.R` and change line 2 to:
   ```r
   RUN_ANALYSIS <- TRUE
   ```
   *(Keep `INCLUDE_UNDER18` as instructed by your supervisor.)*
2. Run the script in the Antigravity IDE terminal (making sure `Mental_Envelope_Excel.xlsx` is closed in Excel and inside this folder):
   ```powershell
   & "C:\Program Files\R\R-4.6.2\bin\x64\Rscript.exe" Mental_Envelope_Analysis.R
   ```
3. All aggregate tables (`01_*.csv` through `28_*.csv`), model check logs (`*_check.txt`), `Figure_attitudes.png`, and `session_info.txt` will be saved inside `Results/`.

---

## Report Structure (Organized by Research Objectives, Not One Chart per Question)

Every table below must clearly show the **group** (`Pedestrians` vs. `Riders`, never pooled) and the **number of valid answers (`Valid n`)** for each question. For every explanation, follow the supervisor's three-part pattern: **(1) What was measured → (2) What the table actually shows (report honestly even if opposite to theory) → (3) Link to the objective and Mental Envelope Theorem.**

---

### Table 1: Sample Size, Background, and Footpath Conditions *(Step 10)*
- **R files:** `01_sample.csv`, `02_pedestrian_profile.csv`, `03_rider_profile.csv`, `09_reactions_obstacles_arguments.csv` (`p8`, `m20`).
- **What to include:**
  - Sample flow: All raw records (`250` P, `150` M), eligible adults (`P`, `M`), 30-day recent exposure/use (`Pr`, `Mr`), and 6-month argument subgroup (`Pa`, `Ma`).
  - Concise background counts & valid percentages: Age (`P1`/`M1`), Gender (`P2`/`M2`), Walking/riding frequency (`P3`/`M3`), Riding experience (`M4`). *(Keep concise—do not spend pages describing every age band.)*
  - Survey-location footpath conditions described **separately** for Pedestrians (`P6–P11`, `P8` obstacles) and Riders (`M18–M23`, `M20` obstacles).
- **Mandatory note on missing site information:** State that neither sheet contains a site ID, pedestrian and rider rows cannot be paired, and survey-location width/conditions do not necessarily match the recalled encounter location.

---

### Objective 1: Personal Space, Emotional Discomfort, and Clearance/Speed Associations *(Steps 11–12)*

#### Table 2: Pedestrian Personal-Space Needs, Stressors, and Protection Views *(Step 11, Part A)*
- **R file:** `04_pedestrian_attitudes.csv` (eligible pedestrians `P`).
- **What to include:** All five Likert levels (`1–5`), `Valid n`, and `% Agree/Strongly agree (4–5)` grouped into:
  1. *Personal-space needs:* `P12`, `P13`, `P15`, `P16` *(exclude `p14_unverified` unless verified)*.
  2. *Sources of stress:* `P21` (speed), `p22_direction` (rear approach), `p23_noise` (engine/horn noise).
  3. *Support for protecting walking space:* `P17`, `P18`, `P28`, `P29`.

#### Table 3: Reported Speed, Clearance, and Emotions *(Step 11, Part B)*
- **R files:** `06_pedestrian_encounter.csv` (recent pedestrians `Pr`), `07_rider_experience.csv` (recent riders `Mr`).
- **What to include:** Recalled speed (`P19`, `M7`), recalled closest side clearance (`P20`, `M8`), and each emotion on the `0–4` scale (`% Very or Extremely`, codes `3–4`).
- **Guardrails:** Do not confuse the `0–4` emotion scale with the `1–5` attitude scale; do not call anxiety a clinical measure; note that `M25` asks about *usual* emotions rather than the last event.

#### Table 4: Clearance, Speed, and Reported Emotion Comparisons *(Step 11, Part C & Step 12)*
- **R files:** `13_clearance_fear.csv`, `14_speed_fear.csv`, `16_close_high_fear.csv`, `16_clearance_fear_test.txt`, `26_all_known_clearance_fear.csv` (sensitivity), `27_clearance_trapped.csv`, `28_clearance_anxiety.csv`.
- **What to include:**
  - Full original ordered clearance (`P20`) and speed (`P19`) categories cross-tabulated against emotion scores, with row percentages.
  - Binary summary table (`close`: `< 0.5 m` vs. `>= 0.5 m`; `high_fear`: `3–4` vs. `0–2`) with counts, percentages, direction of difference, and Fisher's exact test `p`-value (from `16_clearance_fear_test.txt`).
  - Sensitivity check (`26_all_known_clearance_fear.csv`) including all eligible pedestrians with known answers (possible older encounters).
- **Guardrails:** Note that binary grouping is an analysis choice, *not* an engineering standard or measured SME boundary; do not claim a per-km/h effect (very few speeds `> 10 km/h`).

#### Table 5: Logistic Regression Fear Model *(Step 12 — Include ONLY if Stable)*
- **R files:** `17_fear_model_check.txt`, `17_fear_model.csv` (if created), `18_fear_speed_sensitivity_check.txt`, `18_fear_speed_sensitivity.csv` (if created).
- **What to check first:** Read both `*_check.txt` files for complete rows, events/non-events, convergence, stability, and warnings.
  - **If skipped/unstable:** Report honestly that the model was skipped due to sparse outcome/predictor counts or unstable estimates (this is **not** a failure; rely on Table 4 cross-tabulations instead).
  - **If stable:** Report Odds Ratio (OR), 95% CI, and `p`-value, remembering that OR = odds ratio (not probability ratio), a CI crossing `1.0` indicates uncertainty, and recalled distance does not prove causation.

---

### Objective 2: Pedestrian vs. Rider Views, Rider Behavior, Conflicts, and Footpath Measures *(Steps 13–14)*

#### Table 6 & Figure: Pedestrian and Rider Attitude Comparison *(Step 13)*
- **R files:** `04_pedestrian_attitudes.csv`, `05_rider_attitudes.csv`, `08_attitude_comparison.csv`, `Figure_attitudes.png`.
- **What to include:**
  - The four closely corresponding topics (`P15` vs. `M12`, `P16` vs. `M11`, `P17` vs. `M14`, `P29` vs. `M31`): `Valid n`, `% Agree/Strongly agree`, difference in percentage points (`Diff_pp`), conservative Wilson CI (`Low`, `High`), Fisher `p`, and Benjamini–Hochberg adjusted `p_BH`.
  - Describe `P12/P13` vs. `M9/M10` and `P18` vs. `M32` separately (different wording).
  - Embed `Figure_attitudes.png`.
- **Guardrails:** Groups are independent (never subtract row-by-row); treat four-topic comparisons as exploratory because wording differs; high agreement in both groups limits test power and does not prove identical behavior.

#### Table 7: Immediate Actions, Arguments, and Reported Effects *(Step 14, Parts B & C)*
- **R files:** `09_reactions_obstacles_arguments.csv` (`p23_reaction`, `m26`, `p25`, `p26`, `m28`, `m29`), `10_argument_frequency.csv`, `22_close_horn.csv`, `23_close_move_aside.csv`.
- **What to include:**
  - Immediate actions among recent groups (`Pr` for `p23_reaction`, `Mr` for `m26`—noting `m26` asks about *usual* actions, not necessarily the last pass) + clearance cross-tabs (`22`, `23`).
  - Six-month verbal argument frequency (`P24`, `M27` among all eligible adults).
  - What happened during (`p25`, `m28`) and after (`p26`, `m29`) the most serious argument strictly among those reporting `>= 1` argument (`Pa`, `Ma`).
  - Report `P5` (combined near collision/physical contact history) separately; never call arguments recorded crashes.

#### Table 8: Rider Footpath Use vs. Attitudes; Survey Width vs. Reactions/Support *(Step 14, Parts A & D)*
- **R files:** `07_rider_experience.csv` (`m6_c`), `15_width_step_onto_road.csv`, `19_width_reaction_exploratory_check.txt` (and `.csv` if stable), `20_offense_recent_riding.csv`, `21_rider_use_model_check.txt` (and `.csv` if stable), `24_width_barrier_support.csv`, `25_riding_barrier_support.csv`.
- **What to include:**
  - Main reasons for recent footpath riding (`M6`) and cross-tab of `M14` agreement vs. recent riding (`20_offense_recent_riding.csv`)—discuss any attitude–behavior gap neutrally (never call respondents dishonest).
  - Exploratory survey-width comparisons (`15`, `24`) and rider barrier acceptance (`25`), noting survey width is not proven encounter width and reporting whether optional models `19` and `21` ran or were skipped.

#### Table 9: Engineering and Policy Priorities *(Step 14, Part E)*
- **R files:** `11_priority_main.csv` (`<= 3` choices), `12_priority_all_answers_sensitivity.csv` (all valid choices).
- **What to include:** Rank measures by **valid percentage** (never raw count) separately for Pedestrians (`P27`) and Riders (`M30`), comparing the main result against the all-answer sensitivity table.
- **Mental Envelope link & guardrails:** Discuss how physical measures (bollards, railings, controlled curb-cuts, obstacle removal) restrict motorcycle intrusion (OME) and preserve pedestrian walking space (SME), alongside enforcement, cameras, and awareness. Do **not** recommend a fixed bollard spacing from survey opinions; note accessibility for mobility aids and emergency access must follow design standards.

---

### Mandatory Limitations Section *(Step 15)*
Ensure your report explicitly discusses all of the following:
1. Smaller-than-planned and unequal group samples (`250` vs. `150` raw; `236` vs. `141` eligible adults).
2. Missing responses varying by question (always report item-level `Valid n`).
3. Under-18 age/consent exclusion (`14` P, `8` M, plus `1` M missing age) pending verification.
4. Two unverified headings (`p14_unverified`, `m_em_unverified`) excluded from analysis.
5. Recall bias (self-reported speeds/clearances may be shaped by emotion).
6. Very high agreement (ceiling effects) and sparse categories (e.g., speeds `> 10 km/h`).
7. Different recall windows (30 days vs. 6 months vs. undated last event vs. usual rider behavior).
8. No site/location IDs, no paired encounters, and survey width not proven to equal encounter width.
9. No measured physical/mental-envelope boundaries—this study tests **survey-based relationships inspired by the Mental Envelope Theorem**, does **not** prove the theory, does **not** estimate a safe passing distance, and does **not** claim to represent all of Bangladesh.

---

### Final Pre-Submission Check *(Step 15)*
- [ ] Every percentage uses the correct valid denominator for its group and subgroup.
- [ ] Every table clearly labels the group (`Pedestrians` / `Riders`), question, and `Valid n`.
- [ ] All `*_check.txt` files inspected and any skipped models reported honestly.
- [ ] Exact number of excluded observations reported for each analysis and why.
- [ ] Original raw sheets (`Pedestrian_raw`, `Rider_raw`) remain completely untouched.
- [ ] `Mental_Envelope_Analysis.R` and `Results/session_info.txt` saved with the submission package.

---

### References
- Zou, L., & Yai, T. (2022). A proposal of envelope theorem on the mixed traffic of pedestrians and various mobilities. *Asian Transport Studies*, 8, 100050. <https://doi.org/10.1016/j.eastsj.2021.100050>
- Zou, L., & Yai, T. (2022). Exploration of mental envelope determinants when pedestrians interact with various mobilities on mixed streets. *Transportation Research Part F: Traffic Psychology and Behaviour*, 85, 24–37. <https://doi.org/10.1016/j.trf.2022.01.002>
