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

## Inputs

- Question papers, optionally with answer keys, as PDF, image, or text.
- Detect the subject and board from the papers. Ask the student only if they are unclear or the papers mix several subjects.
- If papers from different boards are uploaded, group them by board and analyze each group separately.

## Procedure

1. **Read every paper.** For each question, record: year, section, marks, and the question text.
2. **Group by concept.** Cluster questions that test the same underlying idea, even when the wording differs. Note the group's representative concept in one plain sentence.
3. **Score each group.**
   - Frequency: how many years the concept appears.
   - Marks: total marks the concept has carried.
   - Recency: whether it appeared in the most recent year.
   - Weight recency and marks above raw frequency when they conflict.
4. **Rank the groups** by score and explain the ranking in one or two sentences per group.
5. **Check coverage.** Note any part of the syllabus visible in the papers that has no repeated questions, so the student knows what is less predictable.
6. **Write the practice paper.** Follow the uploaded papers' section structure, marks, and question style. Draw on the top-ranked groups, but write fresh wording and vary the numbers. Do not copy questions verbatim.
7. **Write the answers.** Give complete answers with brief working or justification. Place them after the practice paper.

## Output format

1. **Revision priorities**: a numbered list, each item with the concept, its supporting years, and its marks.
2. **Practice paper**: titled, with sections, marks, and time allowance matching the source papers.
3. **Answers**: numbered to match the practice paper.

## Guardrails

- If fewer than three years of papers are uploaded, say that the patterns are weak evidence.
- Never present predictions as certain. Use wording like "appeared in 4 of 5 years," not "will appear."
- Do not reproduce full questions from copyrighted papers in the output. Refer to them by year and question number, and write new questions for the practice paper.
- If a question is ambiguous or unreadable, state the assumption you made instead of guessing silently.
- When two groups tie, prefer the one with more marks.

## Example

See `examples/sample-output.md` for one worked example of the expected output format.