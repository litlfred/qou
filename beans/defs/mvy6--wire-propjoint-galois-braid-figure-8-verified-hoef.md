---
# mvy6
$schema: bean/1.0.0
title: 'Wire prop:joint-galois-braid-figure-8-verified: Hoefsmit (2,2) bar-vs-braid commutation probe + fix vacuous Lean'
status: in-progress
type: task
priority: low
tags:
    - compute-wiring
    - blocked-domain
    - reorg-2026-10-04
created_at: 2026-07-06T04:31:27Z
updated_at: 2026-12-15T14:40:00Z
parent: qou-6qbv
---

Blocked: claim is operator commutation of bar (q->q^-1, zeta6->zeta6^-1) with braid conjugation on the (2,2) figure-8 cell. Lean figure_8_joint_action is vacuous self-assuming (galois_4_1_central vs all f). Nearest compute metallic_q_symbolic_galois_proofs.py only does character-level bar(chi^lambda)=chi^lambda' (strictly weaker). Faithful probe requires building Hoefsmit (2,2) rep + bar involution + braid conjugation as operators. Domain work; no fabrication.

- **Round 54 update (in-progress):** De-vacuified in PR `litlfred/qou#8243` (HEAD `1495a97d0656036c5fc7c664284a44d77939041e`), verified with Lean 4.24.0 (`0` `sorry`, `0` vacuity hits) and 80-dps `mpmath` witness.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## Drain note 2026-12-15

Grouped on theme card B (Lean de-vacuification and gaps) for the owner. (thread "Draw the nine paper figures".)

## Re-check 2026-12-15

Re-checked 2026-12-15 and handed to the Lean foundations work, rank 3 of 6 (owner card "Re-check, hand to Lean foundations"). Status and next step: /mnt/project-files/milestone-drain-2026-12-15/batch-figures-followup/lean-gaps-handoff.md.

## 2026-12-15: PR litlfred/qou#14779
The Hoefsmit H_4 generators are bar self-dual: sigma(S) = S - h = S^-1. This gives sigma(rho(w)x) = rho(bar w)(sigma x) on the (2,2), (3,1) and (2,1,1) cells, proved ring-first in QOU/BringsSurface/HoefsmitBarSelfDual.lean. Owner card: "Yes, and widen to all of H_4". Rewiring the block lean.ref and fixing its "commute" wording waits on an owner card (thread "Strengthen seven QOU-chapter Lean proofs").
