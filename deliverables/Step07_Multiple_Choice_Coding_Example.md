# Step 7: Coding Questions with Multiple Answers (Example & Percentage Calculation)

---

## 1. Four-Row Made-Up Coding Example (`P23` — Pedestrian Immediate Reactions)

Suppose four made-up pedestrians answer *"What did you do in the most recent close encounter? (multiple)"*. Each possible option receives its own separate `0/1` column (matching `Multi_options` column IDs):

| ID | Raw Answer | `p23_reaction_2` (Moved aside) | `p23_reaction_3` (Stopped) | `p23_reaction_4` (Stepped onto road) |
|---|---|---:|---:|---:|
| P01 | Moved aside, Stopped | 1 | 1 | 0 |
| P02 | Stopped | 0 | 1 | 0 |
| P03 | Stepped onto roadway/unsafe edge | 0 | 0 | 1 |
| P04 | *(blank)* | *(blank / NA)* | *(blank / NA)* | *(blank / NA)* |

### Coding Rules Shown Above
- **`1`** = the respondent selected this option.
- **`0`** = the respondent gave a valid answer to the question, and did **not** select this option.
- **Blank (`NA`)** = the respondent left the entire question blank (`P04`). All option columns stay blank (`NA`)—never `0`.

---

## 2. How Each Percentage Is Calculated

For any multiple-choice option:

$$\text{Percent} = \frac{\text{Count of } 1\text{s for that option}}{\text{Number of respondents with a valid answer to the question}} \times 100\%$$

In the four-row example above:
- **Valid denominator (`n`) = 3** (respondents `P01`, `P02`, and `P03`; `P04` is blank and excluded).
- **Moved aside (`p23_reaction_2`):** `1 / 3 = 33.3%`
- **Stopped (`p23_reaction_3`):** `2 / 3 = 66.7%`
- **Stepped onto roadway/unsafe edge (`p23_reaction_4`):** `1 / 3 = 33.3%`

Notice that `33.3% + 66.7% + 33.3% = 133.3%`. **Percentages can sum to more than 100%** because a single respondent (`P01`) can select more than one reaction.

---

## 3. Common Multiple-Choice Errors Avoided in This Study

1. **Commas inside a single option label:** The priority measure *"Removal/management of hawkers, parking and obstacles to preserve clear walking width"* contains an internal comma. The R script (`cleanmulti()`) temporarily protects `"hawkers, parking"` before splitting on commas so it is coded as **one** option (`p27_4` / `m30_4`), not split into two broken pieces.
2. **Contradictory `"None"` + another obstacle (`P8`, `M20`):** Selecting `"None"` alongside an actual obstacle is flagged as invalid and treated as missing (`NA`) in obstacle analysis.
3. **More than 3 priority measures (`P27`, `M30`):** Respondents who chose > 3 measures are flagged (`priority_ok = FALSE`) rather than silently trimmed to 3, and reported in both the main table (`<= 3` choices) and an all-answer sensitivity table.
4. **Never collapse a multi-select list into a single average:** Never combine three selections into one arbitrary number or treat the number of checked boxes as a measure of strength of support.
