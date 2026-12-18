---
# qou-u3vw
$schema: bean/1.0.0
title: 'EM-linking: derive the per-component flux scaling Phi(A). Eq (43) has NO volume factor, so with a fixed local Borromean configuration ALL A-dependence of kappa must sit in the flux. Observed kappa falls 2.099 over A=3..41 => required flux decline 1.449. Derive it or refute the FH link reading.'
status: todo
pr: 8302
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-01T21:47:38Z
updated_at: 2026-12-15T16:20:00Z
parent: qou-v2om
---


## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8302, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

## Round-3 note 2026-12-15

Math: a binding / nuclear / EM-linking derivation item. Grouped on round-3 card R3-A (binding and nuclear derivation gaps) for the owner (round-3 sweep, thread "Drain figure and chore backlogs").

## R3-A handoff 2026-12-15
Re-checked on main; still open. Ranked and handed to the binding threads; see /mnt/project-files/milestone-drain-2026-12-15/r3-slice-02-cards/binding-handoff.md.

## 2026-12-15 — re-checked on main 13a638a0c2 (binding hand-off, thread "Probe lattice stiffness and anisotropy")
Still open, with no derivation of the flux scaling on main. One related diagnostic, which is not a derivation: the FCC site-sum Coulomb (merged #14648) gives the uniform-ball coefficient c_E(A) as an output. It is 1.346 at A = 4, 1.088 at 12, 1.041 at 16 and 0.966 at 40, a fall of 1.39 over A = 4..40. That is close to the required flux decline of 1.449 over A = 3..41. If the FH-link kappa is read against a Coulomb-type strength, part of its A-dependence may be the discreteness of the charge distribution rather than a flux law. A preregistered comparison of kappa(A) against 1/c_E(A) would test that. It is not run: it is research, and it needs the owner's go.
