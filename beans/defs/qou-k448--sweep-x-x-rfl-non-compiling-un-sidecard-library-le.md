---
# qou-k448
$schema: bean/1.0.0
title: 'Sweep: ''X = X := rfl'' + non-compiling un-sidecar''d library Lean files'
status: in-progress
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T08:35:57Z
updated_at: 2026-12-27T15:40:00Z
parent: qou-5vkl
---


Surfaced 2026-08-08 on PR #4727. `QOU/Eightfold/WeylInvarianceQDeformation.lean`
was **red on `main`** (two `No goals to be solved`) and its headline declaration
was `cartanMatrix_A2 = cartanMatrix_A2 := rfl` — a tautology with unused `q`
binders — while three `.md` blocks cited it as proving q-independence. It was
found **by accident** (opening the file to check an adjacent `native_decide`),
not by any checker.

Root cause is structural, not incidental: a standalone library `.lean` under
`content/**/lean/QOU/**` with no `<block>.qa.json` sidecar is not covered by
`lean-content-siblings.yml`, and with CI auto-triggers disabled repo-wide
nothing reads it at all. A file can be red indefinitely.

Both halves are mechanically detectable:

1. **`X = X := rfl` with unused binders.** The unused-variable linter already
   fires on these — the signal exists and nothing consumes it. Cross-check
   against `lean-vacuity-axiom-audit.ts`, which keys on `: True` but (as far as
   this session saw) not on reflexivity-on-a-constant.
2. **Does it compile at all?** `scripts/lean-verify.sh` over every
   un-sidecar'd library file, against the restored `lake-cache/qou-<slug>`
   oleans. This session verified 5 Eightfold files in a few minutes each, so a
   full pass is feasible but not free.

Suggested scope: run (2) first — a red file is strictly worse than a vacuous
one, and the count is the interesting number. Then (1) as a checker addition
rather than a one-off sweep, so it does not regress.

