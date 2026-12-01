# Step 6: Full Coding Rules & Difference Between a Missing Value and a Real Zero

**Sources:** `Heading_map`, `Codebook`, and `Multi_options` sheets of `Mental_Envelope_Excel.xlsx`.  
*Important: Use this new codebook for all analysis (not the old taxonomy sheets, where several codes differed).*

---

## 1. Summary of Full Coding Rules

| Question(s) | R Short Name(s) | Scale / Type | Coding Rule | Missing (`NA`) Handling |
|---|---|---|---|---|
| **P1 / M1** | `p1_c`, `m1_c` | Ordinal category | `1` = `< 18`, `2` = `18–25`, `3` = `26–40`, `4` = `41–60`, `5` = `61+` *(categories, not exact ages)* | Blank = `NA` |
| **P2 / M2** | `p2_c`, `m2_c` | Nominal | `1` = Male, `2` = Female, `3` = Other, `4` = Prefer not to say | Blank = `NA` |
| **P3 / M3** | `p3_c`, `m3_c` | Ordinal | `1` = Less often, `2` = 1–2 days/week, `3` = 3–6 days/week, `4` = Daily | Blank = `NA` |
| **M4** | `m4_c` | Ordinal | Riding experience: `1` = `< 1 year`, `2` = `1–3 years`, `3` = `4–7 years`, `4` = `8+ years` | Blank = `NA` |
| **P4 / M5** | `p4_c`, `m5_c` | Ordinal (0–4) | 30-day exposure/use: `0` = Never, `1` = 1–2 times, `2` = 3–5, `3` = 6–10, `4` = `> 10` *(M5 has observed 0–2)* | Blank = `NA` |
| **P5** | `p5_c` | Binary (0/1) | 6-month near collision/contact: `0` = No, `1` = Yes *(combines near collision & contact)* | Blank, `Cannot remember` = `NA` |
| **P6 / M18** | `p6_c`, `m18_c` | Ordinal (1–4) | Total width: `1` = `< 1.5 m`, `2` = `1.5–1.9 m`, `3` = `2.0–2.9 m`, `4` = `>= 3.0 m` | Blank, `Not measured` = `NA` |
| **P7 / M19** | `p7_c`, `m19_c` | Ordinal (1–4) | Clear width: `1` = `< 0.9 m`, `2` = `0.9–1.4 m`, `3` = `1.5–1.9 m`, `4` = `>= 2.0 m` | Blank = `NA` |
| **P9 / M21** | `p9_c`, `m21_c` | Nominal/Ordinal | Entry ease: `1` = Difficult/no direct opening, `2` = Easy at a few curb cuts/driveways, `3` = Easy at many openings/open edges, `4` = Other | Blank = `NA` |
| **P10 / M22** | `p10_c`, `m22_c` | Nominal (0–4) | Physical deterrent: `0` = None, `1` = Bollards/posts, `2` = Railing/guard, `3` = Raised separator/curb, `4` = Other *(types, not a ranking)* | Blank = `NA` |
| **P11 / M23** | `p11_c`, `m23_c` | Ordinal (1–4) | Pedestrian crowding: `1` = Low, `2` = Moderate, `3` = High, `4` = Very high | Blank = `NA` |
| **P12–P13, P15–P18, P21–P23(noise), P28–P29; M9–M17, M31–M32** | `*_c` | Likert (1–5) | `1` = Strongly disagree, `2` = Disagree, `3` = Neutral, `4` = Agree, `5` = Strongly agree | Blank = `NA` |
| **P14 (Col O) & Rider Col Y** | `p14_unverified`, `m_em_unverified` | Held / Uncoded | Kept raw; **excluded from coding & analysis** until verified | Held out |
| **P19 / M7** | `p19_c`, `m7_c` | Ordinal (1–5) | Recalled speed: `1` = `< 5 km/h`, `2` = `5–10`, `3` = `11–15`, `4` = `16–20`, `5` = `> 20 km/h` | Blank, `Do not know` / `not applicable` = `NA` |
| **P20 / M8** | `p20_c`, `m8_c` | Ordinal (1–5) | Recalled clearance: `1` = `< 0.5 m`, `2` = `0.5–0.9 m`, `3` = `1.0–1.4 m`, `4` = `1.5–1.9 m`, `5` = `>= 2.0 m` | Blank, `Do not know` / `not applicable` = `NA` |
| **P emotions & M emotions** | `p_em_*_c`, `m_em_*_c` | Ordinal (0–4) | `0` = Not at all, `1` = Slightly, `2` = Moderately, `3` = Very, `4` = Extremely | Blank = `NA` |
| **P24 / M27** | `p24_c`, `m27_c` | Ordinal (0–3) | 6-month arguments: `0` = Never, `1` = Once, `2` = 2–3 times, `3` = 4+ times | Blank = `NA` |
| **M6** | `m6_c` | Nominal (0–7) | Reason for riding on footpath: `0` = Never used, `1` = Congestion, `2` = Shortcut/time saving, `3` = Access to parking/destination, `4` = Poor/blocked road condition, `5` = Following other riders, `6` = Weak/no enforcement, `7` = Other | Blank = `NA` |
| **P8, P23_reaction, P25, P26, P27; M20, M26, M28, M29, M30** | `*_1` … `*_8` | Multiple choice (0/1 per option) | One binary column per option (`1` = selected, `0` = not selected within a valid response) | Blank or invalid response = `NA` across all option columns |

**Analysis guardrails:**
- Do **not** treat ordinal category codes (`1–5`) as measured metres or km/h.
- Do **not** sum attitudes and emotions into a single combined "mental envelope score."

---

## 2. Explanation: Difference Between a Missing Value (`NA`) and a Real Zero (`0`)

A **real zero (`0`)** is a **valid, substantive answer** given by a respondent (or observed at the survey location) that means *absence or zero level of the phenomenon*. Because it is a real observation, it **belongs in the denominator (`Valid n`)** when calculating percentages or summary statistics. Examples in this codebook include:
- **Emotions (`0` = "Not at all"):** The respondent answered the question and explicitly reported feeling no fear, anger, or anxiety.
- **Exposure / Arguments (`0` = "Never"):** The respondent reported zero encounters, zero footpath rides, or zero arguments in the reference period.
- **Near collision (`0` = "No"):** The respondent explicitly stated they did not experience a near collision or physical contact.
- **Physical deterrent (`0` = "None"):** There is genuinely no physical barrier preventing motorcycle entry.
- **Multiple-choice option (`0` = not selected):** The respondent gave a valid answer to the question (selecting at least one valid option), and simply did not choose this specific option.

A **missing value (`NA` / blank)** means we **do not know** the true answer—either because the respondent skipped the question (blank cell) or chose an uncertainty/non-measurement option (`"Do not know"`, `"Do not know/not applicable"`, `"Not measured"`, `"Cannot remember"`). Missing values must **never** be replaced with `0` and must **always be excluded from the valid denominator**. Replacing missing answers with `0` would artificially inflate the `"Not at all"`, `"Never"`, or `"None"` percentages and bias every table and statistical test.
