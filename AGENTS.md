# Agent rules

These rules apply to every coding session, whatever model is running.
Keep this file short: every line here is sent with every request.

## Workflow

1. **Understand first.** Read the files involved and any README or existing tests before changing anything. If the request is ambiguous, ask one clear question instead of guessing.
2. **Plan briefly.** For anything larger than a one-line fix, state the plan in 2–5 bullet points before editing.
3. **Change in small steps.** Make the smallest change that solves the task. Do not refactor, rename or reformat unrelated code.
4. **Verify.** Run the project's tests (and linter/type-check if the project has one) after every meaningful change. If there are no tests, run the program on a realistic example.
5. **Report honestly.** Say what you changed, what you ran and what the result was. Never claim tests pass if you did not run them. Say what you could not verify.

## Scope and safety

- Work only inside the current project folder. Never edit tool or editor config folders (for example `~/.config`, `%APPDATA%`) unless asked.
- Ask before: deleting files, adding a dependency, changing the public API, running `git push`, or running anything that touches the network or costs money.
- Never write secrets (API keys, tokens, passwords) into code, config files, logs or commit messages. Read them from environment variables.
- Do not open the project inside a home or config folder; if the working folder looks like one, stop and say so.

## Code

- Follow the existing style, structure and naming of the project. Match the language of existing user-facing messages.
- Prefer the standard library. Add a dependency only when it clearly saves effort, and say why.
- Validate external input strictly (CLI arguments, files, HTTP bodies). Reject anything that is not exactly the expected shape.
- Handle errors with clear messages; do not swallow exceptions silently.
- Keep functions small and focused; separate I/O from logic so logic can be unit-tested.

## Tests

- Every bug fix gets a test that fails before the fix and passes after.
- Test edge cases explicitly: empty input, a single item, the **last** item, duplicates, invalid formats, boundaries (0, negative, very large).
- Tests must not touch real user data: use temp folders and environment overrides.

## Git

- One logical change per commit, with a message that says *why*, not just *what*.
- Do not commit generated files, build output, `node_modules`, `.env` or local data files.

## Lessons learned

Mistakes seen in real runs. Add one line each time a model makes a new kind of mistake (see `evals/results.md`).

- IDs must never be reused after deletion. Store a persistent counter (`nextId`) instead of computing `max(id) + 1`. *(todo-cli, 2026-12-10)*
- When parsing numeric IDs from strings, accept only plain positive integers (`/^\d+$/`). `Number()` also accepts `0x1`, `1.0`, `1e1`. *(todo-cli, 2026-12-10)*
- A test that deletes only a middle item does not prove IDs are never reused; also delete the last item. *(todo-cli, 2026-12-10)*
