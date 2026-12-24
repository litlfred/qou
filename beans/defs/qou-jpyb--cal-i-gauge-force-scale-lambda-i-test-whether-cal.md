---
# qou-jpyb
$schema: bean/1.0.0
title: 'CAL_i <-> gauge force scale Lambda_i: test whether CAL-3 (m_pi) sets alpha_s'
status: in-progress
type: task
priority: normal
created_at: 2026-12-13T13:59:56Z
updated_at: 2026-12-22T11:20:21Z
parent: qou-0uga
---

Owner 2026-12-13 13:58Z, thread 'Derive weak-mixing running period': 'CAL 123 should be pretty directly associated to alpha_i's...'; 13:59Z 'go'. Corpus today: alpha_EM (Bring-Schwinger at q0), sin2 via 3/8 at M_U, alpha_s via Lambda_QCD=(q0^2+2)m_p/[3]^2 all ride on CAL-2; m_pi (CAL-3) not used for alpha_s. CAL-1 is a unit and couplings are dimensionless, so map via dimensional-transmutation scales Lambda_i. Plan: literature first, preregister, test an m_pi route to alpha_s with no fitting, report every arm. Intuition seed, not a premise. Related: qou-mr0u.

2026-12-13: literature-first audit docs/audits/2026-12-13-cal-to-force-scale-map.md (PR 14065). Lattice QCD sets alpha_s from f_pi (Bruno et al. PRL 119 102001); m_pi alone excluded by GMOR. Missing: a framework-derived Lambda/f_pi; no probe run (would be selection). Stays open.

2026-12-13 14:1xZ: FGL reading (owner 14:02Z) preregistered and run, commit 5318269f4: f_pi/m_p = hbar_q gives 92.97 MeV (+0.83% physical, +8% chiral), best of 10 rows, near-match not Derived; m_pi unit all >60% off; Lambda3_corpus/f_pi = 3.52 vs lattice ~3.70. If adopted, f_pi rides on CAL-2, so CAL-3's independent content would be m_pi and G_F. Open.

2026-12-13: 2-dim chiral reading (owner card 14:09Z) preregistered + Lean group law (sorry-free) + probe, commit a909d4663: all 5 q-coordinates as chiral-limit F are negative (need l4bar<0). Post-hoc observation (not preregistered): q-coordinate as PHYSICAL f_pi with lattice l4bar gives F~86.7 vs FLAG 86.2. Open; l4bar not derived.

2026-12-13: two-loop Lambda invariant proved in Lean (TwoLoopRunningInvariant.lean, commit 11c501243). The flow is additive in u = 1/alpha, corrected by the G_m log. It does not derive b0, b1, Lambda or Lambda/f_pi; the strong leg still needs a derived Lambda/f_pi.

2026-12-13: b0, b1 from the corpus colour group (StrongBetaCoefficients.lean, PR 14065 commit 5c261e279): b0=7, b1=26 at N=3, n_f=6 (n_f via generation count, identification tier); AF iff n_f<=16, b1<0 iff n_f>=9. Lambda/f_pi still open: nonperturbative pure number of chiral QCD; needs new corpus structure.

- 2026-12-13 17:50Z (owner "1 2 3", PR 14065 CAL audit §12–12b): the q-Bessel/q-Jacobi dispersion route to Λ/f_π. Lean QMehlerHeineTerm.lean is sorry-free: the termwise identity of Koornwinder–Swarttouw Prop. A.1. The limit carries no length, so identification I2 and hazard H1 reduce to one free power n of q₀. The q-NJL literature keeps fitted cutoffs, and no q-Schwinger–Dyson equation for QCD was found. The preregistration (probes/lambda_fpi_jackson_pagels_stokar) is NOT runnable, because an n-scan at 11 % steps cannot fail. Λ/f_π stays OPEN. To unblock: n from corpus structure, a derived Σ, n_f from S2, and the scheme matching.
