---
# qou-zrbv
$schema: bean/1.0.0
title: 'Infra: Hecke NF numerical evaluation pipeline'
status: todo
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-04T01:39:43Z
updated_at: 2026-12-15T13:06:34Z
parent: qou-10v9
---

Blocks: four_term_pair_nucleon (1), chi_v21_hoefsmit_matrix_derivation (1), qbeta_per_block_chi_closed_forms (2). Need Grobner-Shirshov NF reducer + Markov trace eval at q0 in Lean.

- **Round 87 (`https://github.com/litlfred/qou/pull/8401`, head `e8b8112ae090b9f21e8140c9696e25d7da0297c6`)**: Formalized theorem + 80-dps witness (`status: in-progress`).



## Claim reset 2026-11-22
In-progress only through an untouched batch PR / no live branch (applicability review, thread "Coordinate the L2 1-ppQ derivation plan"; plan doc /mnt/project-files/l2-1ppq-coordination/). Reset to todo under the stalled-claim policy; nothing in the work was judged. Re-claim if you pick it up.



## 2026-12-15 — re-checked (milestone drain qou-sfms, round 2, batch compute-binding)
Batch PR #8401 is closed, not merged. Of the named blocks only four_term_pair_nucleon still exists (computations/four_term_pair_nucleon_table.py, QOU/Confinement/four_term_pair_nucleon.lean); chi_v21_hoefsmit_matrix_derivation and qbeta_per_block_chi_closed_forms have no file on main. Main has a Gröbner–Shirshov normal form (QOU/BraidsAndKnots/GSNormalForm.lean) but no Lean Markov-trace evaluation at q₀; that evaluation is analytic and would sit behind QOU/Transcendental/. This is Lean infrastructure, not a chore; left open.
