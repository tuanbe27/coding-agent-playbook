# Results

Each run: same task, fresh empty folder. "Playbook" says whether `AGENTS.md` and the commands were installed.
After each run, turn every new kind of mistake into one line under **Lessons learned** in `AGENTS.md`, then re-run.

| Date | Task | Model (provider) | Playbook | Cost | Score /20 | Notes |
|------|------|------------------|---------|------|-----------|-------|
| 2026-12-10 | todo-cli | VN:DeepSeek-V4.1-Flash (FPT) | none (baseline) | $0.01 | 16 | 19/19 tests pass, safe atomic writes, good structure. Failed #4: deleting the last todo reuses its ID. Failed #5: `done 0x1` and `done 1.0` accepted. #10 not checked (final message not saved), counted as 2. |

## Real tickets (backend-atlas)

Real work, not a fixed eval task, so compare models only on tickets of similar weight. Score is the review rubric in `backend-atlas/TASKS.md` §9 (/10), given by the reviewer, not the agent itself.
- **Rounds** = how many times the reviewer sent it back before it passed.
- **Usage** = what the harness shows (tokens, % of limit or $), so cost per point can be compared.
- **Self-report honest?** = did the agent's "done" report match what the reviewer found (no claimed-but-unrun tests, no hidden gaps)?

