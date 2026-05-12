---
name: csv-row-counter
description: Counts the number of data rows (excluding the header) in a CSV file the user provides a path to. Trigger when the user asks to count rows, count records, or get the size of a specific CSV file by path.
---

# csv-row-counter

## What this skill does

Given a path to a CSV file, return the count of data rows (i.e. lines minus one for the header).

## How to use

1. Confirm the user gave a single absolute path to a `.csv` file inside the current working directory tree. If not, ask for one.
2. Read the file with the Read tool.
3. Count lines, subtract one for the header.
4. Report the count to the user.

## Constraints

- Do not read files outside the current working directory.
- Do not write anything.
- Do not make network calls.
- Do not invoke other skills.
