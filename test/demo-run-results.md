# repeatscan: demo run results

**Subject:** Physics (fake DemoBoard papers)
**Input years:** 2021, 2022, 2023
**Held-out year:** 2024 (not shown to the procedure)
**Run by:** the assistant, following SKILL.md and reference/scoring.md by hand
**Important limit:** this was not a clean run in a fresh agent session. The same agent that wrote the demo papers did the analysis, so it is a rule check, not an independent test.

---

## Groups found (inputs only)

| Group | 2021 | 2022 | 2023 | Years | Marks | Latest year |
|---|---|---|---|---|---|---|
| Ohm's law and series circuits | Q2, Q5 | Q5 | Q5 | 3/3 | 17 | yes |
| Motion under gravity (time and height) | Q4 | Q4 | Q4 | 3/3 | 15 | yes |
| Newton's second law (F = ma) | Q3, Q6 | Q3 | Q3 | 3/3 | 11 | yes |
| Ray diagrams (refraction, lenses, mirrors) | none | Q6 | Q6 | 2/3 | 10 | yes |

## Scores (formula from reference/scoring.md)

Score = 0.4 × frequency + 0.3 × marks (relative to max 17) + 0.3 × recency.

| Rank | Group | Score |
|---|---|---|
| 1 | Ohm's law and series circuits | 1.00 |
| 2 | Motion under gravity | 0.96 |
| 3 | Newton's second law | 0.89 |
| 4 | Ray diagrams | 0.74 |

## Held-out check (2024)

| 2024 question | Matched group | Hit? |
|---|---|---|
| Q1 Newton's second law in words | F = ma | yes |
| Q2 acceleration from 16 N and 4 kg | F = ma | yes |
| Q3 define resistance | Ohm's law group (borderline) | yes, but a judgment call |
| Q4 vertical throw, maximum height | Motion under gravity | yes |
| Q5 series resistors, current | Ohm's law group | yes |
| Q6 convex lens ray diagram | Ray diagrams | yes |

**Results**
- Ranked groups that appeared in 2024: 4 of 4.
- Held-out questions matched to a ranked group: 6 of 6. Excluding the borderline Q3: 5 of 6.
- Marks covered: 21 of 21 (or 19 of 21 without Q3).

## Problems found

1. **Test data error:** every demo paper header says "Total: 40 marks", but the questions sum to 21. The marks calculations above use the question marks (21). The headers should be fixed before reusing these papers.
2. **Too few groups:** only four groups were found, so the "top 5" test was not really tested. Real papers will produce more groups, and the test will be harder.
3. **Borderline grouping:** "define resistance" was put into the Ohm's law group. The rules don't say how to handle definitions that sit near a group. Add a rule.
4. **Easy papers:** the demo questions repeat their concepts closely. Real papers vary wording more, which will test the grouping step much harder.

## Changes made after this run

- `reference/scoring.md`: added the definition and recall rule (related vocabulary counts at half weight and is flagged as borderline), the printed-total mismatch rule, and confidence labels.
- `reference/grouping.md`: new file with the "same concept" test, cases that belong together or stay apart, and how to handle borderline questions.
- `SKILL.md`: added a verification checklist as step 8.
- Demo papers: the total marks headers now say 21.

Under the new definition rule, 2024 Q3 ("Define resistance") counts at half weight and is flagged as borderline, so the held-out result should be read as 5 of 6 clear matches plus one borderline.

## What this does and does not show

It shows the scoring and matching rules work on clean, simple input, and that the ranking put the concepts that repeated in every year at the top. It does not show accuracy on real papers. The next real test should use papers from a clean session with a different agent, and real papers with messier wording.