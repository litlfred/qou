---
# qou-mybv
$schema: bean/1.0.0
title: Drain plan for 159 self-assuming / trivial Lean defects (3 batches)
status: in-progress
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-10-04T15:10:24Z
updated_at: 2026-12-15T12:45:03Z
parent: qou-6qbv
---

Extracted 2026-10-04 from the prose of session log `qou-2z9j` (work had no bean).

## Round 90 Lean 4 + 80-dps Witness Formalization (PR #8481)
- Module: `QOU.Foundations.MachineryConjectureCarrierRegistryThreeBatchDefectDrainDoubleCentralizerBalanceLongExactSequencePayoffParallelogramArgumentPrinciple`
- Commit 1 (code + probe): `a9f0f1224d140032ab84905edb79a825b0ec07fe`
- Commit 2 (`.witness.json`): `2e6c78442e063cad6ad9aa9c49b55c365f4be789`
- PR: https://github.com/litlfred/qou/pull/8481



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.


## 2026-12-15 re-measure on main 088284e8f4 (T3-honesty drain, manager call; thread 'Pinpoint outstanding decay, binding and mass errors')
Not closed: batch PR #8481 closed unmerged. On main, self-assuming candidates are 39 (from 159 when the plan was written).

Corpus-wide on that commit (comments stripped, .lake excluded): 0 `axiom` declarations, 0 `sorry` in folio/quantum-observable-universe (real-sorry-scan: 7, all in the FothLeitner2003/Leitner2005 library folios); lean-self-assuming-audit 39 candidates (6 class-field, 1 conjunction, 32 rewrite-by-own-hypotheses); lean-vacuous-theorem-scan 0; lean-vacuous-existential-audit 0.

## 2026-12-22 19:46Z claimed by thread "Complete the mass theory results, I–P"
(https://claude.ai/code/session_01Qmmkt4y4ks9fy9jda4aR4p) Taking the first batch, mass-theory files first. Re-measuring on main c7b77f9d95.

## 2026-12-22: first batch done, owner card open
Re-measured on main c7b77f9d95: 39 term-mode candidates (`lean-self-assuming-audit.py`) and 25 tactic-mode ones (`lean-self-assuming-tactic-mode-audit.py`). Joined against every block's lean.ref by last name segment: none of the 39 and 5 of the 25 back a paper block.
- `rem:reidemeister-action-table`: proved (`QOU.MassTheory.Backing.BraidMoveTraces.reidemeister_trace_column`).
- `prop:q-beta-cos-resummation`: proved from the posited spectrum (`q_beta_cos_resummation_full`).
- `prop:isovector-chiral-residue`: text now states the assumption the Lean carries.
- `conj:root-of-unity-truncation`, magic-A binding: already conjectures, no change.
Branch claude/project-thread-e5cdx0-assumed-lean, head 15216947770c, no PR until the owner answers the card. The rest are library lemmas no block cites, mostly congruence helpers; they were listed, not each adjudicated.
