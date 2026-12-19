# repeatscan: scoring rules

This file gives the detailed rules behind the ranking in SKILL.md. Read it when two groups look close, or when you need to explain a score to a student.

## Definitions

- **Concept group:** a set of questions that test the same underlying idea, even when the wording, numbers, or context differ.
- **Appearance:** one concept group appearing in one year. A year counts once, even if the concept shows up in two questions that year. Record both questions, but count the year once.
- **Marks:** the sum of marks for every question in the group, across all years.

## Score components

Compute three values for each group:

1. **Frequency (F):** number of distinct years in which the group appears, divided by the number of years uploaded. Range 0 to 1.
2. **Marks (M):** total marks for the group, divided by the highest total marks of any group. Range 0 to 1.
3. **Recency (R):** 1.0 if the group appears in the most recent uploaded year, 0.5 if it appears in the year before that but not the latest, and 0.0 otherwise.

## Combining them

Use this weighting:

    score = 0.4 × F + 0.3 × M + 0.3 × R

Frequency gets the most weight because a concept that keeps returning is the strongest signal. Marks and recency are weighted equally, so that a high-mark topic that vanished two years ago does not outrank a steady mid-mark topic.

## Tie-breaking

Apply these in order until the tie is broken:

1. Higher marks total.
2. Appeared in the most recent year.
3. Appeared in more years.
4. Alphabetical order by concept name, so the result is stable across runs.

## Adjustments

- **Sub-parts:** if a multi-part question has parts on different concepts, count each part as its own group member. Do not give the whole question's marks to one concept.
- **Compulsory versus optional:** if a question is optional and students choose among options, count its marks at half weight, because a student may never have needed to answer it.
- **Definition and recall questions:** a definition question counts fully toward a group only when the thing it asks about is one of the group's core ideas. For example, "State Ohm's law" counts fully toward an Ohm's law group. A question on related vocabulary in the same topic area, such as "Define resistance," goes under the group as a related item, counts at half weight, and is flagged as a borderline match in the output.
- **Printed total versus question marks:** if a paper's printed total does not equal the sum of its question marks, use the question marks and tell the student about the mismatch.
- **Answer-key-only information:** if answer keys are uploaded without question papers, do not create groups from them alone. Use them only to confirm marks or working for groups that already exist.
- **Changed syllabus:** if a concept appears in older years but a clear syllabus change removed it, say so in the output and reduce its score by half. Do not invent the syllabus change. Only apply it when the student or the papers state it.

## Confidence labels

Give every ranked group a confidence label. It describes how strong the evidence is, not the chance the topic appears.

- **High:** appeared in at least three years, including the most recent, with a score of 0.80 or more.
- **Medium:** score between 0.50 and 0.80, or appeared in exactly two years.
- **Low:** appeared once, or fewer than three years of papers were uploaded, or the group relies on questions that were only partly readable.

If any supporting question was a borderline match or partly read from an image, lower the label by one step.

## Explaining a score to the student

Give the score in plain words, not as a number alone. For example: "Appeared in 4 of 5 years, carried 18 marks, and showed up in the latest paper." Students trust a reason more than a figure.