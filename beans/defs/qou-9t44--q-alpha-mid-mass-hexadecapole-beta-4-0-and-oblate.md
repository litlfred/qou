---
# qou-9t44
$schema: bean/1.0.0
title: 'Q_alpha mid-mass: hexadecapole beta_4 < 0 and oblate/triaxial gamma shape evolution for 180 <= A <= 209'
status: todo
type: task
priority: normal
tags:
    - accuracy-frontier
    - nuclear
    - q-alpha
    - unstaffed
parent: qou-10v9
created_at: 2026-12-10T15:00:00Z
updated_at: 2026-12-10T15:00:00Z
---

Opened 2026-12-10 by the accuracy-headline rewire thread (branch `claude/accuracy-headline-rewire-2026-12-10`) from the owner's 2026-12-09 discussion ("anything outstaning on accuract? Q_alpha bad still") and the 2026-12-10 instruction to analyse that discussion and pick up the work. Tracking only: no thread is working this yet. Zero-fit rule applies (NO FITTING, EXCEPT CAL-1/2/3; pre-register arms; `selected = "none"`).

**Gap.** The Nilsson deformation step minimises over axial beta_2 only (beta_4 = 0, gamma = 0). Across 74 <= Z <= 81 (W..Tl) ground states carry beta_4 ~ -0.06 to -0.10 and switch prolate -> oblate within one (dZ, dN) = (-2, -2) alpha step. Holding beta_4 = gamma = 0 underbinds the daughter by about 0.7-1.1 MeV.

**Measured (merged, #13355 arm_4, `computations/nuclear/surface-symmetry-skin-and-alpha-quartet.witness.json`).** 180 <= A <= 209 Q_alpha median 25.86 % with signed median -1.023 MeV; 150 <= A <= 179 16.27 % (signed -0.700 MeV). These 544 emitters are about half of the 1,051 and set the all-emitter median (15.59 %).

**Done when.** A zero-fit (beta_2, beta_4, gamma) minimisation on the production Lambda_FCC Nilsson table, pre-registered as an ablation arm, re-scored on all 1,051 emitters and on 2,548 binding and 1,009 Q_beta- (no regression hidden).
