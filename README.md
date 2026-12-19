<p align="center">
  <img src="assets/repeatscan1.png" alt="logo" width="800">
</p>

<div align="center"<nobr><img src="https://img.shields.io/badge/MIT_License--4CAF50?style=plastic" /> <img src="https://img.shields.io/badge/Git_Repository--181717?style=plastic" /> <img src="https://img.shields.io/badge/Claude_Code--D97757?style=plastic" /> <img src="https://img.shields.io/badge/Codex--10A37F?style=plastic" /> <img src="https://img.shields.io/badge/Agentic_Skill--7C3AED?style=plastic" /></nobr></div>

##

<p align="center"><em>Find the questions that keep coming back, and revise what matters most.</em></p

##

RepeatScan is an AI skill that analyzes previous examination papers, identifies recurring concepts, ranks revision priorities, and generates a practice paper with answers.

Instead of revising everything blindly, understand what has appeared repeatedly and where your attention should go.

## What it does

- **Recurring topic detection** — identifies concepts that appear across multiple examination years, even when questions use different wording.
- **Smart ranking** — ranks concepts using frequency, marks, and recency.
- **Evidence-based insights** — shows the years, question references, and marks supporting each topic.
- **Practice paper generation** — creates fresh questions following the structure and difficulty of uploaded papers.
- **Answer generation** — provides answers and explanations after the practice paper.
- **Uncertainty handling** — flags unreadable questions and avoids presenting predictions as guarantees.

## How it works

1. Upload previous examination papers.
2. RepeatScan extracts questions, years, sections, and marks.
3. Related questions are grouped by their underlying concepts.
4. Each concept receives a score based on frequency, marks, and recency.
5. The highest-ranked concepts become revision priorities.
6. A fresh practice paper and its answers are generated.

## Analysis levels

| Level | Output |
|---|---|
| Quick | Top 5 revision priorities |
| Standard | Full analysis, practice paper, and answers |
| Deep | Detailed score breakdown, syllabus coverage, and harder practice paper |

## Installation

Clone the repository:

\`\`\`bash
git clone https://github.com/c0ldstart/repeatscan.git
cd repeatscan
\`\`\`

Run the installer:

\`\`\`bash
bash install.sh
\`\`\`

The installer copies the skill into:

- Claude Code: \`~/.claude/skills/repeatscan\`
- Codex: \`~/.agents/skills/repeatscan\`

Start a new AI coding session after installation.

### Manual installation

You can also copy the skill manually.

For Claude Code:

\`\`\`bash
mkdir -p ~/.claude/skills/repeatscan
cp -R skills/. ~/.claude/skills/repeatscan/
\`\`\`

For Codex:

\`\`\`bash
mkdir -p ~/.agents/skills/repeatscan
cp -R skills/. ~/.agents/skills/repeatscan/
\`\`\`

### Claude app and other platforms

For platforms that support uploaded Agent Skills, create a ZIP containing the skill directory's contents, with \`SKILL.md\` at the archive root.

\`\`\`bash
cd skills
zip -r ../repeatscan.zip . -x "*/.DS_Store"
\`\`\`

Upload the ZIP through the platform's Skills settings.

Platform support and installation requirements may vary.

## Example workflow

Upload three years of examination papers and ask:

> Analyze these papers and identify the most frequently repeated concepts. Rank them by priority and generate a practice paper with answers.

RepeatScan will provide:

1. Revision priorities.
2. Supporting years and question references.
3. Marks and confidence labels.
4. A practice examination.
5. Answers and explanations.

## Repository structure

\`\`\`text
repeatscan/
├── skills/
│   ├── SKILL.md
│   ├── reference/
│   │   ├── scoring.md
│   │   ├── grouping.md
│   │   ├── levels.md
│   │   ├── image-input.md
│   │   └── board-formats.md
│   └── examples/
│       ├── sample-output.md
│       └── weak-evidence-output.md
├── test/
│   ├── evaluation-checklist.md
│   ├── prediction-log.md
│   ├── demo-run-results.md
│   └── demo-papers/
├── install.sh
├── README.md
└── LICENSE
\`\`\`

## Testing

Run the installer tests:

\`\`\`bash
bash test/test_install.sh
\`\`\`

For evaluating prediction quality, use the held-out-year methodology documented in:

- \`test/evaluation-checklist.md\`
- \`test/prediction-log.md\`

Do not treat synthetic demonstration results as evidence of real-world prediction accuracy.

## Important limitations

- RepeatScan cannot guarantee what will appear in a future examination.
- Rankings depend on the quality and coverage of uploaded papers.
- Different examination boards should be analyzed separately.
- Unreadable questions are flagged rather than silently guessed.
- Predictions are evidence-based revision guidance, not certainty.

## Project status

RepeatScan is an early-stage project.

The scoring methodology and guardrails require validation against real examination papers. Evaluation results will be published when sufficient testing has been completed.

## Contributing

Contributions, bug reports, suggestions, and improvements are welcome.

Please read [CONTRIBUTING](CONTRIBUTING.md) before submitting changes.

## License

MIT License. See [LICENSE](LICENSE).
\`\`\`

