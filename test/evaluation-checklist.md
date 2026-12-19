# repeatscan: evaluation checklist

Use this checklist to test whether repeatscan's predictions hold up against real papers. Run it on papers you have permission to use.

## Before you start

- [ ] You have the permission needed to use the papers, and you will not publish them.
- [ ] You have at least four years of papers for the subject. Hold out the most recent year for testing.
- [ ] You have written down the board, subject, and level for each paper.

## Setup: the held-out test

1. Run repeatscan on the earlier years only (the first N-1 years).
2. Save the output as `predictions-<subject>.md`.
3. Do not look at the held-out year until predictions are saved.

## Scoring the prediction

Once you have the held-out year's paper:

- [ ] List every question in the held-out paper, and tag each with its concept group.
- [ ] For each of repeatscan's top five predictions, mark whether the concept appeared in the held-out year (yes or no).
- [ ] Count the held-out questions whose concept was in repeatscan's full ranked list, not just the top five.
- [ ] Record the marks covered by predicted concepts, as a share of total marks in the held-out paper.

## Metrics to record

| Metric | Result |
|---|---|
| Top-5 hit rate (predicted concepts that appeared) | |
| Coverage (held-out questions whose concept was in the ranked list) | |
| Marks coverage (share of held-out marks covered) | |
| Number of predictions that were clearly wrong | |

## What counts as a hit

A prediction is a hit if the same concept appears in the held-out year, even when the wording and numbers differ. Do not count a match on topic area alone. For example, "electricity" is too broad; "Ohm's law in a series circuit" is specific enough.

## Warning signs to check

- [ ] Did the skill rank something high mainly because it had many marks in one old year? If yes, the recency and frequency weights may need adjusting.
- [ ] Did the skill miss a concept that appeared in the held-out paper but only once in earlier years? If yes, the frequency threshold may be too strict.
- [ ] Did the practice paper copy wording from the source papers? If yes, the "write fresh wording" rule needs stronger emphasis in SKILL.md.
- [ ] Did the output state a prediction as certain anywhere? If yes, the guardrails need tightening.

## After the test

- [ ] Write one paragraph on what the results suggest.
- [ ] Change at most two rules in SKILL.md or scoring.md, and record each change in `prediction-log.md`.
- [ ] Repeat the test on a different subject before trusting the changes.