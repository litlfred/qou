---
# qou-ik28
$schema: bean/1.0.0
title: 'Q_beta-: odd-A / odd-odd Nilsson spin-blocking state selection (target < 200 keV median |dQ|)'
status: todo
type: task
priority: normal
tags:
    - accuracy-frontier
    - nuclear
    - q-beta
parent: qou-10v9
created_at: 2026-12-10T15:00:00Z
updated_at: 2026-12-13T19:30:00Z
---

Opened 2026-12-10 by the accuracy-headline rewire thread (branch `claude/accuracy-headline-rewire-2026-12-10`) from the owner's 2026-12-09 discussion ("anything outstaning on accuract? Q_alpha bad still") and the 2026-12-10 instruction to analyse that discussion and pick up the work. Tracking only: no thread is working this yet. Zero-fit rule applies (NO FITTING, EXCEPT CAL-1/2/3; pre-register arms; `selected = "none"`).

**Gap.** The best merged composite Q_beta- arm (#13354 arm_1, `computations/nuclear/lipkin-nogami-shared-core-qbeta-qalpha.witness.json`) gives 9.595 % median, 444.5 keV median |dQ| over 1,009 transitions. The remaining residual sits in odd-A (eo <-> oe) and ee -> oo transitions: the blocked Nilsson orbital (which K^pi level the odd nucleon occupies) is not selected, so the pairing/blocking step is averaged.

**Lead.** Blocking from the production Nilsson table with the signed Landé-Nordheim / Gallagher-Moszkowski coupling (#13336), together with beta_4 and the unified Coulomb (sibling beans). The level choice must follow from the model's own ordering (lowest blocked quasiparticle), never from the measured ground-state spin.

**Done when.** Pre-registered arm re-scored on 1,009 / 1,013 transitions, split by parity class.


## 2026-12-13 claimed (thread 'Apply recent results to accuracy gaps', branch claude/project-thread-nasu88, PR #14125)

Preregistered in `computations/nuclear/PREREGISTRATION_blocked_quasiparticle_qbeta.md` (commit ff89d56b4) before the first run: blocked-BCS three-point staggering on the model's own spectrum replaces the smooth odd-species cost; arms B0 control / B1 spherical / B2 deformed Nilsson; P1 = 1,009 median |dQ| below control.

## 2026-12-13 result: scope-(a) NEGATIVE, bean stays open

Probe `computations/nuclear/blocked_quasiparticle_qbeta_probe.py`, audit `docs/audits/2026-12-13-blocked-quasiparticle-qbeta.md`, PR #14125. All four preregistered assertions failed. 1,009 median |dQ|: B0 control 444.540 keV (9.595 %), B1 spherical 526.044 keV (12.486 %), B2 deformed 525.259 keV (12.253 %). Odd-A median 414.7 -> 509.3 / 469.9 keV; ee->oo 496.5 -> 591.1 / 546.9 keV. Binding median 0.5605 % -> 0.5497 % / 0.5665 %. The staggering is the right size (median staggering/smooth 1.19 spherical, 0.98 deformed); what hurts is its shell-to-shell scatter. Untested lead (needs a new preregistration): the odd species is made microscopic while the even neighbours keep the smooth cost, so the shell structure enters one side of Q only. Next honest step: blocked BCS on BOTH sides (even systems from the same window), or the GM-signed oo coupling of #13336 on top.

## 2026-12-13 two-sided follow-up (owner chose "Both sides microscopic"): scope-(a) NEGATIVE

Preregistered `66c7611e4`; probe `computations/nuclear/two_sided_blocked_qbeta_probe.py`, commit `48f02060f`. 1,009 median |dQ|: control 444.5, two-sided spherical 558.5, two-sided Nilsson 484.9 keV. Both-sides treatment narrows the one-sided loss (525 -> 485 keV) without beating the smooth cost. Signed GM odd-odd coupling is already measured as neutral (shared-alpha-octupole-and-gm-spin-qbeta arm_7, 434.5 -> 436.0 keV). Constant-G window BCS on the model spectrum, used alone, adds more shell scatter than measured Q allows. Untested leads: a state-dependent pairing G (surface-delta) or particle-number projection on the window.
