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
updated_at: 2026-12-19T03:50:00Z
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

## 2026-12-19 — completed (bean triage, thread "Drain open beans and epics")
Benchmark run on main (1bedfe0116): computations/benchmarks/RESULT_balmer_zf1a.md, all preregistered tests pass (largest residual 1.46e-5 against the alpha^2 = 5.33e-5 tolerance). The uniform +9e-6 wavelength offset is the fine structure and Lamb shift, owned by qou-zf1b.
