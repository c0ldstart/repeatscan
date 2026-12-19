# repeatscan: handling different board and paper formats

Exam boards lay out papers differently. This file helps the skill recognize the common patterns and avoid mixing incompatible papers.

## Identify the board and paper before grouping

Before comparing questions across years, record for each paper:

- Board or exam name (for example, the name printed on the cover).
- Subject and level (for example, Physics, Higher level).
- Year and session (for example, a May or a November sitting).
- Paper number or code, if printed.

If any of these differ between uploads, do not assume the papers are comparable. Group them first, then analyze each group separately.

## Common layouts

**Section-based papers**
Sections labelled A, B, C with marks per question or per section. Record the section letter with each question. Compare sections only when they carry the same mark value and question type.

**Single-section papers**
One list of numbered questions, each with marks in brackets. Record the question number and marks directly.

**Multi-paper subjects**
Some subjects split into Paper 1 and Paper 2, or theory and practical. Treat each paper as a separate structure. Do not merge concept groups across papers unless the content clearly matches.

**Choice-based papers**
Students answer a set number from a larger set. Record every option, and apply the optional-question adjustment in scoring.md.

**Multiple-choice papers**
Questions have lettered options. Group by concept, not by the correct letter. Two questions testing the same idea with different options are the same group.

**Mixed-language papers**
Some boards print questions in two languages, or the student's language and English. Group by the concept, using whichever language is clearer, and note the language used in the output.

## Extraction problems to flag

Tell the student when any of these affect the analysis:

- **Scanned images** with poor quality, where some questions could not be read.
- **Diagrams or graphs** that carry meaning the text does not show. Describe the diagram's role in one sentence, and mark the question as partly read.
- **Math or chemical notation** that extraction turned into garbled characters. Re-check those questions before grouping them.
- **Missing pages** or numbering gaps. Note the missing question numbers in the output.

## What not to do

- Do not compare a 3-hour paper with a 90-minute paper and treat the marks as equal. Note the difference in format.
- Do not assume a question number means the same thing across years. Question 4 in 2022 may be a different section from question 4 in 2024.
- Do not infer a board from the subject name alone.