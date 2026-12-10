# stat184-groupname

**Project:** How Much Does Lateral Rectus Recession Correct V-Pattern Exotropia?
**Group members:** Zumannah Nafis 

## Question
How many prism diopters does primary-gaze exotropia decrease at last follow-up
for each millimeter of lateral rectus recession, and does this hold after
accounting for the size of the deviation before surgery and for age group
(child vs. adult)?

## Data source
- *Surgical Dosing for V-Pattern Exotropia* (55 patients, 135 columns), Zenodo,
  https://doi.org/10.5281/zenodo.15678859. License: CC BY 4.0 (credit the
  authors). The file has no personal details.
- Related paper: Yehezkeli V, Parunakian E, Suh SY, Meng Q, Demer JL. Surgical
  Dosing for V-Pattern Exotropia. *Am J Ophthalmol* 2025;280:64-70.
  https://doi.org/10.1016/j.ajo.2025.08.014
- Original file kept unchanged in `data/raw/`.

## Plan
1. Question: slope of correction per mm of recession, with and without
   adjusting for starting deviation; children vs. adults.
2. Data: the single Zenodo file; join a small diagnosis-label lookup table.
3.  Graphics: histogram, scatterplot, boxplot, and a narrative scatterplot of
   starting deviation vs. recession.

## Files
- `report.qmd`, `report.html`, `report.docx`: the report
- `references.bib`: references
- `R/functions.R`: our functions
- `data/raw/`: original data
- `ai-logs/`: AI use logs

## AI use
See [ai-logs](ai-logs/). Code adapted from other sources: none.
