
# RepeatScan: Scoring Methodology

This document defines how recurring concepts are scored, ranked, and assigned confidence labels.

## 1. Definitions

- **Concept group:** Questions testing the same underlying concept.
- **Appearance:** A concept appearing in one examination year.
- **Frequency:** Number of distinct years containing the concept.
- **Latest year:** The most recent examination year uploaded.

A concept appearing multiple times in the same year counts as one appearance for frequency.

All supporting questions must still be recorded.

## 2. Score Components

Each concept receives three normalized values between 0 and 1.

### Frequency (F)

Number of distinct years in which the concept appeared divided by the total number of uploaded years.

Formula:

F = distinct appearance years / total uploaded years

### Marks (M)

First calculate the proportion of each paper's available marks contributed by the concept.

For each year:

Year contribution = concept marks / paper's total available marks

For a concept appearing across multiple years, sum its yearly contributions.

Then normalize:

M = concept contribution total / highest concept contribution total

This avoids giving an automatic advantage to papers with larger printed totals.

Use the sum of actual question marks when the printed total is inconsistent, and disclose the discrepancy.

### Recency (R)

- 1.0: Appeared in the latest uploaded year.
- 0.5: Appeared in the year immediately before the latest, but not the latest.
- 0.0: Did not appear in either of those years.

For papers with missing years, use chronological examination order and disclose the gap.

## 3. Combined Score

Use:

score = 0.4 × F + 0.3 × M + 0.3 × R

Frequency receives the highest weight.

Marks and recency receive equal weights.

The score is a ranking index, not a probability of appearing in a future examination.

## 4. Tie-breaking

When two concepts have equal scores, apply:

1. Higher normalized marks contribution.
2. Appearance in the latest year.
3. Higher frequency.
4. Alphabetical order by concept name.

## 5. Special Cases

### Multiple sub-parts

If different sub-parts test different concepts, allocate their marks separately.

### Optional questions

If a question is optional, record its optional status and apply half weight to its marks contribution.

Do not count optional questions as compulsory coverage.

### Related but borderline questions

A related question may be included with half-weight marks contribution.

Flag it as a borderline match.

### Definitions and recall

Count a definition fully only when it directly tests the core concept.

Related vocabulary questions should be treated as borderline matches.

### Inconsistent printed totals

Use the sum of extracted question marks and disclose the mismatch.

### Answer keys

Do not create concept groups from answer keys alone.

Use them to verify existing questions and answers.

### Syllabus changes

If a concept was removed through a documented syllabus change, reduce its score by half.

Only apply this adjustment when the change is explicitly supported.

## 6. Confidence Labels

Confidence describes the strength of available historical evidence.

It does not represent the probability of a future question.

Apply the following rules in order.

### Low

Assign Low when:

- Fewer than three examination years were uploaded.
- The concept appeared in only one year.
- The concept depends on substantially unreadable questions.
- The resulting score is below 0.50.

### High

Assign High only when all conditions are met:

- The concept appeared in at least three distinct years.
- It appeared in the latest uploaded year.
- Its score is greater than or equal to 0.80.

### Medium

Assign Medium when:

- The score is greater than or equal to 0.50 but does not qualify for High; or
- The concept appeared in exactly two years.

### Confidence downgrade

After assigning the base label:

- A borderline match lowers confidence by one level.
- A partly readable supporting question lowers confidence by one level.
- Multiple issues must not lower confidence below Low.

A label can never be higher than Low when fewer than three years were uploaded.

## 7. Explaining Results

Never report a score without explaining its evidence.

Example:

"Appeared in 4 of 5 examination years, contributed 18 marks across the papers, and appeared in the latest examination. This concept receives High confidence because the historical evidence is consistent."

Avoid language such as:

- Guaranteed question.
- Definitely appearing.
- Certain prediction.
- 90% chance of appearing.

Use evidence-based language instead.

## 8. Limitations

Historical repetition does not establish future examination probability.

Results depend on:

- Number of papers.
- Paper comparability.
- Extraction accuracy.
- Concept grouping quality.
- Changes in examination structure.
- Changes in syllabus.

Always disclose meaningful limitations.
