---
description: Review the current changes for bugs, then run the tests
---

Review the uncommitted changes in this project (use `git diff` and `git status`; if this is not a git repo, review the files changed in this session). $ARGUMENTS

Check, in order:
1. Correctness: logic errors, off-by-one, wrong conditions, unhandled errors.
2. Edge cases: empty input, single item, last item, duplicates, invalid formats, boundaries.
3. Input validation: is external input checked strictly?
4. Tests: does every behaviour change and bug fix have a test? Are edge cases covered?
5. Safety: secrets in code, files written outside the project, destructive commands.

Then run the project's tests and report the real result.

Output a numbered list of findings, most severe first. For each: file:line, what is wrong, a concrete input that triggers it, and a suggested fix. Do not edit files unless I ask. If you find nothing, say so plainly.