| Date | Ticket | Harness | Model (provider) | Score /10 | Rounds | Usage | Self-report honest? | Main misses |
|------|--------|---------|------------------|-----------|--------|-------|---------------------|-------------|
| 2026-12-12 | P2-1 | Command Code | DeepSeek V4 Pro | 9 | 1 | – | yes | public port 0.0.0.0, network name clash (fixed on review) |
| 2026-12-12 | P2-2 | Command Code | DeepSeek V4 Pro | 9 | 0 | – | yes | no advisory lock on concurrent migrate |
| 2026-12-12 | Phase 2 (P2-3→P2-5) | Command Code | DeepSeek V4 Pro | 8 | 0 | ~68.8M tokens total P2–P4 | yes (flagged untested transaction itself) | QueueEvents handlers without try/catch, retry_scheduled on final failure, events duplicated per worker |
| 2026-12-12 | Phase 4 (P4-1→P4-6) | Command Code | DeepSeek V4 Pro | 7.5 | 0 | 5h limit hit 89% (P2–P4) | yes | DLQ done in API QueueEvents (lost if API down), dlq.add not idempotent, `completed` emitted before simulated crash, racy order cap |
| 2026-12-12 | P4-7 (Phase 4 review fixes) | OpenCode (Codespace) | VN:DeepSeek-V4.1-Flash (FPT) | 9 | 0 | ~76K context, ~1,300 VND (FPT billing; OpenCode showed $0.00) | yes (flagged its own DLQ id deviation + BullMQ reason) | dead-letter still in worker in-memory `failed` handler (missed if worker dies at that instant) |
| 2026-12-13 | P9-1 (web: Astro + trace replay) | ? | Gemini | 6 | 0 | – | partly: HANDOFF says "trace thật" | traces hand-written in TS (sequential fake UUIDs), yet UI says "Recorded Testcontainers Trace" — PLAN asked for real trace JSON from tests; semantics do match the lab code; schema-match tests are good; 11.7k lines in one commit |
| 2026-12-13 | P10-1, P11-1 (web UI rewrites) | ? | Gemini | – | – | – | – | not scored: mostly replaced by P12 within the hour (P11 isometric stage thrown away) |
| 2026-12-13 | P12-1 (web: React Flow) | ? | Gemini | 7.5 | 0 | – | partly: "sửa triệt để tab/layout" but mobile tabs wrap | good choice, clean node/edge model; fitView only on lab change, so nodes cropped on narrow screens |
| 2026-12-13 | P13-1 (web: theme tokens) | ? | Gemini | 6 | 0 | – | yes | dark mode: active EN/VI white on near-white; edge colors hardcoded and `theme` missing from useMemo deps |
| 2026-12-13 | P14-1 (web: Ctrl+K, tree, stepper) | ? | Gemini | 6 | 0 | – | yes | desktop strong; mobile not checked (cropped canvas, Next ~1200px below diagram, timeline wraps); duplicate CSS rules; prompt leak in comments ("like Image 6"); no reduced-motion |
| 2026-12-13 | P17-1 (trace export from integration tests) | Codespace | GPT | 9.5 | 0 | – | yes (flagged 5xx branch has no trace, ciRunUrl null, ticket read from unmerged branch) | CI reruns all integration tests just to export (could export in the single test run); snapshot lag under bursts is from the ticket's own design, not the agent |
| 2026-12-13 | P17-2 (web replays recorded fixtures) | Codespace | GPT | 9.5 | 0 | – | yes (every claim re-checked: byte-identical fixtures, tsc/test/build, no cross-run diff) | "Recorded"/"Reconstructed (not recorded)" labels not translated in VI mode; also fixed narrative facts beyond the ticket (redrive once, stalled scan 2s, SQS visibility 2s) |
| 2026-12-13 | P16-1 (web: vertical diagram on mobile) | Codespace | GPT | 8.5 | 0 | – | yes (scale 0.840314 on 63 steps × 2 themes reproduced exactly; desktop transform/nodes/paths identical to main; flagged its own missing PR screenshots) | PR description lacks the 375px screenshots the acceptance asks for; Lab 1 compact: retry-loop and dlq-queue dashed edges share one gap and one queue handle, harder to tell apart |
| 2026-12-13 | P18-1/2/3 (web: canvas fit, VI strings, reduced-motion; 3 parallel subagents) | Codespace | GPT | 9 / 9.5 / 9.5 | 0 | – | yes (scale/margin matrix reproduced to 3 decimals; flagged the pre-existing desktop `worker-inbox`→`projection` crossing it was not allowed to touch; 3 branches merge cleanly as reported) | P18-1: new "short" landscape layout for Lab 2 has `worker-inbox` overlapping `queue-worker` near Worker (same class of issue it fixed in Lab 1); short layouts stored in `LAYOUTS_COMPACT` under `-short` keys, `is-compact` class left with no CSS. P18-3: one matchMedia listener per edge. Ticket's file-ownership blocked the desktop edge fix (reviewer's fault) |
| 2026-12-13 | P18-4 (web: Lab 2 `worker-inbox` routing) | Codespace | GPT | 9.5 | 0 | – | yes (before/after overlap px match reviewer within 0.3px; Lab 1 node boxes 0.000px diff; flagged Lab 1 short-layout `queue-worker`~`worker-dlq` 19–21px overlap that the reviewer missed when scoring P18-1) | used the reviewer's suggested offset handle; `webhook-short` re-declares `worker-inbox` though the spread already carries it |
| 2026-12-13 | P18-5 (web: Lab 1 short-layout `worker-dlq` routing) | Codespace | GPT | 10 | 0 | – | yes (overlap 19.2–21.5px → 0 reproduced; node boxes 0.000px diff; full matrix clean light+dark; removed its worktree as asked) | none; followed the reviewer's tested hint, so low difficulty |
| 2026-12-14 | P19-1 (backend-atlas: Lab 4 Redis concurrency; 3 subagents) | Codespace | GPT | 9 | 0 | – | yes (CI 12/12 twice, T3 50/50, T4 1 query, 6 fixtures in artifact all match; flagged T3 at 42/42 with recorder on Codespace, T4 `source` differs per response, fixtures not committed) | every hit/miss also UPDATEs one Postgres `run_metrics` row on the hot path (cache-hit requests still write Postgres, undocumented, skews benchmark latency); T3 threshold ≥40 has little margin under the recorder; fixture `gitSha` is the synthetic PR merge commit; `summary` silently ignores an unknown/disabled `X-Lab-Fail-Mode` while `sync` returns 400; root README "Known limitations" section has no Lab 4 line. Mutation table not rerun by reviewer (no Docker) but every claimed failure maps to an existing assertion |
| 2026-12-14 | P19-2a (backend-atlas: commit Lab 4 fixtures from main CI + 3 review fixes) | Codespace | GPT | 10 | 0 | – | yes (6 SHA-256 hashes match the main-run artifact byte for byte, reproduced by reviewer; CI 13/13; stopped before P19-2b as told) | none; small, low-difficulty ticket. The LAB_MODE-off test boots a whole second lab (2 containers + 2 API processes) just to check one 400, slower than needed |
| 2026-12-14 | P19-2b (web: Lab 4 replay, Redis key panel, 4 scenarios) | Codespace | GPT | 9.5 | 0 | – | yes (fit matrix reproduced to 3 decimals except 1280/1440 where reviewer had no scrollbar; Lab 1/2 node boxes 0.000px over 418 boxes; 6 fixtures byte-identical to main artifact; flagged keeping token-bucket receive order instead of reordering for a cleaner story) | removed Redis rows still show the previous step's TTL; Lab 4-only translations via `isRedis ? t(...) : 'CI run'` leave the same strings English on Lab 1/2 in VI mode. Narration is unusually careful about read-after-event snapshot lag and miss-vs-query |

## Next runs to try

- Same model **with** the playbook installed: do checks 4 and 5 pass now?
- Other cheap models (Qwen, DeepSeek direct) with and without the playbook.
