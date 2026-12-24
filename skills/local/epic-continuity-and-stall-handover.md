---
name: epic-continuity-and-stall-handover
roles: [reader, collaborator, owner]
user_invocable: true
description: >
  Bidirectional Relay Continuity for multi-agent swarms and long-running QOU
  research/compute waves: write-ahead checkpointing of the parent epic (`qou-s028`)
  and `beans/notes/*` AT DISPATCH TIME (never waiting for post-merge, and never
  mutating claimed child executor beans) paired with the 5-step non-destructive
  takeover and returning-agent re-entry reconciliation via
  `scripts/swarm-handover-snapshot.py`.
input: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/target.schema.json
output: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/change-set.schema.json
---

# Epic Continuity & Bidirectional Stall / Re-Entry Handover

> **Platform rules win (owner, 2026-11-28).** Aligns with `cat-harness`
> `req:agent-workflow#bidirectional-relay-continuity`,
> [`stalled-agent-triage`](https://github.com/litlfred/cat-harness/blob/main/sdlc/skills/sdlc-core/stalled-agent-triage.md) §0,
> [`agent-handoff`](https://github.com/litlfred/cat-harness/blob/main/sdlc/skills/sdlc-core/agent-handoff.md) §1 & §8,
> [`handover-report`](https://github.com/litlfred/cat-harness/blob/main/sdlc/skills/sdlc-core/handover-report.md), and
> [`swarm-monitor`](https://github.com/litlfred/cat-harness/blob/main/sdlc/skills/sdlc-core/swarm-monitor.md) §1.

Long-running coordinators, Merge Stewards, and deep-niche research/compute
specialists **will** periodically hit token quota windows, context-window caps,
or container/network interruptions — and will later **return on a subsequent
turn** after another agent has advanced `origin/main`, open PRs, and
`origin/cat/cat-harness/beans`. Smooth transitions require both halves below.

---

## 0. Turn-0 Remote Cold-Pickup Checklist (EXECUTE BEFORE CLONING OR SPAWNING)

When taking over a stalled swarm on a fresh remote VM, complete these 6 steps in order before spawning workers:

1. **Verify remote GitHub write scope first:** `gh auth status` and `gh repo clone` succeed read-only even when `<project_resources>` is absent, causing silent `HTTP 403 Resource not accessible by integration` on the first `git push` / `gh pr create` / `gh pr merge` / issue update. Confirm this conversation is inside its project (e.g. `qou-swarm`) with **every** target repository attached (`litlfred/qou`, plus companion repos such as `litlfred/quantum-topology`) before spawning workers.
2. **Read the Target Repos & Toolchains header** at the top of the living handover (`qou-hd24` / Issue `#18883` / `swarm_handover.md`) so companion repos and distinct Lean toolchains (e.g. `litlfred/qou@v4.24.0`, `litlfred/quantum-topology@v4.33.1`) are installed in parallel from Turn 0.
3. **NEVER run bare `gh repo clone litlfred/qou`:** a full multi-branch clone downloads `7+ GB` of historical `cat/folio-assistant-sci/lake-cache/*` orphan branches. Always use a single-branch clone:
   ```bash
   gh repo clone litlfred/qou <dir> -- --single-branch --branch main
   ```
   (If using `--depth=N` for speed, serialize all concurrent fetches across shared worktrees with `flock -w 60 /tmp/qou-git-fetch.lock git fetch -q --no-tags origin ...` to prevent `.git/shallow.lock` contention.)
4. **Run `bash scripts/swarm-vm-bootstrap.sh` once on `main`:** mounts `cat-harness`/`folio-assistant` via `.github/mount-from-lock.sh`, runs `bun install`, restores base Lean/Mathlib oleans (`scripts/lean-cache-restore.sh`), adds the 6 mounted platform directories to `.git/info/exclude`, creates isolated worker worktrees with symlinked shared mounts/`node_modules`/`.lake` + `0`-byte `cp -aln` hardlinked QOU oleans, and **pre-warms `/tmp/strangler-ratchet-base-*` once on `main`** so sibling workers never trigger a cold ratchet thundering herd.
5. **Arm the 10-minute monitor / 20-minute report timer on Turn 1:** On hosts with a `600 s` non-daemon command timeout, chain `sleep 590` ticks (10-min silent orphan/disk sweep -> re-arm -> 20-min full status report updating `swarm_handover.md`, Issue `#18883`, and bean `qou-hd24`).
6. **Enforce single-job throttling in every worker launch prompt:** `LEAN_NUM_THREADS=1`, `-j 1` / `--jobs 1`, `nice -n 15`, no `--delete-branch`, no `git gc`, and no staging of `qou-v0t8` contended audit witnesses (`swarm-sibling-launch.md` §2).

---

## 1. Outgoing Readiness — Write-Ahead Epic Checkpointing (`STRICT`)

Coordinators and research managers MUST checkpoint to `origin/cat/cat-harness/beans`
**at dispatch time** — before or immediately upon launching workers, probes, or
new research routes, never waiting until post-merge or end-of-session.

### 1a. Post-Claim Single-Writer Lock (`agent-handoff` §1 — MANDATORY)

- **Write-ahead checkpoints target ONLY:**
  1. Parent Epic notes under `beans/notes/*` (`checkpoint: <epic/wave> <UTC>`,
     `handover: <role> <UTC>`, `triage: <UTC>`, `reentry: <role> <UTC>`), and
  2. The parent epic body itself (e.g. `beans/defs/qou-s028--*.md`) when this
     coordinator holds the epic.
- **NEVER edit or overwrite a claimed child executor bean's `.md` file** after
  a worker has claimed it: concurrent edits create merge conflicts on the exact
  file the executor owns. Post-claim updates to an active child go to its PR
  report channel or a branch-keyed `beans/notes/*` file.
- **Preserve the canonical 3-slot dispatch sentence verbatim** for every queued
  or unstarted child item:
  ```text
  Do bean <bean-id> on branch <branch-to-create> of repo litlfred/qou.
  ```

### 1b. Four Mandatory Write-Ahead Payload Sections

Every dispatch-time checkpoint on `origin/cat/cat-harness/beans` records:

1. **Newly opened/queued child beans & 3-slot dispatch lines** (parented to the
   active stability/research epic, e.g. `qou-s028`).
2. **Active research & compute hypotheses** currently in flight: target
   content blocks or Lean declarations, pinned base `origin/main` 40-hex SHA,
   exact 80-dps SymPy/mpmath/Rust probe scripts, and expected runtime.
3. **Negative / excluded routes already falsified** (with witness/commit/PR
   citations and exact failure numbers) so a successor agent taking over cold
   never wastes compute re-testing dead ends.
4. **Live Worktree / Branch / Scratch / Donor-Cache Lease Table** covering
   `/Users/litlfred/space_cats/qou-wt/*` and `/tmp/lean-ovl-*`:

   | Worktree / Overlay | Branch | PR | Holder / Role | Donor / Cache Guard |
   |---|---|---|---|---|
   | `ws4-mathlib-infra` | `main` | — | **DONOR ONLY** | **PROTECTED `.lake` donor** — never switch branch, `lake clean`, or `git reset --hard` |
   | `ws5-nov19-rebase` | `claude/<theme>-<ymd>` | `#NNNNN` | `<worker>` | `Cargo` / worktree lease |
   | `/tmp/lean-ovl-s3` | — | — | `<worker>` | Scratch `.olean` overlay (`LEAN_PATH` prefix) |

---

## 2. Incoming Re-Entry — 5-Step Non-Destructive Reconciliation (`STRICT`)

Run this protocol **both** when taking over cold from a stalled coordinator or
worker **and** whenever you wake/resume on your next turn after another agent
may have advanced the repository.

### Stall threshold (owner, 2026-12-14, STRICT)

Handovers are updated at least every 30 minutes. A handover (swarm work item, steward or sibling section file) last updated **more than 2 hours** ago means its agent has stalled (owner: *"Let's say anything over 2 hrs counts as stalled"*). Re-enter from that handover with the steps below; the taker records the takeover in its own work item and tells the owner. See [`swarm-sibling-launch`](swarm-sibling-launch.md) §1.

### Quick Diagnostic First (`< 2 s`, 100% Read-Only)

```bash
# Optional explicit single-refspec refresh first (NEVER bare `git fetch origin`):
git fetch origin main:refs/remotes/origin/main cat/cat-harness/beans:refs/remotes/origin/cat/cat-harness/beans

# Sub-2-second read-only snapshot (Markdown or --json):
nice -n 10 python3 scripts/swarm-handover-snapshot.py --epic qou-s028 --since-sha <last-known-main-sha>
```

### The 5 Mandatory Reconciliation Steps

1. **Fetch & audit `origin/main` + `beans` delta:**
   Use explicit refspecs (`git fetch origin main:refs/remotes/origin/main cat/cat-harness/beans:refs/remotes/origin/cat/cat-harness/beans`) and inspect `git log --oneline <last-known-sha>..origin/main` (including newly landed `.claude/skills/local/*.md` skills, Lean modules, and `QOU.lean` imports).
2. **Read the epic's Live Relay Snapshot & child bean deltas:**
   Inspect `qou-s028` (or the active `--epic`), its latest `checkpoint:` / `handover:` / `triage:` / `reentry:` notes in `beans/notes/*`, newly opened `in-progress`/`todo` children, active hypotheses, and excluded dead ends.
3. **Classify all open & draft PRs into four disjoint buckets:**
   - **`ready-to-merge`:** Non-draft, un-fenced, carrying a verified `ready: <40-hex-sha>` matching `headRefOid` → route immediately to Merge Steward (`merge-queue` / `merge-to-main`).
   - **`active-external-draft`:** Draft or actively updated PR owned by another live session → hands off; coordinate via brief PR comments (`coordinate.md` §3).
   - **`stalled-or-unpushed`:** Silent past liveness window, mid-rebase, or matching a dirty/ahead local worktree → salvage or re-drive cleanly.
   - **`owner-fenced`:** Waiting on an owner decision card or carrying `hold` / `do-not-merge` / fenced status → hold untouched until owner ruling.
4. **Non-destructively inspect worktrees, `/tmp` overlays & donor caches (`ZERO` destructive git commands):**
   Inspect `scripts/swarm-handover-snapshot.py`'s worktree table across `/Users/litlfred/space_cats/qou-wt/*` and `/tmp/lean-ovl-*`:
   - **Cold takeover of a stalled dirty/ahead worktree:** **NEVER run `git reset --hard`, `git checkout -- .`, `git clean -fd`, or `lake clean`.** Rescue uncommitted edits or unpushed commits onto `claude/salvage-<topic>-<yyyymmdd>`, push to `origin`, or resume the worktree's existing branch in place.
   - **Returning-agent unfreeze safety (`agent-handoff` §2/§7, `coordinate.md` §8c/§8d):** If you wake/return from a quota or timeout pause and find **`holder != self`**, OR a **`triage:` note superseded your claim**, OR **remote `<branch>` advanced** while you were paused, **DO NOT push to `<branch>` and NEVER `--force`**. If you hold unpushed local commits (`@{u}..HEAD` non-empty) or local edits, quarantine-save them onto `wip/reentry-<bean-id>-<short-session>`, push that quarantine ref, write a `reentry: <role> <UTC>` pointer note on `beans`, and yield cleanly.
   - **Donor cache protection:** Keep `.lake` donor checkouts (`ws4-mathlib-infra`) pinned on `origin/main`; compile feature Lean modules into `/tmp/lean-ovl-*` via `LEAN_PATH`.
5. **Reconcile the epic lease table, post sibling notes & resume queues:**
   Record a `triage: <UTC>` or `checkpoint: <epic> <UTC>` update on `origin/cat/cat-harness/beans` reflecting the reconciled worktree leases, post 1–3 sentence coordination updates on sibling PRs whose scope shifted (`coordinate.md` §3/§8a), and restart the Merge Steward + worker dispatch queues.

### 2a. Post-Stall Sibling Audit & User-Intent Gate (`STRICT`, 2026-12-01)

Whenever a swarm resumes after a quota stall, rate-limit window, or coordinator handover:

1. **Audit all stalled / returning sibling worktrees & open PRs BEFORE waking or merging:** Inspect every sibling's local branch/worktree diff (`scripts/swarm-handover-snapshot.py`) and any unmerged PRs opened immediately prior to the stall.
2. **Cross-check against latest owner chat & card rulings (`docs/coordination/owner-rulings.md`):** A sibling frozen mid-turn holds the *pre-stall* prompt context and does not automatically see rulings, reframings, or scope splits issued while it was parked. Never let a returning sibling blindly finish and push a pre-stall plan whose premises were superseded (e.g. an assumed axiom since proved as a theorem, a retired calibration wording, or a file slice reassigned to another sibling).
3. **Send an explicit User-Intent Gate wakeup brief:** Before a resumed sibling edits or opens a PR, send a wakeup message summarizing (a) the new `origin/main` SHA to rebase onto, (b) every intervening owner ruling affecting its files or mathematical premises, (c) updated file-slice boundaries with active siblings, and (d) whether queue submission (`ready-to-merge`) is authorized or gated on an active owner decision card.

---

## Related Skills

- [`coordinate.md`](coordinate.md) — cross-PR intent comments, pre-push stale-state check (§8c), and long-task drift recovery (§8d).
- [`bean-coordination.md`](bean-coordination.md) — `origin/cat/cat-harness/beans` lifecycle and post-merge `scripts/close-merged-pr-beans.py`.
- [`todo-manager.md`](todo-manager.md) & [`session-intent.md`](session-intent.md) — bean creation, claiming, and ledger sync.
