# Step 2: Check of Original Data

**Source Workbook:** `Mental_Envelope_Excel.xlsx` (sheets `Pedestrian_raw` and `Rider_raw`, 37 columns each including `Timestamp`).  
*Note: The earlier taxonomy sheets (`P_old_taxonomy`, `M_old_taxonomy`) contain copies of the same response values and are kept for reference only; their rows are not counted again.*

---

## 1. Original Response Counts

| Check | Pedestrians (P) | Riders (M) |
|---|---:|---:|
| Original response records | 250 | 150 |
| Planned sample in questionnaire | 300 | 300 |
| Under 18 (`< 18`) | 14 | 8 |
| Age missing | 0 | 1 |
| Adults with known age (eligible by default) | 236 | 141 |
| Reports exposure/use in last 30 days (all ages) | 171 | 68 |
| Adults with recent exposure/use (last 30 days) | 162 | 67 |

- **Sample size note:** Both achieved samples are smaller than the planned 300 per group and are unequal in size (`250` vs. `150` raw; `236` vs. `141` eligible adults). All analyses will use real counts and separate group denominators—missing respondents will never be imputed or fabricated.

---

## 2. Short Note on Consent, Survey Location Records, and Unclear Headings

### A. Consent & Under-18 Respondents (`14` Pedestrians, `8` Riders, plus `1` Rider with Missing Age)
- **Action needed from fieldwork records:** Confirm whether approved ethics consent and parental/guardian assent procedures were followed for the 14 pedestrian and 8 rider respondents aged `< 18`.
  - `[Student to confirm from field/ethics records: Were approved consent/assent forms obtained for under-18 respondents? Yes / No / Pending]`
- **Current handling in R:** Until supervisor confirmation is given, `INCLUDE_UNDER18 <- FALSE` excludes all 22 under-18 records and the 1 rider with missing age from analysis tables, while retaining all 250 pedestrian and 150 rider rows in `All_answers_and_codes.xlsx` for audit checking.
- **Privacy:** All timestamps and individual respondent rows are kept private and excluded from version control and AI access via `.gitignore` (`*.xlsx`, `*.csv`).

### B. Survey Location Records & Independent Samples
- **No site ID recorded:** Neither `Pedestrian_raw` nor `Rider_raw` contains a site/location ID column. Therefore:
  - Pedestrian and rider rows are independent and must **not** be matched or claimed to describe the same encounter.
  - Footpath conditions recorded during the survey (**P6–P11**, **M18–M23**) reflect the survey location, not necessarily the location of the respondent's recalled encounter.
  - Results cannot claim national coverage.
- **Fieldwork documentation to confirm:**
  - `[Student to fill from field notes: Actual survey locations/corridors: ______________________]`
  - `[Student to fill from field notes: Actual data collection dates: ______________________]`
  - `[Student to fill from field notes: Recruitment & consent process: ______________________]`

### C. Two Unclear Headings & Questionnaire Numbering Issues
1. **Pedestrian Column O (`p14_unverified`):** The raw Google Form heading repeats P13 (*"I need enough clear space to continue walking without step-ping aside for a motorcycle. 2"*) instead of asking the P14 intrusion statement from the questionnaire PDF. It is retained as `p14_unverified` and **excluded from analysis** until the original Google Form is checked with the supervisor.
2. **Rider Column Y (`m_em_unverified`):** The emotion matrix column heading is truncated to `"[tremely]"`, so the intended emotion cannot be determined from the spreadsheet alone. It is retained as `m_em_unverified` and **excluded from analysis** without guessing the emotion.
3. **Repeated P22 and P23 numbering:** In the pedestrian sheet, columns are separated cleanly by actual question heading using `p22_direction`, `p23_noise`, `p_em_*` (six emotion items), and `p23_reaction`.
4. **Missing values vs. real answers:** Blank cells are missing (`NA`); `"Do not know"`, `"Not measured"`, and `"Cannot remember"` are coded as missing (`NA`), never as `0`. `"None"` for barriers/obstacles is a real answer (`0` or valid option), not missing.
