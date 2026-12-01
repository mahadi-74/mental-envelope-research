# Steps 8 & 9: R / RStudio Setup and Mandatory Coding Checkpoint

---

## Privacy Setup Checklist (Do This First)

Your supervisor requires keeping timestamps and individual survey answers private:

1. **`.gitignore` is created** in this folder (`d:\projects\mental envelope reasarch\.gitignore`) listing:
   ```gitignore
   *.xlsx
   *.csv
   ```
   *(If you also create `Documents\Mental_Envelope_Research` as suggested in Step 8, copy `.gitignore` into that folder BEFORE placing `Mental_Envelope_Excel.xlsx` there.)*
2. **Disable Agent Gitignore Access in Antigravity Settings:**
   - Open **Antigravity Settings** (left sidebar → **Settings**).
   - Locate **Agent Gitignore Access** (under Agent / File Access settings) and turn it **OFF** so the built-in AI agent cannot read gitignored `.xlsx` or `.csv` files.
3. **Do not attach raw `.xlsx` or `.csv` files into chat prompts** in future sessions, as uploading them sends timestamps and individual respondent rows directly into the conversation.

---

## Step 8: Install R and RStudio on Windows

*(Checked on this computer: R and RStudio are not currently installed.)*

1. **Install R first:**
   - Download from <https://cran.r-project.org/bin/windows/base/> → **Download R for Windows** → run the installer with default settings.
2. **Install RStudio Desktop (free):**
   - Download from <https://posit.co/download/rstudio-desktop/> → run the Windows installer.
3. **Prepare your folder:**
   - Place `Mental_Envelope_Excel.xlsx`, `Mental_Envelope_Analysis.R`, the Questionnaire PDF, and the Instructions PDF in your project folder (do **not** rename `Mental_Envelope_Excel.xlsx` or `Mental_Envelope_Analysis.R`, and close Excel before running R).
   - Do **not** open the `.tex` file in RStudio for analysis.
4. **Verify R and install required packages in the RStudio Console:**
   ```r
   1 + 1
   R.version.string
   install.packages(c("readxl", "openxlsx"), repos = "https://cloud.r-project.org")
   ```
   *(If prompted to install from source, choose **No** to use the Windows binary.)*
5. **Open the script and verify working directory:**
   - In RStudio: **File → Open File → `Mental_Envelope_Analysis.R`**
   - Click **Session → Set Working Directory → To Source File Location**
   - Run in the Console:
     ```r
     getwd()
     list.files()
     file.exists("Mental_Envelope_Excel.xlsx")
     ```
   - Confirm the final line prints `TRUE`.
   - **Deliverable for Step 8:** Take a screenshot showing `R.version.string`, your folder output, and `TRUE`.

---

## Step 9: Run Only the Coding and Checking Part (STOP HERE FOR SUPERVISOR REVIEW)

1. Verify the first two lines of `Mental_Envelope_Analysis.R` are:
   ```r
   RUN_ANALYSIS <- FALSE
   INCLUDE_UNDER18 <- FALSE
   ```
   *(Do **not** change either line until your supervisor reviews Step 9 and confirms under-18 consent.)*
2. Click **Source** (top-right of the RStudio script editor) and wait for the console message:
   > `Coding complete. Send All_answers_and_codes.xlsx and Data_checks.csv to the supervisor. Analysis not run.`
3. Open the newly created `Results/` folder and verify:
   - `Results/All_answers_and_codes.xlsx` (sheets: `Pedestrians` = 250 rows, `Riders` = 150 rows, `Checks`)
   - `Results/Data_checks.csv`
4. **Manual Verification Sample (10 Pedestrians + 10 Riders):**
   - Select 10 rows from `Pedestrians` and 10 rows from `Riders`—intentionally including rows with **missing answers**, **multiple-choice answers**, **under-18 / ineligible flags**, and **recoded typos** (`Ex-tremely`, `Bol-lards/posts`, etc.).
   - Check `p19_c`, `p20_c`, `m7_c`, `m8_c`, and at least two emotion columns (`p_em_*_c`, `m_em_*_c`) against `Codebook`.
   - Confirm that **every blank answer stays blank (`NA`) and never becomes `0`**, while `"Not at all"`, `"Never"`, `"No"`, and `"None"` properly become `0`.
   - Confirm all raw columns remain unchanged alongside the new `*_c` and `*_1..*_8` columns.
5. **Send to Supervisor and STOP before Step 10:**
   - Send: `All_answers_and_codes.xlsx`, `Data_checks.csv`, your 10+10 checked record summary, and your short note on unresolved issues (under-18 consent, missing site IDs, `p14_unverified`, `m_em_unverified`, and any unexpected codes flagged in `Data_checks.csv`).
   - **Only after supervisor approval**, change `RUN_ANALYSIS <- TRUE` (and update `INCLUDE_UNDER18` only if instructed) and click **Source** again to generate all 28 tables + `Figure_attitudes.png` for Steps 10–15.
