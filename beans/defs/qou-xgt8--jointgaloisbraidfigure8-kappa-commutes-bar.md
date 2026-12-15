---
# qou-xgt8
$schema: bean/1.0.0
title: 'JointGaloisBraidFigure8: kappa_commutes_bar'
status: in-progress
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-11T10:15:21Z
updated_at: 2026-12-15T14:40:00Z
parent: qou-rtxm
---


## Claim reset 2026-10-04

Was in-progress with no bean update since 2026-08-11 and no main commit naming it since 2026-09-20 (owner decision 3). Re-claim with `bun run beans:claim` if you pick it up.

## 2026-11-17 — Figure-Eight kappa–Bar Involution Commutation (`QOU.Foundations.CalibrationJMGibbsBarPoincare`, PR #8223)
- Formalized `kappaLaurentEval` and `kappa_commutes_bar_on_laurent_decomp` in `folio/quantum-observable-universe/lean/QOU/Foundations/CalibrationJMGibbsBarPoincare.lean` (pure Lean 4 core, generic `CommRingOps R` per §7c, `0` `sorry`, `0` warnings, `0` vacuity audit hits; wired into `QOU.lean`).
- Commit: `71263060fde5e0d5c09fecd66cf05ada5b6cd208` | PR: `https://github.com/litlfred/qou/pull/8223`
- Kept at `status: in-progress` per merge-manager protocol.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## Drain note 2026-12-15

Grouped on theme card B (Lean de-vacuification and gaps) for the owner. (thread "Draw the nine paper figures".)

## Re-check 2026-12-15

Re-checked 2026-12-15 and handed to the Lean foundations work, rank 3 of 6 (owner card "Re-check, hand to Lean foundations"). Status and next step: /mnt/project-files/milestone-drain-2026-12-15/batch-figures-followup/lean-gaps-handoff.md.

## 2026-12-15: PR litlfred/qou#14779
The Hoefsmit H_4 generators are bar self-dual: sigma(S) = S - h = S^-1. This gives sigma(rho(w)x) = rho(bar w)(sigma x) on the (2,2), (3,1) and (2,1,1) cells, proved ring-first in QOU/BringsSurface/HoefsmitBarSelfDual.lean. Owner card: "Yes, and widen to all of H_4". Rewiring the block lean.ref and fixing its "commute" wording waits on an owner card (thread "Strengthen seven QOU-chapter Lean proofs").
