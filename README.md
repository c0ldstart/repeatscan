# repeatscan

**Find the questions that keep coming back, and revise what matters most.**

repeatscan is an AI skill for students. Upload past exam papers for any subject, and it finds the concepts that repeat across years, ranks them by how likely they are to appear again, and produces a practice paper built around them, with answers.

## What you get

1. **A ranked revision list.** Each topic shows the years it appeared, the marks it carried, and whether it showed up in the most recent paper.
2. **A practice paper.** It follows the format of your uploaded papers: the same sections, marks, and time limit, with fresh wording.
3. **Answers.** Placed after the practice paper, so you can attempt it first.

## How it works

1. Upload two or more past papers, with answer keys if you have them.
2. repeatscan reads each paper and groups questions that test the same concept, even when the wording differs.
3. It scores each group by how often it appears, how many marks it carries, and whether it appeared recently.
4. It writes your revision list, practice paper, and answers.

## What it will not do

- **It does not guarantee what will be on your exam.** It shows what has been asked before. Treat the ranking as guidance, not a promise.
- **It does not invent a syllabus.** It only reports patterns found in the papers you upload.
- **It will not reproduce full copyrighted papers.** It refers to questions by year and number.

## Getting good results

- Upload at least three years of papers for the same subject and board. Two years is weak evidence, and repeatscan will say so.
- Upload the most recent papers you have, since recency is part of the ranking.
- Keep papers from different boards separate. repeatscan groups them by board before comparing.

## Repository layout

```
repeatscan/
├── SKILL.md                      # the instructions the AI follows
├── README.md                     # this file
├── reference/
│   ├── scoring.md                # detailed ranking rules
│   └── board-formats.md          # handling different paper layouts
├── examples/
│   ├── sample-output.md          # full worked example
│   └── weak-evidence-output.md   # example with only two years
└── test/
    ├── evaluation-checklist.md   # how to test predictions against real papers
    └── prediction-log.md         # template for recording each test run
```

## Testing it

Hold out the most recent year of papers, run repeatscan on the earlier years, and check how many of its top predictions appeared in the held-out year. The steps are in `test/evaluation-checklist.md`, and each run is recorded in `test/prediction-log.md`.

## Status

Early version. The scoring rules and guardrails are untested on real papers. Test results will be published here once they exist.