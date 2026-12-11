---
# qou-rhs1
title: 'STRANGLE: RH-thread analytic modules admitted over the per-theorem ratchet (Carlson, ζ growth, Hasse convergence, ...)'
status: todo
type: task
priority: normal
tags:
    - lean
    - strangler
    - transcendental-per-theorem
    - rh
    - paper-qou
created_at: 2026-12-04T22:35:00Z
updated_at: 2026-12-11T15:30:00Z
parent: qou-tnz0
---

## Why

Dec 4 2026 the RH thread (cmsg_01CLiYvjTLE97k3bqmy2GDQM6NhBgrQehrPrA5vVAjLPvD) merged new analytic modules in QOU/Transcendental/Zeta whose archimedean-theorem count exceeds the transcendental-per-theorem ratchet's one-per-module rule. Card cmsg_01CLiYvjTLE97k3bqmy2GDQMRxa5KNZvUEc7415imgey3t "Admit with debt bean" (recommended option, applied under Carl's standing rule via the coordinator, 22:34Z). Each PR body carries a `Strangler-admit: transcendental-per-theorem <n> — <module>` line.

Admitted (initial): HasseConvergence 26 (#11465), ContinuationBoundary 6 (#11498), CarlsonTheorem 24, CarlsonReduction 10, ZetaGrowth 7 (#11505), HasseFractionalDividedPower 14 (#11509). Also: PadicZetaKummer 9 (#11497); ArchimedeanExpCut 2, ArchimedeanGammaCut 3 (#11510); GammaMultiplication 11, GammaStandardRelations 11 (#11515); GammaKnownCases 57 (#11566); GammaGaussSpectralDual 5, KloostermanSelbergDual 2 (#11573); BraidSpectralConjectures 3 (#11554); SpectralLinearIndependence 11 (#11562); JonesRootOfUnityWeights 7, HaberlandPairing 5, WeilPositivity 9 (#11570). Base-ring reviewed exceptions: Core/BracketCut (#11510), FunctionField/ThakurGammaFinite (#11557), GaussSumSpectralDual (#11573). Added 2026-12-11: FunctionalEquationOneStep 4 (#13450; one T2 step theta_inversion, the four 'algebraic' hits are statements on Mathlib's completed ζ).

## To do

- [ ] For each module: move algebraic lemmas to QOU/Core, state the rest on cuts, leave one archimedean step per module (T1/T2/T3 marker).
- [ ] Shrink the baseline as each lands.
