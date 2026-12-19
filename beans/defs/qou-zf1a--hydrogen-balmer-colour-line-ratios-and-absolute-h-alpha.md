---
# qou-zf1a
$schema: bean/1.0.0
title: 'Hydrogen Balmer colour: line ratios and absolute H-alpha'
status: completed
type: task
priority: high
tags:
    - zero-fit-benchmarks
created_at: 2026-12-11T19:20:00Z
updated_at: 2026-12-19T17:20:00Z
parent: qou-zfe1
---

Predictable now. Ladder E_n proportional to -1/n^2 from prop:rydberg-scale-balance (two stated inputs: degree -2 vs -1 balance and
the tau(L^2+M^2+1) coefficient) and prop:rydberg-content-ladder. Observables: wavenumber ratios sigma(H-alpha)/sigma(H-beta) = 20/27 and
sigma(H-gamma)/sigma(H-alpha) = 189/125 (exact rationals), and lambda_vac(H-alpha) = 36/(5 R_H) with R_inf from Form C alpha
(Conditional on conj:alpha-em-two-loop-bloch-schwinger) and R_H = R_inf/(1 + m_e/m_p) from the q0 pin. Comparison: NIST ASD
Balmer lines (vacuum). Expected residual: the alpha^2 fine structure and Lamb shift that QOU has not derived (about 1e-5
relative). Pass: ratio residual within the fine-structure envelope, stated before the run. Colour: H-alpha red, H-beta cyan,
H-gamma and H-delta violet.

Preregistration rule: see milestone qou-zfm0.

## 2026-12-19 closed (thread "Read algebraic relations off hydrogen isotope spectra")
Already done and on main: PR #13582 merged (commits 1bedfe0116, 4b8c68a735). Result in
computations/benchmarks/RESULT_balmer_zf1a.md: all preregistered tests pass. Hα red, Hβ cyan,
Hγ/Hδ violet; line ratios agree to about 1e-6; absolute λ long by about 9e-6, uniform sign,
from the fine structure and Lamb shift the route leaves out. Follow-on is qou-zf1b
(Dirac/Sommerfeld levels). Note: PR #14119 now has Bethe-log Lean and probes that bear on zf1b's Lamb leg.
