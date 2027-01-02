---
# qou-l5re
$schema: bean/1.0.0
title: "Conjecture conj:lamb-self-energy-real-state: prove or refute the real-state cut moment 768 K = pi (95 + 192 ln 2)"
status: in-progress
type: task
priority: normal
tags:
    - lamb-shift
    - compute-accuracy
    - conjecture-tracking
created_at: 2026-12-27T16:40:00Z
updated_at: 2027-01-02T12:06:00Z
parent: b9cj
---

Tracks the open conjecture `conj:lamb-self-energy-real-state`
(Lean class `QOU.StandardModel.LambSelfEnergyRealState.RealStateCutMoment`, no instance).
Do not close while the conjecture is open (AGENTS rule 13a).

Owner: card 2026-12-27 16:22Z, "Full math PR" (thread "Close the Lamb shift and Balmer
accuracy gap"); route ruling 2026-12-26 "Try the real estate route".

What holds now:
- Lean (sorry-free, ring-first): the skeleton reduction, the self-energy term
  32 A = (139 - 64 l) p from the class, the total 96 (A + V) = (427 - 192 l) p, and the converse.
- Numerics: computations/probes/lamb_selfenergy_a50_realstate/ (preregistered); from on-shell
  e+gamma and e+e- states alone, A50/pi = 139/32 - 2 ln 2 to 2.5e-22 at 40 digits; L(k) to 1e-21.
- Conditional scorecard row "H Lamb shift, derived chain": 1057.7156 MHz vs 1057.845(9).

What would close it:
- a proof of the moment identity (closed-form evaluation of K from the two cut weights), or
- a counterexample at higher precision (the falsifiers F1-F3 of the preregistration).

Premises named, not derived: R-a on-shell states with two-body phase space, R-b Cutkosky cut rule,
R-c analyticity of L in the virtuality with one subtraction, R-d the skeleton integral
(EGS 2001 eqs. 66-67), R-e the S-state reduction at n = 2.

## 2026-12-29 — moment of the literature cut proved exact (PR 21581, issue 21580)
Thread "Close the Lamb shift and Balmer accuracy gap". The literature cut g_lit = -Im R(-t+i0)/pi has a closed form (arctangents, square roots, no logs), and Int (g_lit - (2/3)t/(1+t)) t^(-5/2) dt = pi(95 + 192 ln 2)/768 exactly (docs/audits/2026-12-29-lamb-real-state-moment-exact.md; stage5_exact_moment.py, allPassed). The conjecture now reduces to the pointwise identity g_real = g_lit, still numerical. Next: closed-form evaluation of the stage-3 two-body phase-space integrals. Stays open (rule 13a).

## 2027-01-02 — PR 22809
Owner card tap 09:58Z, "Yes, all nine pages". In https://github.com/litlfred/qou/pull/22809: g = g_lit is proved (thm:lamb-real-state-cut). Stays open: the physical premises in conj:lamb-self-energy-real-state.

PR 22809 merged 2027-01-02 12:05Z (b668d77fda). The open part named above stays with this bean.
