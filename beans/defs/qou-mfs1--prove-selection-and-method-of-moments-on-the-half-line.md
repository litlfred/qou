---
# qou-mfs1
$schema: bean/1.0.0
title: 'Prove Helly–Prokhorov selection, moment passage, Fréchet–Shohat and the determinacy of k! in Lean'
status: completed
type: task
priority: normal
tags:
    - lean-formalisation
    - citation-lean
created_at: 2026-12-22T20:08:00Z
updated_at: 2026-12-22T20:34:20Z
parent: qou-pcit
---

The convergence of the balanced kernels to the Schwinger measure (lean/QOU/Transcendental/MassTheory/BalancedKernelConfluence, BalancedKernelTightness) assumes four classical theorems as classes: `ProkhorovSelectionReal`, `MomentPassageStieltjes`, `FrechetShohatStieltjes`, `CarlemanDeterminacyStieltjes`. The last is used only at the moments k!.

## Done when

Selection, moment passage and Fréchet–Shohat are theorems, the moment sequence k! is proved determinate, and the convergence theorems have no class argument (no sorry, no new axioms). The general Carleman criterion may stay cited where nothing uses it.

Claimed 2026-12-22 by thread "Prove cited information and knot results in Lean" (lane R5-N7).

2026-12-22 20:35Z: proved. Helly selection, Prokhorov on the line, moment passage, Frechet-Shohat on [0, oo) and determinacy of k! hold with the standard axioms; the four classes are removed and the balanced kernels converge to the Schwinger measure with nothing assumed. One sentence of conj:schwinger-measure-computational-time changes. General Carleman is not proved and not used. Waits for the owner card named in qou-hlr1. Patch: milestone-drain-2026-12-22/round5/moment-problem.

Merged to main in PR 17695.

2026-12-22: merged to main in PR 17695.
