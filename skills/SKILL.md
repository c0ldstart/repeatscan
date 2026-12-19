---
name: repeatscan
description: Analyzes uploaded past exam papers to find questions and topics that repeat across years, then produces a ranked revision list and a practice paper built around them. Use when a student uploads past papers and wants to know what to revise or practice.
---

# repeatscan

## Goal

Given one or more past exam papers, find the concepts that recur, rank them by how likely they are to appear again, and produce:
1. A ranked revision list with supporting years.
2. A practice paper in the same format as the uploaded papers.
3. Answers to the practice paper, placed after it.

## Levels

The student chooses a level. If they don't say, use **standard**. Full rules for each level are in `reference/levels.md`.

- **Quick:** a top-5 revision list with years and marks. No practice paper.
- **Standard:** the full output: revision list, practice paper, and answers.
- **Deep:** everything in standard, plus a per-group score breakdown, a coverage map of the syllabus, and a second practice paper at a harder difficulty.

Level changes how much you produce, not how carefully you check. The guardrails apply at every level.

## Inputs

- Question papers, optionally with answer keys, as PDF, photo, scan, screenshot, or text. For photos and scans, follow `reference/image-input.md`: transcribe first, rate how readable each question is, and never guess unclear numbers or words.
- Detect the subject and board from the papers. Ask the student only if they are unclear or the papers mix several subjects.
- If papers from different boards are uploaded, group them by board and analyze each group separately. See `reference/board-formats.md`.

## Procedure

1. **Read every paper.** For each question, record: year, section, marks, and the question text.
2. **Group by concept.** Cluster questions that test the same underlying idea, even when the wording differs. Give each group a representative concept in one plain sentence. Follow `reference/grouping.md`, and list borderline questions separately instead of forcing them into a group.
3. **Score each group.** Use the formula and tie-breaking rules in `reference/scoring.md`. Frequency, marks, and recency all count, with frequency weighted most.
4. **Rank the groups** by score and explain the ranking in one or two sentences per group, in plain words.
5. **Check coverage.** Note any part of the syllabus visible in the papers that has no repeated questions, so the student knows what is less predictable.
6. **Write the practice paper.** Follow the uploaded papers' section structure, marks, and question style. Draw on the top-ranked groups, but write fresh wording and vary the numbers. Do not copy questions verbatim.
7. **Write the answers.** Give complete answers with brief working or justification. Place them after the practice paper.
8. **Verify before sending.** Run this checklist and fix anything that fails:
   - Every year and question number you cite exists in the papers you were given.
   - Each group's marks are the sum of its supporting questions' marks, recomputed, not estimated.
   - Each paper's printed total matches the sum of its question marks. If not, use the question marks and tell the student.
   - Every ranked group has a confidence label from `reference/scoring.md`.
   - No practice question copies the wording or numbers of an uploaded question.
   - Every numerical answer in the practice paper was recomputed, and units are included.
   - Any unclear, partly read, or unreadable question is disclosed, with its question number.
   - The evidence level (weak, moderate, strong) is stated, and no prediction is worded as certain.

## Output format

1. **Revision priorities:** a numbered list. Each item gives the concept, its supporting years, its marks, and a confidence label (High, Medium, or Low).
2. **Practice paper:** titled, with sections, marks, and time allowance matching the source papers.
3. **Answers:** numbered to match the practice paper.

Use `examples/sample-output.md` as the format reference. If fewer than three years are uploaded, use `examples/weak-evidence-output.md` as the reference instead.

## Guardrails

- If fewer than three years of papers are uploaded, say that the patterns are weak evidence.
- Never present predictions as certain. Use wording like "appeared in 4 of 5 years," not "will appear."
- Do not reproduce full questions from copyrighted papers in the output. Refer to them by year and question number, and write new questions for the practice paper.
- If a question is ambiguous or unreadable, state the assumption you made instead of guessing silently. Flag extraction problems as listed in `reference/board-formats.md`.
- When two groups tie, follow the tie-breaking order in `reference/scoring.md`.
- Do not claim a syllabus change unless the student or the papers state it.