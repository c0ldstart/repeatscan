
# RepeatScan Evaluation Checklist

## Objective

Evaluate whether RepeatScan identifies recurring examination concepts accurately and whether its rankings are useful on unseen examination papers.

## 1. Dataset preparation

- [ ] Collect at least four years of papers for the same subject and board.
- [ ] Confirm that the papers belong to comparable examination formats.
- [ ] Record examination years.
- [ ] Record maximum marks and question-level marks.
- [ ] Identify missing pages and unreadable questions.
- [ ] Keep answer keys separate from question extraction.
- [ ] Record any known syllabus changes.

Do not combine unrelated examination boards.

## 2. Prevent data leakage

Use the latest year as the held-out examination.

For example:

- Training papers: 2021, 2022, 2023.
- Held-out paper: 2024.

Run RepeatScan using only the training papers.

Do not show the held-out paper to the model before predictions are recorded.

## 3. Record predictions

Before opening the held-out paper:

- [ ] Save the complete ranked list.
- [ ] Save the top 5 concepts.
- [ ] Save the top 10 concepts.
- [ ] Save all supporting evidence.
- [ ] Save scores and confidence labels.
- [ ] Record the model and evaluation date.

Never edit predictions after seeing the held-out paper.

## 4. Evaluate the results

Compare predicted concepts against the held-out examination.

Measure:

### Precision@5

Number of correct concepts among the top 5 predictions divided by 5.

### Recall@5

Number of correctly predicted held-out concepts among the top 5 divided by all identified concepts in the held-out paper.

### Precision@10

Number of correct concepts among the top 10 predictions divided by 10.

### Ranking quality

Check whether higher-ranked concepts actually performed better than lower-ranked concepts.

### Extraction accuracy

Manually compare extracted questions, question numbers, and marks against the original papers.

### Grouping accuracy

Review whether questions testing the same concept were grouped correctly.

## 5. Human verification

A reviewer should independently verify:

- [ ] Question extraction.
- [ ] Concept grouping.
- [ ] Marks calculations.
- [ ] Score calculations.
- [ ] Held-out matching.
- [ ] Confidence labels.
- [ ] Practice question originality.

Document disagreements rather than silently changing results.

## 6. Repeat across multiple years

Perform multiple rolling evaluations when enough papers are available.

Example:

| Run | Training years | Held-out year |
|---|---|---|
| 1 | 2021–2023 | 2024 |
| 2 | 2021–2024 | 2025 |
| 3 | 2021–2025 | 2026 |

Do not claim general accuracy from a single held-out paper.

## 7. Publish results

Report:

- Subject and examination board.
- Number of papers.
- Years evaluated.
- Model used.
- Precision@5.
- Precision@10.
- Recall@5.
- Extraction accuracy.
- Grouping accuracy.
- Known limitations.

Keep synthetic demonstrations separate from real-world evaluation.

## 8. Completion criteria

An evaluation is complete only when:

- Predictions were recorded before examining the held-out paper.
- Results were independently checked.
- Metrics were calculated.
- Limitations were documented.
- The original evaluation data can be reviewed.
