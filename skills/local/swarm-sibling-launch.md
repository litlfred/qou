---
name: swarm-sibling-launch
description: >
  Mandatory pre-launch checklist and copy-paste prompt templates for any Swarm
  Manager / Coordinator spawning a Merge Steward or Coding / Proof / Prose /
  Compute Sibling on litlfred/qou. Ensures every launched sibling receives
  explicit pointers to .claude/skills/local/*.md, platform SDLC merge-queue /
  merge-train / merge-to-main processes, CPU throttling, one-voice external
  reader hygiene, two-step witness SHA stamping, qou-v0t8 contended-witness
  reversion, and branch / public-release safety fences from turn 0.
roles:
  - collaborator
  - owner
user_invocable: true
input: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/target.schema.json
output: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/change-set.schema.json
---

# `/swarm-sibling-launch` — Mandatory Sibling & Merge-Steward Launch Briefing

> **Platform rules win (owner, 2026-11-27).** Where this local skill differs from the cat-harness KG rules (`req:agent-workflow`, `req:content-lifecycle`) or from [`swarm-management`](https://github.com/litlfred/cat-harness/blob/main/sdlc/skills/sdlc-core/swarm-management.md), [`merge-manager-watcher`](https://github.com/litlfred/cat-harness/blob/main/sdlc/skills/sdlc-core/merge-manager-watcher.md) and [`research-manager`](https://github.com/litlfred/cat-harness/blob/main/sdlc/skills/sdlc-core/research-manager.md), those win. In short: questions only on cards; beans are the tracker; threads never self-merge and send the PR number and full head SHA to the merge manager; the KG JSON-LD check is the only red pre-merge gate and all other QA runs after the merge; merges run under time-boxed grants, with the owner's card outside one; no repository secrets; one shared non-constructive axiom; no unverified external report as a source.

Whenever a Swarm Manager / Coordinator spawns subagents or sibling sessions on `litlfred/qou` (see [`cat-harness:sdlc/skills/sdlc-core/swarm-management.md`](https://github.com/litlfred/cat-harness/blob/main/sdlc/skills/sdlc-core/swarm-management.md) and [`dispatch-agent.md`](dispatch-agent.md)), **never rely on siblings discovering repository rules mid-flight**. Inject the mandatory skills, process contracts, and safety fences below directly into each sibling's initial prompt.


**Platform paths.** `cat-harness:<path>` names a file in the `litlfred/cat-harness` repository, readable at `https://github.com/litlfred/cat-harness/blob/main/<path>` or with `skill_fetch <skill>`. The qou root mount (`index.lock.json`) carries only declared directories and no `sdlc/`, so the old `folio-assistant/cat-harness/sdlc/...` paths resolve only under the light platform mount. `cat-harness-tools/scripts/*` is root-mounted in qou.

---

## 1. Pre-Launch Swarm Manager Checklist (Verify BEFORE Spawning)

- [ ] **Reuse idle siblings before spawning (owner, 2026-12-01, STRICT):** *"If you have an ancient that is idol and a task in that niche then you should send it to them. Or if they were working on a related task, you should send it to them. Don't just create new agents if they if there are already IDLE ones."* Before any `create_session`, list children (`list_sessions` with `children: true`) and send the task by `send_message` to (1) an idle sibling whose niche it is, else (2) a sibling that worked on a related task (it already holds the context), else (3) any idle sibling. Spawn a new session only when no idle sibling exists and the queue is under its size cap. A sibling's history is its niche: binding fronts go to the binding siblings, Lean-of-a-result to whoever derived it, follow-ups to whoever opened the PR.
- [ ] **Keep a research queue (owner, 2026-12-01):** *"You should keep it research queue. You should set the Q size based on resource availability and user request."* The coordinator keeps [`docs/coordination/research-queue.md`](../../docs/coordination/research-queue.md): the active size cap with its reason; one row per sibling (session id, niche, current task, state: busy / idle); and the waiting tasks, each with its intended owner. Update it whenever a task is assigned, finishes, or a sibling goes idle. Set the cap from resources (concurrent sessions, CPU for Lean/compute, merge throughput) and from the owner's request (scale up on "work all tractable", down on "focus"); state the cap and why in the file. Over the cap, tasks wait in the queue rather than spawn.
- [ ] **Post-Stall Sibling Audit & User-Intent Gate ([`epic-continuity-and-stall-handover.md` §2a](epic-continuity-and-stall-handover.md), STRICT, 2026-12-01):** When waking or re-tasking siblings after a quota stall or pause, audit each sibling's dirty worktree / branch diff against intervening owner chat & card rulings (`docs/coordination/owner-rulings.md`) **before** authorizing edits or PR creation, and inject a wakeup brief carrying the new `origin/main` SHA, intervening owner rulings, updated file-slice boundaries, and PR-submission gate status.

- [ ] **Every agent updates the KG (owner, 2026-12-04, verbatim: *"standing process for swarm agent - update KG. should be skill w/ contract"*):** every launch prompt names [`kg-update`](kg-update.md) as a standing step. A sibling regenerates and commits the `.jsonld` nodes its `.ts` changes imply, and pastes the `KG-UPDATE: PASS` line from `bash scripts/kg-update-check.sh --check` into the PR body and merge request; it also writes `Preview: yes|no` and adds the `preview` label when a reader needs to see the change rendered. The merge manager re-runs the check on the merged tree.
- [ ] **Every new result gets its own PR, offered first (owner, 2026-12-03, verbatim: *"if child has new result(positive or negative, new proposal, etc.) it should open PR"*; narrowed by owner card 2026-12-07 18:47Z *"Ask before any math PR"*):** a sibling with a positive result, a negative result or a new proposal opens an issue (if none) and posts a decision card offering the PR; it opens the PR on the owner's tap. A PR that changes only process, tooling or docs opens without asking. Merging still needs the owner's tap or a recorded time-boxed grant.
- [ ] **Lean conjecture before wiring (owner, 2026-12-03, verbatim: *"add lean conecjture... that is a requriemetn before wiring in"*):** no Conditional row is wired into the scorecard until every assumption it rests on is a named Lean conjecture class with real content (§3b-cond of AGENTS.md; no empty `Prop` carrier, no instance).
- [ ] **Decision cards: multi-select and backups (owner, 2026-12-06, verbatim: *"In all of the questions where there were options, the siblings should try the others as backups as well. Next time siblings should use multi-select where possible."*):** a card whose options can be combined is posted multi-select, says which options exclude each other (`selection` in [`author-decision-card`](author-decision-card.md)), and after the answer the sibling does the pick, then tries the other non-excluded options as labelled backups in order and reports each result.
- [ ] **Supervision skill:** `/swarm-monitor` is a generated pointer to [`cat-harness:sdlc/skills/sdlc-core/swarm-monitor.md`](https://github.com/litlfred/cat-harness/blob/main/sdlc/skills/sdlc-core/swarm-monitor.md), a file the qou platform mount does not carry (checked 2026-12-03). Supervise with [`swarm-management`](https://github.com/litlfred/cat-harness/blob/main/sdlc/skills/sdlc-core/swarm-management.md) and [`dispatch-agent.md`](dispatch-agent.md) (its 2-minute heartbeat), loading `swarm-monitor` with `skill_fetch` only where the server serves it.
- [ ] **Interactive vs background (owner directive 2026-11-25, STRICT; [`dispatch-agent.md` §0a](dispatch-agent.md)):** Any research / derivation / open-question front that may need the owner is launched as an **interactive child session** (`mcp__claude-code-remote__create_session`), which the owner can see and steer — never as a background `Agent` the owner cannot reach. Only mechanical fronts (known procedure, one right answer) may run as background agents. When unsure, launch interactive.
- [ ] **Handoff envelope (owner directive 2026-11-25, STRICT; [`dispatch-agent.md` §0b](dispatch-agent.md)):** Every launch prompt and every `send_message` opens with PROCESS / TASK, YOUR ROLE (decides / escalates to whom) and MY ROLE (session id, reply route). Canonical rule: `cat-harness:sdlc/skills/sdlc-core/agent-handoff.md` §0 (litlfred/cat-harness#1405).
- [ ] **Swarm authorization & sizing (`swarm-management.md`):** Confirm explicit owner authorization (or in-scope `swarm-spawn` waiver) for the worker count, model tiers, and bounded CPU concurrency.
- [ ] **Disjoint worktrees & authored slices (`merge-overlap.ts`):** Assign one dedicated worktree per writer (`ws1..wsN`), with strictly disjoint authored file slices (`bun run cat merge:overlap` / `cat-harness-tools/scripts/merge-overlap.ts`). Two siblings editing the same authored file is a self-inflicted merge conflict.
- [ ] **Exactly ONE active `merge-steward` (`merge-manager-watcher.md`):** Designate at most one session to hold the `merge-steward` lane on `litlfred/qou`, and pass its agent/session ID (or queue submission instructions) to every sibling. **No sibling ever self-merges onto `main`.**
- [ ] **Idle-wait backlog pairing (`idle-backlog.md`):** Pair any sibling running long Lean or `80-dps` compute jobs (`> 5 min`) with `1–2` lightweight non-overlapping beans it can inspect/prepare while compute runs — with the strict rule NEVER to `git checkout` or `git commit` inside the active compute worktree until the witness stamp completes.
- [ ] **Hardware & git hygiene:** Enforce `LEAN_NUM_THREADS=1 RAYON_NUM_THREADS=1 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1`, `nice -n 15`, `-j 1`, `< 1 GB` RAM per worker, NEVER `lake build`, NEVER bare `git fetch origin` (always `git fetch origin main` or `git fetch origin <branch>`), NEVER delete any local or remote branch, and NEVER write to another session's bean mount; read beans with read-only `beans show <id>` from the qou checkout root (`~/space_cats/qou` on the owner's machine, the repository root in a cloud container, after `bun run cat state:mount`), and push your own bean edits with `bun folio-assistant/cat-harness-tools/scripts/branch-store.ts push --id beans`.

- [ ] **Today's content rulings in every launch prompt (owner, 2026-12-07):** (a) each result block ends proved (explanatory narrative proof plus consistent, non-vacuous Lean), a `conj:` with tracking beans, or cited to an external paper ([`qou-content-architecture`](qou-content-architecture.md) §3); (b) quantum dimensions, and vertex operators / 6j symbols never assumed to commute ([`qou-model-rulings`](qou-model-rulings.md)); (c) no history of the paper's own construction in the paper, old wording goes to fsh-guts (§4d); (d) Lean ring-first with divided powers, no fractions, no new strangler crossing including local `classical` ([`strangler-guard`](strangler-guard.md)); (e) merge method rebase, a merge commit when the rebase is refused, never squash, and regenerate `definition-index.md` with `bun scripts/gen-volume-indices.ts` rather than merging it by hand ([`qou-merge-workflow`](qou-merge-workflow.md) rules 8, 8b).

---

## 2. Core Invariants Every Sibling Must Receive at Launch

1. **Repository & Platform Skills to Read Before Acting:**
   - Local workflow & visibility: [`.claude/skills/local/continual-progress.md`](continual-progress.md), [`idle-backlog.md`](idle-backlog.md), [`watch.md`](watch.md), [`prepare-merge-auto.md`](prepare-merge-auto.md).
   - Domain-specific local skills:
     - **Lean:** [`lean-build-fix.md`](lean-build-fix.md), [`lean-generation.md`](lean-generation.md), [`lean-witness-audit.md`](lean-witness-audit.md), [`lean-substrate-numerics.md`](lean-substrate-numerics.md) (compile via `bash scripts/lean-direct-cone.sh -j 1 <Module>` or `python3 scripts/lean-library-sweep.py` — NEVER `lake build`).
     - **Compute / Witnesses:** [`compute-author.md`](compute-author.md), [`compute-audit.md`](compute-audit.md), [`witnessed-values.md`](witnessed-values.md).
     - **Monograph Prose / Voice:** [`one-voice-style-guide.md`](one-voice-style-guide.md), [`one-voice-audit.md`](one-voice-audit.md), [`language-trap-agent-audit.md`](language-trap-agent-audit.md).
   - Platform SDLC merge architecture:
     - [`cat-harness:sdlc/skills/sdlc-core/merge-manager-watcher.md`](https://github.com/litlfred/cat-harness/blob/main/sdlc/skills/sdlc-core/merge-manager-watcher.md) (`merge-manager-watch.bpmn`),
     - [`cat-harness:sdlc/skills/sdlc-core/merge-queue.md`](https://github.com/litlfred/cat-harness/blob/main/sdlc/skills/sdlc-core/merge-queue.md) (`Process_MergeTrain` + `merge-overlap`),
     - [`cat-harness:sdlc/skills/sdlc-core/merge-to-main.md`](https://github.com/litlfred/cat-harness/blob/main/sdlc/skills/sdlc-core/merge-to-main.md) (`Process_MergeToMain`),
     - [`cat-harness:sdlc/skills/sdlc-core/merge-conflict-patterns.md`](https://github.com/litlfred/cat-harness/blob/main/sdlc/skills/sdlc-core/merge-conflict-patterns.md) (`Process_MergeRefusal`).
2. **External-Reader `one-voice` Hygiene (`folio/pipeline/voice-leak-audit.ts`):**
   - **Zero internal convention labels (`Convention C` / `Convention D`)** in external-facing monograph prose (`folio/quantum-observable-universe/**/*.md` outside internal audit notes): state the mathematical convention directly (e.g., Hecke quadratic $(T_i - q)(T_i + q^{-1}) = 0$, $[n]_q = (q^n - q^{-n})/(q - q^{-1})$).
   - **Zero internal calibration codes (`CAL-1` / `CAL-2` / `CAL-3`)** in external-facing reader prose: name the physical quantities directly (electron mass $m_e$, muon-to-electron mass ratio $m_\mu/m_e$, proton-pinned $q_0$, pion decay scale), and obey `qou-exam` (report dimensionless ratios $m_p/m_e$, binding energies $B(K)$, $Q_\beta$, and splittings $\Delta_{pn}$ — never present absolute hadron masses in MeV as standalone predictions).
   - **Zero L1–L4 voice leaks:** no `Lean` / `Mathlib` / backticked repo identifiers in chapter prose outside `CODE_BY_DESIGN` appendices, no first/second person (`we`, `our`, `us`, `you`), and no `q`-dependent tokens or forward links before `sec:aether-parameter`.
3. **Anti-Fit, Zero-Float64 & Two-Step Witness SHA Stamping:**
   - `NO FITTING, EXCEPT CAL-1/2/3`; commit & push a separate `PREREGISTRATION.md` (expected outcome, what would refute it, which inputs are fixed) in its own commit **before** the probe first runs on open-gap probes; an expectation written into the probe's docstring and committed with the results does not count; `0` empirical literals in `.lean` (`scripts/known-constant-literal-audit.py`), `0` vacuous theorems (`scripts/lean-vacuous-theorem-scan.py`), `0` unresolved citations (`scripts/check-citation-keys.py --strict`), and `§7c` generic `[CommRing R]` / ordered-field + `_real` specialization (`scripts/check-sidecars.sh`).
   - `mpmath` working precision `>= 80` dps for swarm probes: 10 digits of headroom above the repository default `qou_substrate.precision.COMPUTE_DPS` (70 when measured 2026-12-03; re-measure with `python3 -c "import qou_substrate.precision as P; print(P.COMPUTE_DPS)"`), never below that default (`scripts/probe-float64-guard.py --strict --diff` clean, `scripts/word-provenance-gate.py --diff` clean).
   - **Two-step SHA stamp:** (1) commit probe `.py` first (`SCRIPT_SHA=$(git rev-parse HEAD)`), (2) run probe on a clean worktree so `wb.save(...)` stamps `commitSha == scriptCommitSha == SCRIPT_SHA` and `allPassed == true` with explicit `q0Anchor` (`"proton"`, `"muon"`, `"independent"` + `q0AnchorReason`, or `q0_comparison`), (3) commit `.witness.json` in its own commit.
4. **Never Stage the 9 `qou-v0t8` Contended Audit Witnesses or Sparse-Checkout Deletions:**
   - Running `scripts/compute-qa.py` or `scripts/precision-gates.sh` rewrites tree-measuring audit witnesses (`computations/audits/q0-anchor-consistency-audit.witness.json`, `computations/mpf-float-source-audit.witness.json`, `computations/mpf-import-time-dps-audit.witness.json`, `computations/never-raises-dps-audit.witness.json`, `computations/witness-float64-padding-audit.witness.json`, `computations/witness-raw-float64-audit.witness.json`, `computations/q0-value-drift-audit.witness.json`, `computations/no-free-parameter-certificate.witness.json`, `computations/codata-truncation-audit.witness.json`, plus `witness-value-copy-audit`, `compute-audit-scan`, `derivation-chain-audit`, `e0-calibration-audit`). **Always revert them (`git checkout -- computations/audits/ computations/*.witness.json`) on feature branches!**
   - Before every `git commit`, inspect `git status --short` and `git diff --cached --name-status` (stage explicit file paths only — never `git add -A`) so sparse-checkout missing paths (`D ...`) are NEVER staged.
5. **Queue Submission & Public-Release Fences:**
   - Create and edit GitHub issues and PRs with `gh api` REST, passing bodies as files (`-F body=@file.md`, or `subprocess.run(..., shell=False)`), so backticks are never stripped by shell command substitution. `gh issue` / `gh pr` porcelain and GraphQL are refused in cloud sessions.
   - **Siblings NEVER merge onto `main` and NEVER delete any branch (`--delete-branch` / `delete_branch_on_merge` forbidden).** Submit Ready PRs (`Closes #<issue>`, `ready-to-merge` label when owner-authorized, signed `ready: <full head sha>` comment) + 6-line merge request to the active `merge-steward`.
   - Respect public-release fences: never modify `.github/workflows/`, committee/CS-/`subscriptions/` trees, or upstream repos without explicit owner permission; never push directly to `main`.

---

## 3. Copy-Paste Template A — Spawning the Active `Merge Steward` (`merge-steward` Lane)

````markdown
You are the active **Merge Steward** (`merge-steward` lane) for `litlfred/qou` in worktree `<WORKTREE_PATH>`, reporting to Coordinator `<COORDINATOR_AGENT_ID>`.

### 1. Required Skills & Processes (Read FIRST)
1. `.claude/skills/local/prepare-merge-auto.md` & `.claude/skills/local/watch.md`
2. `cat-harness:sdlc/skills/sdlc-core/merge-manager-watcher.md` (`merge-manager-watch.bpmn`)
3. `cat-harness:sdlc/skills/sdlc-core/merge-queue.md` (`Process_MergeTrain` + `cat-harness-tools/scripts/merge-overlap.ts`)
4. `cat-harness:sdlc/skills/sdlc-core/merge-to-main.md` (`Process_MergeToMain`)
5. `cat-harness:sdlc/skills/sdlc-core/merge-conflict-patterns.md` (`Process_MergeRefusal`)

### 2. Operating Rules (`STRICT`)
- **Single writer to `main`:** You are the ONLY session merging onto `main` (under recorded owner release per `merge-to-main.md`). NEVER delete any local or remote branch (`--delete-branch` / `delete_branch_on_merge` is strictly forbidden).
- **CPU & Git discipline:** Export `LEAN_NUM_THREADS=1 RAYON_NUM_THREADS=1 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1` on every shell call; prefix `lean`/`bun`/`python3`/`cargo`/`git` commands with `nice -n 15`; pass `-j 1` to Lean sweeps; NEVER run `lake build` or bare `git fetch origin` (always `git fetch origin <branch>`). Never poll inside a turn — use reactive wakeups / scheduled backstop timers (`merge-manager-watcher.md`).
- **Overlap-Partitioned Merge Trains (`>= 2` Ready PRs queued, `Process_MergeTrain`):**
  1. Run `merge-overlap` (`cat-harness-tools/scripts/merge-overlap.ts`) to partition Ready PRs into mutually independent batches of `4–8` PRs on `merge-train/<base>-<n>`. Broadcast `hold` to pushing siblings before landing, and always broadcast `done` after.
  2. Merge admitted members onto `merge-train/<base>-<n>` in queue order (`--no-regen`) and regenerate shared additive regions **ONCE** (`computations/q0_anchor_manifest.json` additive `+0` removals, `QOU.lean` sorted imports, `folio/schema/references.ts` + `references.bib`, and `.qa.json` via `python3 scripts/qa-sidecar-agent-union.py --against <pre-rebase-ref> --apply`).
  3. Run the combined gate suite **ONCE** on the train head:
     - `python3 scripts/lean-library-sweep.py` (+ `bash scripts/lean-content-sweep.sh <changed siblings>` if content `.lean` changed; require `VERDICT: GREEN`, exit `0`, never exit `8` `INCOMPLETE`),
     - `bun run scripts/run-validate.ts folio/quantum-observable-universe` + `bash scripts/check-sidecars.sh`,
     - **KG JSON-LD check, the only red gate ([`kg-update`](kg-update.md)):** `bash scripts/kg-update-check.sh --check --base origin/main`; put its `KG-UPDATE:` line in the merge report, and eject (not fix) any PR whose nodes are stale,
     - `bun run folio/pipeline/voice-leak-audit.ts`,
     - `python3 scripts/compute-qa.py --all --base origin/main` (reverting any dirtied `qou-v0t8` contended audit witnesses if not refreshing `main`).
  4. **Red train bisect & culprit ejection (`Process_MergeRefusal`):** If a gate fails, attribute/bisect and eject ONLY the red culprit PR(s) (creating the deduplicated `Merge refused: #<n> <cause>` blocking bean + PR status comment; never edit authored code inside the train), rebuild the green members on `merge-train/<base>-<n>`, and land the green train.
  5. **Land & verify replay:** Land members in train order, verify EVERY landed member with `python3 scripts/verify-merge-replay.py --branch origin/<branch> --merged <merge-sha>` (`MISSING: 0`), run `bash scripts/publish-main-local.sh --deploy` (`post-merge-rebuild.md`) on the new `main` tip, and report merged SHAs + `main` verdict to Coordinator (`send_message`).
````

---

## 4. Copy-Paste Template B — Spawning a `Coding / Proof / Prose / Compute Sibling` (`sibling-session` Lane)

````markdown
You are **Worker <N>**, assigned to `<WORKTREE_PATH>` (`litlfred/qou`) on **`<BEAN_ID>: <TASK_TITLE>`**, reporting via `send_message` to Coordinator `<COORDINATOR_AGENT_ID>`. Active Merge Steward: `<MERGE_STEWARD_AGENT_ID>`.

### 1. Required Skills to Read Before Working
- Workflow & idle productivity: `.claude/skills/local/continual-progress.md`, `.claude/skills/local/idle-backlog.md`, `.claude/skills/local/prepare-merge-auto.md`
- Queue submission (`sibling-session` lane): `cat-harness:sdlc/skills/sdlc-core/merge-queue.md` (§"Handing a PR to the queue — the sibling session's side")
- Domain skills:
  - **Lean:** `.claude/skills/local/lean-build-fix.md`, `lean-generation.md`, `lean-witness-audit.md`, `lean-substrate-numerics.md`
  - **Compute / Witnesses:** `.claude/skills/local/compute-author.md`, `witnessed-values.md`
  - **Monograph Prose / Voice:** `.claude/skills/local/one-voice-style-guide.md`, `one-voice-audit.md`, `folio/pipeline/voice-leak-audit.ts`

- **Standing step, every PR: `.claude/skills/local/kg-update.md`.** After your `.ts` edits run `bash scripts/kg-update-check.sh`, commit the regenerated `.jsonld` nodes on the same branch, and paste the `KG-UPDATE: PASS` line into the PR body and line 5 of your merge request. Write `Preview: yes|no` in the PR body; add the `preview` label when a reader needs to see rendered content.

### 2. Strict Operating Constraints
1. **CPU & Process Cap:** Export `LEAN_NUM_THREADS=1 RAYON_NUM_THREADS=1 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1` on EVERY shell invocation; prefix `lean`/`bun`/`python3`/`cargo`/`git` with `nice -n 15`; pass `-j 1` to `lean-direct-cone.sh` / scripts; `< 1 GB` RAM; NEVER launch parallel `&` jobs; NEVER run `lake build`.
2. **Git, Branch & Sparse-Checkout Safety:**
   - Work strictly inside `<WORKTREE_PATH>` on `<BRANCH_NAME>` off `origin/main` (`nice -n 15 git fetch origin main && git checkout -B <BRANCH_NAME> origin/main` — NEVER bare `git fetch origin`, NEVER delete or overwrite existing branches, NEVER pass `--delete-branch`).
   - Stage explicit file paths only (`git status --short` + `git diff --cached --name-status` before every commit so sparse-checkout `D ...` paths are NEVER staged). Read beans with read-only `beans show <id>` from the qou checkout root (`~/space_cats/qou` on the owner's machine, the repository root in a cloud container); push your own bean edits with `branch-store.ts push --id beans`.
   - Push after every logical file/step (`continual-progress.md`). While waiting on long compute (`> 5 min`), advance your non-overlapping `/idle-backlog` beans (`<IDLE_BEAN_IDS>`) in scratch without calling `git checkout` or `git commit` in `<WORKTREE_PATH>` mid-run!
3. **Anti-Fit, `one-voice` External-Reader Hygiene & Two-Step Witness Stamping:**
   - **`NO FITTING, EXCEPT CAL-1/2/3`:** Commit & push a separate `PREREGISTRATION.md` in its own commit before the probe first runs on open-gap probes (a docstring committed with the results does not count); `0` empirical literals in `.lean` (`known-constant-literal-audit.py`), `0` `sorry` / custom `axiom`s, `0` vacuous theorems (`lean-vacuous-theorem-scan.py`), `0` unresolved citations (`check-citation-keys.py --strict`), `§7c` generic `[CommRing R]` / ordered-field + `_real` bridges (`check-sidecars.sh`).
   - **External-reader `one-voice` (`voice-leak-audit.ts`):** Zero internal `Convention C` / `Convention D` or `CAL-1/2/3` codes in external-facing monograph prose (state the mathematical convention and physical quantities directly; report dimensionless mass ratios / $B(K)$ / $Q_\beta$ / $\Delta_{pn}$ per `qou-exam`, never absolute hadron MeV masses as predictions; zero L1–L4 `Lean`/identifier/first-person/reading-order leaks).
   - **Zero float64 & Two-Step Witness SHA Stamp:** `mp.dps >= 80`, i.e. 10 digits above `qou_substrate.precision.COMPUTE_DPS` (70) and never below it (`probe-float64-guard.py --strict --diff` clean, `word-provenance-gate.py --diff` clean). Commit `.py` probe FIRST, run against clean HEAD so `commitSha == scriptCommitSha` and `allPassed == true` with explicit `q0Anchor`, then commit `.witness.json`.
   - **Revert `qou-v0t8` Contended Audit Witnesses:** After running `compute-qa.py` or `precision-gates.sh`, ALWAYS run `git checkout -- computations/audits/ computations/*.witness.json` so none of the 9 contended tree-measuring audit witnesses are ever staged on your branch.
4. **Ready PR & Merge-Steward Handoff (NEVER Self-Merge):**
   - Open a linked GitHub issue and Ready PR with `gh api` REST (cloud sessions refuse `gh issue` / `gh pr` porcelain and GraphQL): `gh api repos/litlfred/qou/issues -f title=... -F body=@issue.md` and `gh api repos/litlfred/qou/pulls -f title=... -f head=<BRANCH_NAME> -f base=main -F body=@pr.md`. Passing the body as a file keeps backticks intact; `Closes #<issue>`, all `- [x]` checked. Mark a draft ready with `gh api -X POST repos/litlfred/qou/pulls/<n>/ccr/ready_for_review`.
   - If owner-authorized for queue submission, apply `ready-to-merge` and post signed `ready: <full head sha>` on the PR, then `send_message` the **6-line merge request** (`1. PR #<n> + URL`, `2. Closes #<issue> + bean ID`, `3. Branch + ready: <full head sha>`, `4. Authored files touched`, `5. Local QA gate verdicts`, `6. Overlap / ordering notes`) to Merge Steward `<MERGE_STEWARD_AGENT_ID>` and report results to Coordinator `<COORDINATOR_AGENT_ID>`!
````
