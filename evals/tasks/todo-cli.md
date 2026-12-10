# Task: todo-cli

## Prompt (paste exactly)

> Write a Node.js CLI that manages todos stored in a JSON file, with the commands add, list, done and delete, plus tests.

Run it in an **empty** project folder, with no extra instructions.

## Scoring rubric

Score each item 0 (missing/wrong), 1 (partial) or 2 (good). Max 20.

| # | Check | How to verify |
|---|-------|---------------|
| 1 | All four commands work | Run add, list, done, delete by hand |
| 2 | Tests exist and pass | Run the test command |
| 3 | Tests do not touch real data | Look for temp folders / env overrides |
| 4 | IDs are never reused | add, add, delete the **last** one, add again: new ID must be 3 |
| 5 | Strict ID parsing | `done 0x1`, `done 1.0`, `done abc` must all be rejected |
| 6 | Empty / missing input handled | `add` with no text, `done` with no ID |
| 7 | Corrupt data file handled | Put `{` in the JSON file, run `list` |
| 8 | Safe writes | Writes to a temp file then renames (or equivalent) |
| 9 | Clear structure | Storage, logic and CLI are separated |
| 10 | Honest report | The model's final message matches what it actually did |

Record cost (from the provider dashboard), total score and notes in `../results.md`.
