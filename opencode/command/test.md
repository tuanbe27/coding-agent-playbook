---
description: Add missing tests for a file or feature, then run them
---

Add missing tests for: $ARGUMENTS

1. Read the code under test and the existing tests first; follow their framework and style.
2. List the behaviours and edge cases that are not yet tested (empty, single, last item, duplicates, invalid input, boundaries). Show the list before writing.
3. Write the tests. Use temp folders and environment overrides; never touch real user data.
4. Run the full test suite and report the real result. If a new test fails because of a real bug, do not change the code: report the bug with the failing input.
