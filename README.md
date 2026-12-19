# repeatscan

**Find the questions that keep coming back, and revise what matters most.**

repeatscan is an AI skill for students. Upload past exam papers for any subject, and it finds the concepts that repeat across years, ranks them by how likely they are to appear again, and produces a practice paper built around them, with answers.

## What you get

1. **A ranked revision list.** Each topic shows the years it appeared, the marks it carried, and whether it showed up in the most recent paper.
2. **A practice paper.** It follows the format of your uploaded papers: the same sections, marks, and time limit, with fresh wording.
3. **Answers.** Placed after the practice paper, so you can attempt it first.

## How it works

1. Upload two or more past papers, with answer keys if you have them. PDFs, photos, scans, and screenshots all work. For photos, keep the page flat and well lit, and send one page at a time. repeatscan will tell you which questions it could not read.
2. repeatscan reads each paper and groups questions that test the same concept, even when the wording differs.
3. It scores each group by how often it appears, how many marks it carries, and whether it appeared recently.
4. It writes your revision list, practice paper, and answers.

## Installation

repeatscan is a folder with `SKILL.md` at its top level. Install it in the AI you use.

### Claude Code

Install for all your projects:

```bash
git clone https://github.com/c0ldstart/repeatscan.git ~/.claude/skills/repeatscan
```

Or for a single project, run this from the project's folder:

```bash
mkdir -p .claude/skills
git clone https://github.com/c0ldstart/repeatscan.git .claude/skills/repeatscan
```

Start a new Claude Code session so it picks up the skill.

### Claude (claude.ai or the Claude app)

Claude's skill upload needs a zip with `SKILL.md` at the top level:

```bash
git clone https://github.com/c0ldstart/repeatscan.git
cd repeatscan
zip -r ../repeatscan.zip . -x ".git/*"
```

Then go to Settings, open Skills, and upload `repeatscan.zip`.

### Other AI tools

Many agent tools read the same folder-based skill format. Check that tool's documentation for where it looks for skills, then clone or copy the `repeatscan/` folder there.

### Check that it works

Upload two or three past papers and ask for a revision list. The output should follow `examples/sample-output.md`. If it doesn't, confirm that `SKILL.md` is at the top of the folder and that its frontmatter has `name: repeatscan`.

### Updating

For a Claude Code install, run `git pull` inside the `repeatscan` folder. For Claude, download and re-upload the zip after changes.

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
├── install.sh                    # installs into Claude Code and Codex skill folders
├── reference/
│   ├── scoring.md                # ranking rules and confidence labels
│   ├── grouping.md               # how to decide which questions are the same concept
│   ├── levels.md                 # quick, standard, and deep levels
│   ├── image-input.md            # reading papers sent as photos or scans
│   └── board-formats.md          # handling different paper layouts
├── examples/
│   ├── sample-output.md          # full worked example
│   └── weak-evidence-output.md   # example with only two years
└── test/
    ├── evaluation-checklist.md   # how to test predictions against real papers
    ├── prediction-log.md         # template for recording each test run
    ├── demo-run-results.md       # results of the demo run on fake papers
    └── demo-papers/              # fake papers used for the demo run
```

## Testing it

Hold out the most recent year of papers, run repeatscan on the earlier years, and check how many of its top predictions appeared in the held-out year. The steps are in `test/evaluation-checklist.md`, and each run is recorded in `test/prediction-log.md`.

## Status

Early version. The scoring rules and guardrails are untested on real papers. Test results will be published here once they exist.