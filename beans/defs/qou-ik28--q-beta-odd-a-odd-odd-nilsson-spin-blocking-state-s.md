---
# qou-ik28
$schema: bean/1.0.0
title: 'Q_beta-: odd-A / odd-odd Nilsson spin-blocking state selection (target < 200 keV median |dQ|)'
status: in-progress
type: task
priority: normal
tags:
    - accuracy-frontier
    - nuclear
    - q-beta
parent: qou-10v9
created_at: 2026-12-10T15:00:00Z
updated_at: 2026-12-13T17:05:00Z
---

Opened 2026-12-10 by the accuracy-headline rewire thread (branch `claude/accuracy-headline-rewire-2026-12-10`) from the owner's 2026-12-09 discussion ("anything outstaning on accuract? Q_alpha bad still") and the 2026-12-10 instruction to analyse that discussion and pick up the work. Tracking only: no thread is working this yet. Zero-fit rule applies (NO FITTING, EXCEPT CAL-1/2/3; pre-register arms; `selected = "none"`).

**Gap.** The best merged composite Q_beta- arm (#13354 arm_1, `computations/nuclear/lipkin-nogami-shared-core-qbeta-qalpha.witness.json`) gives 9.595 % median, 444.5 keV median |dQ| over 1,009 transitions. The remaining residual sits in odd-A (eo <-> oe) and ee -> oo transitions: the blocked Nilsson orbital (which K^pi level the odd nucleon occupies) is not selected, so the pairing/blocking step is averaged.

**Lead.** Blocking from the production Nilsson table with the signed Landé-Nordheim / Gallagher-Moszkowski coupling (#13336), together with beta_4 and the unified Coulomb (sibling beans). The level choice must follow from the model's own ordering (lowest blocked quasiparticle), never from the measured ground-state spin.

**Done when.** Pre-registered arm re-scored on 1,009 / 1,013 transitions, split by parity class.


## 2026-12-13 claimed (thread 'Apply recent results to accuracy gaps', branch claude/project-thread-nasu88, PR #14125)

Preregistered in `computations/nuclear/PREREGISTRATION_blocked_quasiparticle_qbeta.md` (commit ff89d56b4) before the first run: blocked-BCS three-point staggering on the model's own spectrum replaces the smooth odd-species cost; arms B0 control / B1 spherical / B2 deformed Nilsson; P1 = 1,009 median |dQ| below control.