Related: bean `qou-8fl1` item 3 (`Sym2Gate.lean` vacuous — compiles, and the
chapter prose already labels it honestly) and item 4 (`native_decide`,
discharged on PR #4727).

---

## RESULT (2026-08-08) — partial sweep landed, tooling fixed

**The instrument was broken.** `scripts/lean-direct-cone.sh` could not survey anything:
its topo-sort does `os.walk("QOU")` and so never sees the root aggregator `lean/QOU.lean`
(a *sibling* of `QOU/`, not inside it). `ORDER` collapsed to `["QOU"]` and `lean` ran on
the ~1000-import aggregator with no deps built. The reported missing
`QuadraticIrrationalBadlyApproximable.olean` was **never a red module** — it was never
scheduled. Fixed on branch `claude/k448-library-lean-red-sweep-2026-08-08`, plus
`--all`, `--keep-going`, `--min-free-gb`, capped failure logs, and an incremental TSV.

**Counts at 1187/1622 settled (73.2 %):** `ok` 665 · `up-to-date` 471 · **`error` 38** ·
**`blocked` 13**. Genuine reds **38** (lower bound); **51** including cascade-suspects.
The 13 blocked trace to only **6** red roots. Dominant shape: **19 of 38 are
`Invalid field`** (dot-notation onto an absent field — Mathlib API drift).

**Cascades are a small fraction once the cone is built** — 13 blocked against 38 genuine.
This retro-invalidates the earlier pre-fix figure of 129 reds in 490 files, which was
almost entirely missing-olean noise and **must not be cited**.

**Honest limits:** coverage is 73.2 % and is **not a random sample** (topo-order settles
shallow cones first, so the unsurveyed 435 are systematically Mathlib-heavier — the 3.2 %
rate must NOT be extrapolated); the 471 `up-to-date` modules were **not recompiled** this
run (freshly verified = 665); per-module logs were lost to a container restart, leaving
only the TSV's truncated `error_head`; and one row (`Mathlib.HeckeAlgebra`) is
**suspect** — its captured head is a *warning*, so the confirmed count is 37–38.

Data + full writeup: `docs/audits/2026-08-08-library-lean-red-sweep-partial.md` and
`docs/audits/2026-08-08-library-lean-red-sweep.tsv` (committed).

**Remaining (bean stays open):** confirm/drop the suspect row; finish the 435 unsettled
modules (cheap now — ~1268 QOU oleans exist); fix the 6 cascade roots first (clears 13 for
the price of 6); triage the 19 `Invalid field` cases as ONE class; and close the
structural hole — a green tree today means nothing while nothing watches it.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: process/tooling. Verdict: open; process or tooling. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## 2026-12-19 — re-measured, Finish flavour mass PRs thread (no change made)

Half (1), the `X = X := rfl` checker, is already covered on main by two detectors: `folio/pipeline/lean-vacuity-axiom-audit.ts` (`reflexive-tautology`, `reflexive-tautology-ascribed-literal`, conjunctions of tautologies, and `proof-no-unused-hypothesis-rfl`) and `scripts/lean-vacuous-theorem-scan.py` (whole-slot `t = t`, both ends anchored). So the checker half is done; what is left is the compile sweep.

Sizing the compile sweep, measured on origin/main 2026-12-19:
- The library is 8116 `.lean` files under `QOU/`. The 2026-11-21 monolithic cache (`lake-cache/qou-v4-24-0`, head 7c61a1ba876, built at 9428c3511c) covers 3465 QOU oleans; 6732 library files were added or changed since that commit (19527 commits). Against it, the dirty closure is most of the library.
- The newer addon `lake-cache/qou-v4-24-0-lean-direct-refresh` (2026-12-15, 7561 oleans with `.srcsha` stamps, built at 12921188384, 32 parts) is the right baseline: 1197 library files changed since it.
- So the sweep needs that addon restored (about 3 GB of parts; this container had 14 GB free) and then the dirty closure of the 1197 files compiled lean-direct. Several hours at --jobs 2. It belongs with whoever next refreshes the lean-direct cache, because the same build reseeds it.
Claim released.

## 2026-12-27 14:15Z claim
Claimed by thread "Drain stability beans, slice 3 of 5" (unparented qou-5vkl beans, third fifth by id), session https://claude.ai/code/session_0151ZZK1VcLF44Aw1bQ6mBnk.

## 2026-12-27 (thread "Drain stability beans, slice 3 of 5"; no change made)
Still a multi-hour compile sweep with no scheduled build behind it: `lean-axiom-guard.yml`, `lean-orphan-gate.yml` and `lake-cache-refresh.yml` are all dispatch-only on main 801f7d798f. It belongs with the next lean-direct cache refresh, which reseeds the same tree. Claim released.

## 2026-12-27 15:30Z claim
Claimed by thread "Drain stability beans, slice 3 of 5" on the coordinator's assignment; waits on lake-cache-refresh run 52125081979. Session https://claude.ai/code/session_0151ZZK1VcLF44Aw1bQ6mBnk.

## 2026-12-27 15:40Z part (1) measured on origin/main 527b0f187b (thread "Drain stability beans, slice 3 of 5")
Literal reflexive statements: **0**. A scan of every `theorem`/`lemma` in `folio/**/*.lean` (fsh-guts excluded) parsed the proposition after the binders and flagged it when the left side of a top-level `=` equals the right side textually. The scanner was checked on a synthetic file: it flags both `cartanMatrix_A2 = cartanMatrix_A2 := rfl` and `f x = f x := by rfl`. The original `WeylInvarianceQDeformation` case survives only as a docstring mention. Not covered: `A ↔ A`, `True`-valued props (already in lean-vacuity-axiom-audit.ts), and statements equal only up to notation. Part (2), the compile sweep, waits on lake-cache-refresh run 52125081979.
