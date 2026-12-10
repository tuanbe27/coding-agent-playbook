# coding-agent-playbook

My shared rules for AI coding agents, used across all my repositories.
One `AGENTS.md`, a few custom commands, and a small evaluation loop that keeps the rules honest. It works with any model (DeepSeek, Qwen, GLM, ...) and is set up for [OpenCode](https://opencode.ai), though `AGENTS.md` is read by most coding agents.

This is **not** an agent harness itself: OpenCode is the harness (the program that gives the model tools, runs commands and manages the session). This repo is the playbook you plug into it.

The improvement loop is inspired by research on harness engineering, such as [Harness²](https://github.com/google-research/harness2), which refines prompts, rules and memory around a fixed model and measures the gain on benchmarks. Here the same loop is done **by hand, at almost no cost**, on everyday coding tasks with cheap models:

```
run a task  ->  score it with a rubric  ->  turn each new mistake into a rule  ->  run again
```

## What's inside

| Path | Purpose |
|------|---------|
| [`AGENTS.md`](AGENTS.md) | Global rules the agent reads in every session: workflow, scope and safety, code, tests, git, and a **Lessons learned** list grown from real failures. |
| [`opencode/command/review.md`](opencode/command/review.md) | `/review`: reviews uncommitted changes for bugs and edge cases, then runs the tests. |
| [`opencode/command/test.md`](opencode/command/test.md) | `/test <target>`: lists untested edge cases, writes tests, runs them. |
| [`opencode/opencode.jsonc`](opencode/opencode.jsonc) | Config template with a custom OpenAI-compatible provider (FPT AI). The API key comes from an environment variable, never from the file. |
| [`evals/tasks/`](evals/tasks) | Fixed task prompts with a 20-point scoring rubric. |
| [`evals/results.md`](evals/results.md) | Log of runs: model, provider, playbook on/off, cost, score, failures. |
| [`scripts/`](scripts) | Install scripts for Windows (PowerShell) and macOS/Linux (sh). |

## Install

The scripts copy `AGENTS.md` and the commands into OpenCode's global config folder (`~/.config/opencode`). Files that would be overwritten are backed up first; an existing `opencode.json(c)` is never touched.

**Windows**

```powershell
powershell -ExecutionPolicy Bypass -File scripts\install.ps1
```

**macOS / Linux**

```sh
sh scripts/install.sh
```

Then set your provider key once and restart OpenCode **completely** (on the desktop app, its background service too: it only reads environment variables at start-up).

```powershell
setx FPT_API_KEY "your-key"
```

Built-in providers such as DeepSeek, OpenRouter or Qwen need no config: run `opencode auth login` and pick one.

## Usage

- **Global (all repos):** the install script puts `AGENTS.md` in OpenCode's global config, so every project gets the rules.
- **Per repo:** copy `AGENTS.md` into a repository's root and add project-specific rules below the shared ones (test command, folder layout, conventions). Commit it so the rules travel with the code.
- Open OpenCode on a **dedicated project folder**, not your home or config folder.
- Work normally; the rules in `AGENTS.md` apply automatically.
- Before committing, run `/review`. To harden a module, run `/test src/storage.js`.

## Evaluation loop

1. Pick a task in [`evals/tasks/`](evals/tasks) and run its prompt in an empty folder.
2. Score the result with the rubric and log it in [`evals/results.md`](evals/results.md) (cost from the provider dashboard).
3. For each new kind of mistake, add **one line** to *Lessons learned* in `AGENTS.md`.
4. Re-install, re-run the same task, compare.

### Results so far

| Model (provider) | Playbook | Cost | Score /20 | Main failures |
|------------------|---------|------|-----------|---------------|
| VN:DeepSeek-V4.1-Flash (FPT) | none (baseline) | $0.01 | 16 | ID reused after deleting the last todo; `done 0x1` accepted |

Full log: [`evals/results.md`](evals/results.md).

## License

[MIT](LICENSE)
