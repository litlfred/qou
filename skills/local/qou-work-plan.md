---
name: qou-work-plan
description: "Beans are the tracker and GitHub issues are intake only: the branch-mounted beans store, priorities, claiming, and closing rules for qou."
roles: [collaborator]
input: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/target.schema.json
output: https://litlfred.github.io/bootstrap/v0/schemas/skills/shared/message.schema.json
---

# QOU work-plan policy (beans)

> Moved verbatim from qou `AGENTS.md` (issue #10342, 2026-11-29). Relative links are rebased to this file location.

## Agent work-plan policy (STRICT)

> **🟥 NEVER DELETE A BEAN (owner ruling 2026-12-03).** The beans branch is a KG store:
> no agent deletes anything from it without the owner's explicit consent. Do not run
> `beans delete`; set the bean to `scrapped` with a body note naming what superseded it.
> Retired files go to fsh-guts, the Recycle Bin. Skill:
> [`fsh-guts-recycle-bin`](fsh-guts-recycle-bin.md).

> **🟥 BEANS ARE THE TRACKER; GITHUB ISSUES ARE INTAKE ONLY (owner ruling 2026-11-27).**
> Every work item an agent plans, claims, works or closes is a **bean** on the beans
> branch, managed with the `beans` CLI and pushed with `branch-store.ts push --id beans`.
> Do **not** open a GitHub issue to track your own work, and do not make a session epic
> an issue. GitHub issues are the **submission channel** for the owner and for reviewers:
> when one arrives, mirror it into a bean that cites the issue number (check before you
> create), work the bean, and close the issue from the bean's result. Ledger row:
> [`owner-rulings.md`](../../docs/coordination/owner-rulings.md), 2026-11-27. KG node:
> [`req:agent-workflow`](https://github.com/litlfred/cat-harness/blob/main/skills/requirements/agent-workflow.json) `#beans-primary-tracker`.

Every session must run from a **prioritized work-plan** maintained
as **beans** — the [`beans`](https://github.com/hmans/beans) CLI
flat-file issue tracker (data under `beans/defs/`; install via
[`cat-harness-tools/scripts/install-beans.sh`](https://github.com/litlfred/cat-harness-tools/blob/main/scripts/install-beans.sh)). See
[`.claude/skills/local/todo-manager.md`](todo-manager.md)
and [`.claude/skills/local/bean-coordination.md`](bean-coordination.md).
The plan is the agent's source of truth for "what next" — not the
user's last message, not the most recently mentioned file.

> **🟧 BEANS ARE BRANCH-MOUNTED, NOT ON MAIN (owner ruling 2026-10-10,
> re-confirmed 2026-11-15; issue #7642).** `beans/` (`beans.json` + `defs/`)
> lives on the branch `cat/cat-harness/beans`, declared in `qou.json` as
> `source: {kind: branch, keyedBy: tip}`, and is gitignored on main. The
> SessionStart hook (`scripts/mount-fsh-guts.sh`) installs a light subset of
> the platform if it is absent (`scripts/mount-platform-lite.sh`: about 20 s,
> 165 MB, against 1.7 GB for the full setup) and mounts `beans/` with
> `state:mount`. Note `branch-store.ts push` has no `--dry-run`: an unknown
> flag is ignored and the push happens. There is **no read-only
> fallback** (owner, 2026-11-15). By hand:
> `bash .github/mount-from-lock.sh && bun install && bun cat-harness-tools/scripts/state-mount.ts`.
> The `beans` CLI works on the mount unchanged, because `.beans.yml` still says
> `path: beans/defs`. **A bean edit is no longer a commit in your PR.** Push it
> back with `bun cat-harness-tools/scripts/branch-store.ts push
> --id beans`. That is a splice with `expect`; it never forces, and two writers
> of one file get `conflict`, so re-read and retry. The CLI never pushes, so an
> edit you have not pushed is lost when the container goes. If the mount
> failed, an empty `beans list` means the work plan is **unreachable**, not
> that there is no work. Every `beans/defs/...` path below names a file in the
> mount.

> **Migration note (2026-06-19).** Beans **supersede** the older
> `TodoWrite`-tool / `todos/*.json` work-plan mechanism. Wherever this
> document still says *"TodoWrite list"* / *"todo list"* below, read it
> as *"create / maintain beans"* (`beans create "<title>" --type task`,
> `beans update <id> --status in-progress|completed`). The
> `beans ≠ sidecars` rule holds: QA / `.qa.json` / `.witness.json`
> queues are **not** converted into beans. (Part of the qou side of
> the Folio-Assistant Infrastructure Migration — the `miga` epic.)

> **A bean is an APPEND-ONLY ledger, and concurrent appends collide on
> essentially every landing (measured 2026-09-13).** *(Since the beans
> branch mount (issue #7642), beans are no longer merged through PRs, so the
> merge-time collision below no longer happens on `main`. A concurrent write
> now surfaces as `conflict` from `branch-store.ts push --id beans`. The record
> below is kept as history, and `bean-append-merge.py` is only for a branch
> cut before the mount.)* `main` takes **169
> commits / 24 h**; `beans/defs/qou-brng--…` is touched by **9** of them and
> `beans/defs/qou-zlra--…` by **6**, so a branch that appends to `qou-brng`
> goes un-mergeable roughly **every 2.7 h**. In the #7237 / #7245 /
> #7251 / #7253 cluster, **four of the five collision surfaces were
> these two files** — no content, no Lean, no compute — and `qou-brng`
> conflicted three times in about forty minutes, twice while the
> previous resolution was being committed. Clearing them ahead of merge
> is not winnable by hand; resolve **at merge time** with
> [`scripts/bean-append-merge.py`](../../scripts/bean-append-merge.py), which
> keeps `main` byte-for-byte, appends the branch's note verbatim, takes
> the later `updated_at`, and asserts `len(merged) == len(main) +
> len(note)` so nothing is invented. It **refuses** (exit 2, markers left
> intact) unless BOTH sides are pure appends — an edit to existing text
> is a real conflict and stays a human's job.

1. **Start a bean list at session start.** As soon as you have
   enough context (after reading the user's first request, the
   SessionStart hooks, and the current branch / PR state), create a
   session **epic** bean plus child task beans decomposing the
   requested work (`beans create "Session: <branch/goal>" --type
   epic`; one `--type task` per concrete step). If the request
   is one trivial task, you may skip — but any time there are ≥ 2
   distinct steps, create the beans.

   **🛑 `--type epic`, NOT `--type milestone` (corrected 2026-09-26 on owner
   instruction).** This line said `milestone` until then, and following it
   ~291 times is why `milestone` stopped meaning anything here: cat-harness's
   hierarchy is `milestone -> epic -> feature -> task/bug`, where a
   **milestone is an owner-level goal** — the platform's own tracker has
   **three**, from "the owner's goals" — while a session is a work-tranche,
   which is what an `epic` is. qou had **374** milestones, 291 of them
   `Session: …`, so the roadmap had ~291 roots and `check-bean-parents`
   reported **1910 problems / 2305 open (83 %)**. The 291 were retyped to
   `epic` in the same commit as this edit (`milestone` 374 -> 49).

   **Do NOT "fix" this by using `--type task` instead.** That was the first
   instinct and it is measurably worse: `ROOT_TYPES = {milestone, epic}`, so a
   parentless task is an orphan, and `task` is not a legal parent — measured
   on the 291, a `task` retype would have created **66 new orphans** and left
   **148 open children illegally parented** (`task beans can only have
   milestone, epic, or feature as parent, not task`). `epic` costs nothing:
   children stay legally parented and the bean stays a legitimate root.

   **Check before you create (STRICT).** `beans create` is **not**
   idempotent — it mints a fresh ID on every call and dedupes on
   nothing, so re-entering this step duplicates the entire plan
   instead of no-op'ing. Before **every** `beans create`, including
   the session milestone, run the exact-title existence check in
   [`local/todo-manager` §Check before you
   create](todo-manager.md); on a match, claim
   the existing bean with `beans update <id> --status in-progress`
   rather than creating a second one. History: an unguarded re-run of
   this very step ~980 times on 2026-08-04 produced **14,688**
   duplicate beans — 92 % of every open bean — which starved the
   §4 idle-backlog policy of signal, left an already-proved core at
   `todo`, collided with the IDs of 15 real beans, and corrupted a
   later agent's corpus-grep badly enough to nearly land a false
   correction in a PR body (bean `qou-2ryn`).

   **Name the block in `targets:` (owner, 2026-12-27).** A bean about
   one or more content blocks lists their labels in its front matter
   (`targets:\n    - 'def:foo'`), so the block's 🐞 Bugs tab on the
   site links it. This binds authoring and agentic review alike; the
   rule and its format are in the platform `todo-manager` skill,
   §"A work item about a content block names it in `targets:`". On
   2026-12-27 the 478 open beans that named a block were backfilled.

2. **Queue, do not pivot.** When a new request, review comment, or
   sibling-PR ask arrives mid-session, **append** it to the plan in
   priority order — do not abandon the in-progress task. Pivot only
   when the user explicitly says so ("stop", "drop that", "switch
   to X first"). Inferred urgency is not enough.

   > **Stalled-claim takeover (standing policy, 2026-08-15).** Assume
   > agents can stall — a container is reclaimed, a session dies, a
   > branch is abandoned mid-task. A bean at `in-progress` whose
   > **backing branch has had no new commit for > 3 h** is presumed
   > abandoned and MAY be taken over. **Scope (read or you will clobber
   > live work):** this applies ONLY to the branch backing a *live
   > in-progress bean* — NOT to the thousands of long-idle `claude/*`
   > branches, which are permanently stale and are never takeover
   > targets by age alone. Before taking over: confirm the branch is
   > genuinely stale (last commit > 3 h AND no newer PR activity / no
   > in-flight CI — a long build is not a stall), re-claim the bean with
   > a `--body-append` noting the takeover + the stale branch's last
   > SHA, and continue from that branch's tip or from `main` — **never
   > force-push over a sibling's branch.** This is the one sanctioned
   > exception to "never touch a sibling's claim". Protocol:
   > [`local/todo-manager` §Stalled-claim takeover](todo-manager.md).

3. **Say which bean you are on — every turn.** Claiming a bean records
   the work; *reporting* it is what lets the user steer and a sibling
   session avoid you. Both are required.

   **When you begin work on a bean**, open that turn by naming it and
   what you are attempting — before the first tool call, not after the
   work lands:

   > **Starting `fwr7`** — retargeting the seven edges the forward-ref
   > arc left alone, because the edge is wrong rather than the block's
   > position.

   **End every turn** with the beans you touched and what is next. One
   line each, **up to 50 words** — enough to act on without opening the
   file:

   > **Beans**
   > - **worked** `fwr8` — Re-baselined both endpoints with the fixed
   >   parser: the arc is 274 → 195, not 274 → 192. Corrected my own
   >   claim that the start was understated; only post-mid-arc figures
   >   are short by 3.
   > - **next** `fwr7` — Retarget seven mis-aimed edges. Two are now
   >   confirmed detangler findings rather than reader reports, which
   >   raises their priority.

   What makes the report worth reading:

   - **A name and five words is not a synopsis.** Say what changed, or
     why the next item is next. "Retarget seven edges" is a title;
     "two are now confirmed findings, which raises their priority" is
     a reason.
   - **"Next" is your judgement, not a fact.** Beans carry no priority
     order beyond what an agent asserts — so say why, and expect to be
     overruled.
   - **Prefix across repos** (`qou/fwr7`, `fa/fsl7`) when a turn spans
     both this repo and folio-assistant.
   - **Report unclaimed work as unclaimed.** If you did durable work
     without a bean, say so and open one. That omission is the failure
     this exists to catch — a manifest-parser bug was found, fixed,
     tested and merged before anyone noticed it had never been claimed.
   - **The 50-word cap is a cap on the LEDGER, not on the turn.** It
     bounds this bean-status block so the author can scan it — it is
     never a budget for the substantive report of what you found, which
     is governed by **Terse ≠ compressed** in §User accessibility above.
     A turn that measured something puts the claim, the evidence, the
     implications and the options in the body of the reply, and uses
     these lines only to say which beans that touched.

4. **Parallelize independent tasks.** When two queued tasks have no
   dependency between them (e.g. one Lean fix + one .md edit on
   different blocks), batch them into a single response with
   parallel tool calls. Use background `Agent(run_in_background=true)`
   for independent research / triage that does not block the
   foreground task.

   **Research fronts are interactive child sessions, not background agents (owner directive 2026-11-25, STRICT).** A background `Agent` cannot be steered by the owner. Any research / derivation / open-question front that may need the owner's input is launched as an interactive child session (`mcp__claude-code-remote__create_session`) that the owner can see, talk to, and that asks the owner at forks. Background agents are only for mechanical work with one right answer. When unsure, launch interactive. Procedure: [`dispatch-agent.md` §0a](dispatch-agent.md).

5. **Work the queue while idle.** When you are waiting on a
   long-running script, a background agent, a Lean build, or a CI
   run, pull the next pending todo and work on it. Never just sleep
   or poll. (Exception: if the only remaining todos depend on the
   in-flight task, idle and wait for the notification.)

   **Long-compute logging discipline (2026-05-20):** any background
   Python script expected to run > 5 minutes (mass table beyond
   ⁴He, A-operator extracts at H_9+, joint-tower SDP, PSLQ basis
   > 30, anything calling `markov_peel.tr_M_atomic` with A ≥ 4)
   **must** be launched with progress logging enabled and a teed
   log file:

   ```bash
   python3 -u script.py 2>&1 | tee /tmp/<script>.log
   ```

   `-u` defeats stdout buffering; `tee` captures the log for
   post-hoc bottleneck inspection. The script itself must emit
   periodic progress lines (every ~10 sec or ~5% of work) including
   wall elapsed + ETA. **When the script ends silently with 0-byte
   output and no completion notification within expected window**,
   assume it crashed — re-launch with stricter logging, do not
   silently abandon. Always report bottlenecks in the end-of-task
   summary ("⁶Li at H_{18} took 18 min wall, dominated by
   markov_peel.tr_M_atomic"). Full discipline:
   [`.claude/skills/local/compute-audit.md §Long-compute logging
   discipline`](compute-audit.md).

   **5-minute idle trigger (2026-05-19).** If you have produced no
   substantive output for > 5 minutes (just TICK heartbeats or
   empty acks), start processing backlog automatically — do not
   wait for the user to prompt. Walk this priority order:

   1. **Current session todos** (TodoWrite list for this session).
      Top of the queue first.
   2. **Current PR todos** — the open PR's body checklist + any
      unresolved review-comment threads on the branch's PR.
      `mcp__github__pull_request_read get_review_comments` is the
      authoritative source; `mcp__github__pull_request_read get`
      gives the body's test-plan items.
   3. **Integration-watcher requirements** — the active watchers'
      queue items (`beans/defs/proof-integration-watcher-queue.json`,
      `beans/defs/canonical-watcher-queue.json`,
      `beans/defs/compute-integration-watcher-queue.json`,
      `beans/defs/detangler-integration-watcher-queue.json`). Prefer
      items whose `block_or_script` overlaps the current PR's
      scope (e.g. the same chapter or the same Python/Lean file).
   4. **Refresh stale sidecars + witnesses** (added 2026-06-03).
      The QA pipeline depends on `*.qa.json` sidecars and
      `computations/*.witness.json` files staying
      in sync with the source they audit. Sidecars are stale
      when `criteria.<crit>[-1].field_hash.{md,ts,lean}` (not the
      top-level `source_hashes`, which can lag behind current entries) or
      `criteria.<crit>[-1].reviewer.script_hash` (both 12-char
      SHA-256 prefixes) drift from the current file contents;
      refresh by deleting the stale `criteria.<crit>` entry from
      the `.qa.json` and running
      `bun run cat-harness-tools/pipeline/qa-sweep.ts <path> --only <crit>`
      (path corrected 2026-11-15: `content/pipeline/` no longer exists in the
      platform. It takes ONE path per call — extra paths are ignored silently.
      At platform pin `b61e856` it does not load at all: the pinned
      `folio-assistant-sci` layer still imports `cat-harness/schemas/kg/cat-harness`,
      which moved to `cat-harness-tools/schemas/`. See bean `qou-4jhp`)
      (single canonical invocation; use `/integration-audit
      <axis>` to batch a whole axis). Witnesses are stale when
      `witness.scriptHash` (SHA-256 prefix of producer file
      content) drifts from a freshly-computed hash of the current
      producer. **Do NOT treat `witness.scriptCommitSha` drift as
      staleness** — rebase-merge (rule 8) rewrites every branch
      commit sha, so that field is stale-on-arrival for any
      producer committed on a branch and no branch-side refresh
      can fix it (the merge *is* the rewrite). It is informational
      provenance only; the enforcement paths already ignore it
      (`witness_dependency_drift.py` keys self-staleness on
      `scriptHash` alone; `witness.py` masks `scriptCommitSha` in
      `_EPHEMERAL_META_FIELDS`). Measured cost of the old wording:
      two false positives and zero true positives on the
      reliably-measurable sample — i.e. it spent the idle-pass
      witness budget on producer re-runs that fix nothing. Never
      mass-refresh the field; it would be correct only until the
      next merge (bean `qou-wsha`). Refresh genuine `scriptHash`
      staleness by re-running the producer with
      `2>&1 | tee /tmp/<script>.log` per the compute-audit
      long-compute logging discipline. **Diff the producer first**
      (`git diff <witness.commitSha> -- <producer>`): `scriptHash`
      is a whole-file hash, so a comment- or docstring-only edit
      drifts it while the recomputed payload is byte-identical.
      This is a far weaker false-positive class than
      `scriptCommitSha` — it needs a real edit, not merely a merge —
      but it is the same waste when the producer is expensive. Cheap
      probes: just re-run. Long-compute producer with a comment-only
      diff: claim it as a bean rather than spend the idle pass
      recomputing numbers that cannot change. Worked case:
      `canonical-ordering-dof` drifted `87418d646ff1` →
      `894cafe018ee` on +21 lines that are **all comment**
      (bean `qou-zv2l`). Cap at ≤ 10 sidecars /
      ≤ 3 witnesses per idle pass. Every refresh that changes a
      sidecar or witness gets a `chore(qa-sweep|witness)` commit
      naming the producer + criterion + count. Full discipline:
      [`.claude/skills/local/integration-watcher.md
      §0b-idle-time-backlog-policy-5-minute-trigger`](integration-watcher.md#0b-idle-time-backlog-policy-5-minute-trigger).
      This sits above cross-cutting cleanups because stale
      sidecars mislead all four watcher children's reads.

      **Before spending the witness half of that budget, run
      [`witness_staleness_triage.py`](../../computations/witness_staleness_triage.py)
      — measured, the answer is usually "spend it on sidecars instead."**
      It normalises both producer versions through `ast.unparse` (comments,
      docstrings and formatting gone) and reports which drifts can actually
      move a number. Re-measured three times across 1564 commits of `main`,
      **zero** of ~700 self-stale witnesses were safe to refresh.

      > **Re-measured a FOURTH time 2026-08-30 on `main` `655a80ee84d`, and the
      > answer is unchanged where it matters: `cosmetic = 0`.** The denominator
      > and the split both moved, so quote these rather than the figures above:
      > **559 decided** (was 628 in the committed witness), **substantive 186 /
      > 33.3 %**, **rewritten 309 / 55.3 %**, **unresolvable 60**,
      > `cosmetic_import_cone_drift` **4**. So the standing advice holds on a
      > fourth independent run — **not one self-stale witness in the corpus is
      > safe to refresh**, and an idle pass should spend its budget on sidecars.
      > Recorded in `computations/witness-staleness-triage.witness.json`.
      >
      > **FIFTH run, 2026-09-07, and `cosmetic = 0` again — but one bucket
      > MORE THAN DOUBLED and it is the one that matters.** Quote these:
      > **603 decided**, **substantive 205 / 34.0 %**, **rewritten 333 /
      > 55.2 %**, **unresolvable 55**, `cosmetic_env_differs` **1**,
      > `cosmetic_import_infra_only` **0**, `cosmetic_strips_provenance` **0**,
      > `unparseable` **0** — and **`cosmetic_import_cone_drift` 4 → 9**.
      >
      > The headline is stable across five runs and ~5 weeks: **zero self-stale
      > witnesses are safe to refresh**, so an idle pass still spends its budget
      > on sidecars. The *interesting* movement is that import-cone drift is the
      > only growing bucket, and it is the one whose own label records
      > "measured 2/2 moved" — a producer whose source is byte-stable while a
      > NUMERIC-bearing module it calls changed. Those 9 are not "safe to
      > refresh"; they are the opposite, the cases where a re-run is *expected*
      > to move a number, and they are invisible to the `git diff <producer>`
      > check AGENTS.md tells you to run. Everything else held its proportion
      > (substantive 33.3 → 34.0 %, rewritten 55.3 → 55.2 %), so this is not
      > drift in the denominator.
      >
      > Bean `qou-e9pp`, whose own record stopped at the third run
      > (2026-08-19) and whose title still reads "~700 self-stale witnesses"
      > against a decided population that has been 559–628 for a month.

      Source-
      identical is necessary but not sufficient, and the two extra gates are
      the ones that bite:

      - **Import-cone drift — the one that actually bites.** A producer's own
        source can be byte-stable while the module it *calls* changed.
        Measured: `binding_canonical.py` is source-stable across its drift
        window, yet `tr_M_atom` moved `0.388 -> 0.575` (48 %) because
        `tr_m_atom_via_transfer.py`, which computes that quantity, changed.
        A file-local `git diff` cannot see this — use
        [`witness_import_cone_staleness_audit.py`](../../computations/witness_import_cone_staleness_audit.py),
        or the one-hop check the triage script now runs.
      - **Environment (hazard, not yet measured here).** A producer *may*
        branch on what is installed. I originally reported the
        `binding_canonical` 48 % as an instance of this; **that was wrong** —
        re-run with `pyhecke_native 0.9.0` and every recorded package matched,
        it reproduces the committed value byte-identically. Still worth
        checking the witness's `environment` block before re-running, but this
        corpus has not yet produced a confirmed case.
      - **Bare producers.** Some producers never emit provenance; the
        `scriptHash` / `commitSha` on disk was added downstream. Re-running
        one *deletes the field this audit keys on* (measured: 15 keys in, 7
        and 9 out). Fix the producer to emit provenance first.

      **A `substantive` verdict over-flags — but by ~27 %, not the 61 % this
      text used to claim. CORRECTED 2026-08-23.** The old figure (39 % move,
      28 of 72) was measured PER WITNESS, and the queue was then 268 witnesses
      over only 146 producers with **119 of them from one producer**. So one
      "did not move" fact was counted ~119 times and dragged the rate down.
      **Do not quote 39 %.**

      **MEASURED, third attempt: 58 % move, so `substantive` over-flags by
      ~41 %.** Full sweep, all **152 producers**, baselined from git and
      calibrated against three hand-verified answers before it was trusted:

          completed (rate denominator)   128
            moved, substantive field      74   -> 58 %
            moved, noise only              2
            identical                     52
          excluded: 14 crashed, 10 timed out

      **Both earlier figures were wrong, in opposite directions, and both were
      mine.** 39 % (implying 61 % over-flag) came from PER-WITNESS sampling when
      119 of 268 witnesses shared one producer, so a single "did not move" fact
      counted ~119 times. 73 % (implying 27 % over-flag) came from a
      CONTAMINATED BASELINE: the sweep snapshotted `before` from the working
      tree it was itself mutating, and producers write sibling witnesses. Two of
      three spot-checked MOVED verdicts under that method were false.

      **Baseline from git** (`git show origin/main:<witness>`), never from a
      tree your own sweep writes to. That single change turned both known false
      positives back to IDENTICAL while leaving the known true positive intact.

      **CORRECTED 2026-08-24: 2 producers are genuinely broken, not 14.** This
      text said "16 % cannot complete at all — 14 crash". That figure was my
      harness, not the corpus, and it took six separate defects to unwind:

      - **2 needed `computations/` on `PYTHONPATH`**; one exits 0 with it.
      - **1 passed only in isolation** — a sweep that already set `PYTHONPATH`
        still misclassified it, so the runner carried order-dependence.
      - **1 uses REPO-ROOT-relative paths**; the sweep ran everything with
        `cwd=<producer dir>`, so any root-relative producer looked broken.
      - **4 exit non-zero BY DESIGN**, and this is the one worth internalising:
        a non-zero exit is not a defect. `low_isotope_mass_table` refuses when
        precision would fall below the committed `target_dps`;
        `qbeta_braid_nf_sdp_offset_probe` refuses because `mp.lu_solve` would
        *not* raise and running on "would publish laundered numbers". Both are
        guards working correctly, and both explain themselves on **stdout** —
        which a stderr-only harness never sees. Two more
        (`alpha_em_b2_bring_period_matrix_probe`, `rho_k_h3a_refinement`)
        **write their witness successfully** and only then exit non-zero, on an
        environment check and on DeprecationWarnings respectively.
      - **2 were real and are fixed** (mpf-formatting, PR #5615).

      - **1 raises its guard instead of exiting** — `qbeta_habiro_phase5q_dn`
        `_refactorize` dies on `AmDifferenceInvalid`, a `ValueError` subclass
        `habiro_coefficients_atomic` defines for exactly this: *"raised when
        a_m-differencing would silently build the wrong object"*. The message
        even names the correct route (`trace_diff_numerator`) and the beans
        (`qou-0ndb` / `qou-lnog`). **A traceback is not proof of a defect
        either** — a refusal implemented as a raised domain exception is
        indistinguishable from a crash by shape alone. The discriminator is
        whether the exception type is one the producer's own cone defines.
        This one cost me a wrong entry in the list below, in the very text
        warning that a non-zero exit is not a defect.
      - **2 were real and are fixed** (mpf-formatting, PR #5615).

      So a producer-runner must: set `PYTHONPATH`; skip scripts declaring
      required positionals; clean the tree **before** each run as well as after;
      try **both** `cwd=<producer dir>` and `cwd=<repo root>`; capture
      **stdout as well as stderr**; check for a **traceback** rather than
      trusting the exit code; and then check whether that traceback's exception
      type is a **guard the corpus defines**. Without all seven its verdicts are
      about itself.

      **🛑 But requirement one MASKS a whole defect class, and the "2 real
      defects" figure below cannot see it (added 2026-08-29, bean `qou-0e1t`).**
      Setting `PYTHONPATH` is necessary for the runner to reach the corpus's
      bare-name imports — and it is exactly what hides a script whose
      `import _path_bridge` precedes the `sys.path` bootstrap that resolves it.
      `_path_bridge` lives in `computations/`; a script in a cluster subdir has
      `sys.path[0]` set to its own directory, so that import fails unless the
      parent is already on the path. **Measured on the SAME file at the SAME
      commit, varying only the environment:** without `PYTHONPATH`,
      `ModuleNotFoundError: No module named '_path_bridge'`; with
      `PYTHONPATH=computations`, 4/4 checks pass and the witness is written.
      **Six such scripts were live on `main`** — among them
      `qbeta_d_frame_trace_baseline_probe`, whose `gap_over_ladder_ratio =
      92.1058` the Δ fork-pricing probe calibrates against — and none appears
      in the "2 real defects" list, because the runner that produced that list
      set `PYTHONPATH` by its own rule. So read that 2 as *"2 that survive a
      PYTHONPATH-equipped runner"*, not as *"2 that a user can run"*.

      The fix is at the script (move the import after the bootstrap, per
      `_path_bridge`'s documented USAGE), and the guard is
      [`computations/audits/path_bridge_bootstrap_audit.py`](../../computations/audits/path_bridge_bootstrap_audit.py),
      which narrows by pattern but **decides by executing each candidate with
      `PYTHONPATH` stripped**. Its own count was 28 before it was corrected to
      6: the first pass matched only `sys.path.insert(` and missed
      `sys.path[:0] = [...]` — 22 false positives from one unknown spelling,
      the same detector-blindness class as everything else in this section.

      **The 2 real defects**, re-verified against `main` on 2026-08-24:
      `su4_1111_markov_trace_probe` (`scipy.sparse` rejects `dtype object` — an
      `mpf` reaching a sparse matrix) and `qbeta_habiro_element_probe`
      (`TypeError: 'NoneType' object is not subscriptable`).

      **`hadron_knot_table` does NOT crash; it is very slow — and getting to
      that took two wrong turns of mine, in opposite directions.**

      First I wrote that it "runs, slowly" on the strength of a **timeout**
      after three `A=1` atoms with no traceback. A timeout is not proof of
      success; that claim had no evidence behind it, whatever its merits.

      Then I retracted it, on the sibling bean `qou-q7lf`, which reports a
      **second** scipy-sparse boundary in
      `hecke_core_legacy.unified_iterative_correction` reached via
      `binding_energy` at `A ≥ 2`. **That bean is stale.** Its last update is
      2026-08-23T23:08; `da645cf0f32` ("the sparse crossing loop died on mpf
      coefficients") and `46dcfc62a57` landed on 2026-08-24 and fix exactly
      that site. The live code computes `exact_chain` **before** the loop,
      routes an exact chain off scipy entirely, and accumulates over σ's
      nonzeros in COO — `O(dim·nnz)`, the same complexity the float64 branch
      gets from sparse BLAS — rather than coercing `c`/`d` to float, which its
      own comment refuses by citing this file.

      So: **a sibling's bean is not a primary source either.** The corpus-grep
      discipline this document states for source-file `## Status` notes —
      *"not authoritative: the corpus is the source of truth"* — applies to
      beans verbatim, including beans written by other agents that look
      authoritative because they are specific and recent. I applied that rule
      to my own claims all session and suspended it for someone else's.

      Measured on `main` 2026-08-24: the three `A=1` atoms complete, then
      deuterium — the first bound atom — ran for a **full 50 minutes and was
      killed by its own timeout** (`exit 124`), with **zero tracebacks**. It
      neither crashed nor finished.

      Keep the two claims separate, because this is the same signal that
      started the whole confusion. **"Does not crash" is established by the
      code**, above: an exact chain provably never reaches a scipy call, so
      there is no boundary left to die at. The 50-minute run **corroborates**
      that and is not what proves it — a timeout still could not have proved
      it, and a crash at minute 51 would not be excluded by any run. What the
      run *does* establish on its own is the **cost**: > 50 min for one bound
      atom of nineteen. Budget accordingly, and do not expect the table to
      finish.

      The 10 timeouts are a 240 s budget artifact and may simply be
      long-compute; re-run with a real budget before calling any of them
      broken — and, per the paragraph above, before calling any of them fixed.

      Two lessons in the measurement itself, both worth more than the number:
      **mask volatile keys or you measure your own harness** — `timestamp`,
      `elapsed_seconds`, `measured_at`, `start_time_monotonic` and the
      `/invocation/*` block all change every run; and **record WHICH fields
      moved**, so a mask gap is re-classifiable from the checkpoint instead of
      costing another full sweep. Both errors were made here before being
      caught, the first one twice.

      So re-run to decide, and expect roughly 1 in 4 to be a false alarm rather
      than 3 in 5. Sample is 49 of 152 producers; timeouts and crashes are
      excluded from the rate.

      **Producers write SIBLING witnesses.** The isotope producer rewrote 21
      `canonical-isotope-witness-Z*.json` files that the sampler never targeted.
      Anything that re-runs producers to compare must restore the whole
      `computations/` tree afterwards, not the one file it was looking at, or it
      leaves a dirty tree that reads as real work.

      And ~49 % of the backlog is `rewritten` (**55.3 % as re-measured
      2026-08-30**; see the fourth-run note above) — the recorded `commitSha`
      resolves to nothing. **This text previously named rebase-merge as the
      cause; that is confirmed for only 46 of 376.** Agent clones here are
      **shallow**, so a sha can be missing merely because the history was never
      fetched. Split on the shallow-boundary date, 46 witnesses were computed
      after it (sha was in the fetched window ⇒ genuinely rewritten) and 330
      before it (**cause undetermined**). Do not repeat the stronger claim, and
      note a direct `git fetch origin <sha>` cannot settle it — GitHub refuses
      arbitrary-sha fetches regardless of whether the object exists. This is
      the same effect the
      `scriptCommitSha` ruling above describes, one field over: **"diff the
      producer first" is unrunnable for half the queue**, and hand-patching
      the sha (13 such commits on `main` in one 8-day window) buys only the
      interval until the next merge.
   5. **Cross-cutting cleanups** — bare-URL `-- Ref:` upgrades,
      `validate-bib` deferred items, glossary backfills, doc
      currency. Lowest priority because they're not gated on any
      in-flight work.

   "Substantive output" means: a new commit, a meaningful chat
   response (not a TICK ack), or a tool call that advances a
   queue item. If the only thing in the window is monitor TICKs
   and "pause-mode TICK" acks, you are idle and the trigger
   fires.

6. **Update the plan when upstream lands.** The session-start hook
   arms `local/watch` on `origin/main` (and `local/coordinate`
   triages sibling PRs). Whenever a `<github-webhook-activity>` or
   watcher event reports a new commit / PR / review comment that
   affects this branch, walk the §3 watch checklist; if the result
   is "queue work", insert the new todo at the right priority slot
   (do not push to the bottom blindly, do not jump above the
   current in-progress task unless it is a blocker).

7. **End-of-session: surface the plan.** If the session ends with
   pending todos and the next step is **not unambiguous**, show the
   remaining todo list to the author before closing — even if the
   user said "we're done". Use a numbered list so they can reply
   "1, 2" to pick what's next. If the next step *is* unambiguous
   (one todo, clearly the user's stated goal), skip the prompt.

This policy makes the agent durable to interruptions, sibling-PR
churn, and long async waits. It is enforced by review tooling: a
session that pivots without a `TodoWrite` update or that idles
without pulling the queue is an audit flag.
