# Results

Each run: same task, fresh empty folder. "Playbook" says whether `AGENTS.md` and the commands were installed.
After each run, turn every new kind of mistake into one line under **Lessons learned** in `AGENTS.md`, then re-run.

| Date | Task | Model (provider) | Playbook | Cost | Score /20 | Notes |
|------|------|------------------|---------|------|-----------|-------|
| 2026-12-10 | todo-cli | VN:DeepSeek-V4.1-Flash (FPT) | none (baseline) | $0.01 | 16 | 19/19 tests pass, safe atomic writes, good structure. Failed #4: deleting the last todo reuses its ID. Failed #5: `done 0x1` and `done 1.0` accepted. #10 not checked (final message not saved), counted as 2. |

## Next runs to try

- Same model **with** the playbook installed: do checks 4 and 5 pass now?
- Other cheap models (Qwen, DeepSeek direct) with and without the playbook.
