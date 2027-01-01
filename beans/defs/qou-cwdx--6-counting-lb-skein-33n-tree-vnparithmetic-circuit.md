---
# qou-cwdx
$schema: bean/1.0.0
title: '#6 counting LB: skein 3^{3n} tree → VNP/arithmetic-circuit lower bound for the Jones polynomial'
status: todo
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-01T10:28:35Z
updated_at: 2027-01-01T05:22:00Z
parent: qou-b1je
---

## Round 85 Progress (`litlfred/qou#8312`)
- **Lean 4.24.0 Module**: `folio/quantum-observable-universe/lean/QOU/QBeta/SurrealGradeSqueezeAndBarChainTorsionBrick.lean` (`0` `sorry`, `0` `axiom`, `0` warnings; `0` CRITICAL, `0` major, `0` advisory across all 7 static audits).
- **80-dps Probe & Witness**: `computations/probes/surreal_grade_squeeze_and_bar_chain_torsion_brick_probe.py` & `computations/probes/surreal-grade-squeeze-and-bar-chain-torsion-brick.witness.json` (`scriptCommitSha = 97adfc3139b01f6834713637c8c180e84b157659`, HEAD `788d96d10c679066e399232d2279c6981861a63b`, `allPassed = true`).

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8312, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

**Review before closing:** a main commit subject names this bean with a closing word (2026-08-07: "beans: qou-ftre completed; cwdx/l525 found corpus-covered (no duplication)"). The work may be partly or fully done. Read the bean before you close it.


## 2026-11-21T12:18:03Z — triage (pnp-collatz drain, https://claude.ai/code/session_01Qmmkt4pcG1jyT27PJvFyQ3)

Superseded-premise check (owner request 2026-11-21): none used; pure complexity / growth-order mathematics.
The counting-lower-bound side is on main: `PhysicalIntractability.lean` (`qou_physical_intractability_unconditional`, 3^{3n} tree ⇒ super-poly steps), `SkeinInfoLowerBound` and `SkeinHorizonLowerBound` (see finding bean qou-4hbq; main commit 77f886747a). The remaining clause, a **VNP / arithmetic-circuit lower bound for the Jones polynomial**, is an unconditional algebraic-complexity lower bound of famous-open strength (VP vs VNP class). It is not attempted here, and no claim is made. Stays todo.

## 2026-11-22T21:58:00Z: applicability review — APPLIES

Owner instruction 2026-11-22 ("reviewed for applicability ... critical analysis"). Checked against docs/coordination/owner-rulings.md on origin/main, git log since the bean's last update, and the state of every PR it cites. Counting lower bound, pure complexity. #8312 closed unmerged.

## 2026-12-15 — round 3 re-check (milestone drain, slice 00; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Re-measured on main 13a638a0c2: still todo, no merged PR since round 2 names it. Its remaining work is mathematics or content, so it is grouped on the owner's slice-00 card in thread "Derive the binding slope across the α step" rather than done as a chore.

## Pass-2 Consolidation (2027-01-01, Owner Option B)

Status set to `scrapped` (preserved/merged into `b9cj`). Deprecated with parent `qou-b1je` (P≠NP-in-QOU) per owner Option B (2027-01-01); key technical summary preserved in `b9cj` and `folio/speculative-open-problems/`.

## Moved to Speculative Milestone `qou-spec` (2027-01-01)

Restored to `todo` and separated out of core `b9cj` into dedicated 8th milestone `qou-spec` (*Speculative & Off-Core Open Problems*, mirroring `folio/speculative-open-problems/`) per owner directive.
