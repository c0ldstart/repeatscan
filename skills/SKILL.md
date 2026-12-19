
---
name: repeatscan
description: Analyzes uploaded past examination papers to identify recurring questions and concepts, rank revision priorities, and generate evidence-based practice papers with answers. Use when students upload previous exam papers and want to understand what to revise.
---

# RepeatScan

## Goal

Analyze past examination papers to identify recurring concepts, rank revision priorities, and generate a fresh practice paper.

Produce:

1. A ranked revision list with supporting evidence.
2. A practice paper following the uploaded papers' format.
3. Answers and explanations after the practice paper.

## Analysis Levels

Use standard if the student does not specify a level.

- **Quick:** Top 5 revision priorities, supporting years, and marks.
- **Standard:** Complete analysis, practice paper, and answers.
- **Deep:** Standard output plus detailed scoring breakdown, syllabus coverage, and a harder second practice paper.

All levels must follow the same accuracy and evidence requirements.

See `reference/levels.md`.

## Inputs

Accept:

- PDF examination papers.
- Scanned documents.
- Photographs and screenshots.
- Extracted question text.
- Optional answer keys.

Detect the subject, examination board, and years from the uploaded papers.

Ask for clarification only when essential information is missing.

Never combine papers from different examination boards into one ranking.

Follow:

- `reference/image-input.md`
- `reference/board-formats.md`

## Procedure

### 1. Extract questions

For every paper, record:

- Examination year.
- Subject and board.
- Section.
- Question number.
- Question text.
- Marks.
- Whether the question is compulsory or optional.
- Readability status.

Preserve the original question references.

### 2. Group related concepts

Group questions by the underlying concept they test, not just matching words.

Each group must have:

- A clear representative concept.
- Supporting question references.
- Supporting years.
- Marks.
- Any borderline matches.

Do not force unrelated questions into the same group.

See `reference/grouping.md`.

### 3. Calculate scores

Use the scoring methodology in `reference/scoring.md`.

Calculate:

- Frequency.
- Marks contribution.
- Recency.
- Combined score.
- Confidence label.

Show the reason behind every ranking.

Never invent missing marks or examination years.

### 4. Rank revision priorities

Sort groups by combined score.

Apply the documented tie-breaking rules.

For each group, explain:

- Why it ranked there.
- How frequently it appeared.
- How many marks it carried.
- Whether it appeared in the latest paper.
- Which original questions support the finding.

### 5. Check syllabus coverage

Identify syllabus areas visible in the uploaded papers that have little or no repetition.

Do not imply that an unobserved topic is unimportant.

Only claim syllabus changes when supported by the student or uploaded material.

### 6. Generate a practice paper

Follow the source papers':

- Section structure.
- Marks distribution.
- Question style.
- Difficulty.
- Time allowance.

Write new questions based on the recurring concepts.

Do not copy source questions verbatim or simply change a few words or numbers.

### 7. Generate answers

Place answers after the complete practice paper.

Include:

- Final answers.
- Working steps.
- Explanations.
- Units where applicable.

Recalculate numerical answers independently.

### 8. Verify the output

Before responding, verify:

- Every cited year exists.
- Every question reference exists.
- Marks are recalculated from the extracted questions.
- Optional questions are handled correctly.
- Confidence labels follow the scoring rules.
- No practice question reproduces an uploaded question.
- Numerical answers are checked.
- Unreadable questions are disclosed.
- Evidence limitations are explained.
- Predictions are never presented as guarantees.

## Output Format

### 1. Revision priorities

A ranked list containing:

- Concept.
- Supporting years.
- Original question references.
- Total marks.
- Confidence label.
- Short explanation.

### 2. Practice paper

Include title, sections, marks, and time allowance.

### 3. Answers

Provide numbered answers matching the practice paper.

### 4. Evidence limitations

Disclose missing years, unreadable questions, incomplete syllabus coverage, and other relevant limitations.

Use the examples in `examples/` as formatting references.

## Guardrails

- Fewer than three examination years means weak evidence.
- Never guarantee future examination questions.
- Use phrases such as "appeared in 4 of 5 years."
- Never silently guess unreadable content.
- Do not reproduce full copyrighted examination questions.
- Keep different boards separate.
- Do not invent syllabus changes.
- Explain confidence as evidence strength, not probability.
- If evidence is insufficient, say so clearly.
