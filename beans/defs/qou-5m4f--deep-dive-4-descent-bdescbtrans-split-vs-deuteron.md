---
# qou-5m4f
$schema: bean/1.0.0
title: 'Deep-dive 4: descent B^desc/B^trans split vs deuteron 37× transseries refutation — reconcile'
status: completed
type: task
priority: normal
tags:
    - alien-habiro
    - reorg-2026-10-04
    - compute-accuracy
created_at: 2026-07-18T17:08:37Z
updated_at: 2026-12-05T02:40:00Z
parent: qou-v2om
---

mass-categorical-descent: B = B^desc (central/Casimir, liquid-drop backbone) + B^trans (exceptional-divisor blow-up, quantum-dilog corrections). The descent lemma localizes alien/Stokes data into B^trans. BUT deuteron full level-1/2 median Borel–Laplace undershoots B_D ~37× (REFUTED scope-a, representation-independent, 2026-07-13-deuteron-wall-full-transseries-negative.md). Task: is the 37× miss in B^desc or B^trans? Does the descent split say the transseries route was resumming the WRONG component (smooth backbone vs the instanton corrections)? Formalize-first check whether B^trans even admits a Borel-summable model given the not-q-holonomic tail. Files: mass-categorical-descent.md, descent-lemma-su2.md, deltalambda/deuteron_wall_full_transseries_probe.py.

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8282, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

## 2026-12-05 — completed (PR litlfred/qou#11669, merged)
H₂(q) is commutative (`H2.mul_comm`, `H2.commutator_eq_zero`), so B^trans(D) = 0 and all deuteron binding is B^desc: the skein row of #11448 (2.2238 MeV). The 37× transseries miss resummed the empty alien/Stokes component. A ≥ 3 untouched.
