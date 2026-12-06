---
# qou-rhs1
title: 'STRANGLE: RH-thread analytic modules admitted over the per-theorem ratchet (Carlson, ζ growth, Hasse convergence, ...)'
status: in-progress
type: task
priority: normal
tags:
    - lean
    - strangler
    - transcendental-per-theorem
    - rh
    - paper-qou
created_at: 2026-12-04T22:35:00Z
updated_at: 2026-12-05T00:40:00Z
parent: qou-tnz0
---

## Why

Dec 4 2026 the RH thread (cmsg_01CLiYvjTLE97k3bqmy2GDQM6NhBgrQehrPrA5vVAjLPvD) merged new analytic modules in QOU/Transcendental/Zeta whose archimedean-theorem count exceeds the transcendental-per-theorem ratchet's one-per-module rule. Card cmsg_01CLiYvjTLE97k3bqmy2GDQMRxa5KNZvUEc7415imgey3t "Admit with debt bean" (recommended option, applied under Carl's standing rule via the coordinator, 22:34Z). Each PR body carries a `Strangler-admit: transcendental-per-theorem <n> — <module>` line.

Admitted (initial): HasseConvergence 26 (#11465), ContinuationBoundary 6 (#11498), CarlsonTheorem 24, CarlsonReduction 10, ZetaGrowth 7 (#11505), HasseFractionalDividedPower 14 (#11509). Also: PadicZetaKummer 9 (#11497); ArchimedeanExpCut 2, ArchimedeanGammaCut 3 (#11510); GammaMultiplication 11, GammaStandardRelations 11 (#11515); GammaKnownCases 57 (#11566); GammaGaussSpectralDual 8 (was 5; +3 Hasse–Davenport n=1,2 and reduction to n≥3), KloostermanSelbergDual 2 (#11573); BraidSpectralConjectures 3 (#11554); SpectralLinearIndependence 11 (#11562); JonesRootOfUnityWeights 7, HaberlandPairing 5, WeilPositivity 9 (#11570). Base-ring reviewed exceptions: Core/BracketCut (#11510), FunctionField/ThakurGammaFinite (#11557), GaussSumSpectralDual (#11573), HasseDavenportTwo (#11573, finite-field binder).

## To do

- [ ] For each module: move algebraic lemmas to QOU/Core, state the rest on cuts, leave one archimedean step per module (T1/T2/T3 marker).
- [ ] Shrink the baseline as each lands.

## Progress (2026-12-05, worker fork of the RH thread)

Targets are all still on open PRs (none of #11465/#11498/#11505/#11515/#11566 merged at 00:40Z), so nothing is pushed yet; work is verified locally and waits for the merges (fresh branch off main per module, no edits to open PR branches).

- **HasseConvergence 26 → 23** (ready, waits for #11465 + #11505). New `QOU/Core/NewtonDifferenceStep.lean` over `CommRing`: `newtonDiff`, the shift recurrence `newtonDiff_succ_natMul` (Pascal), and `size_newtonDiff_succ_natMul_le` (one step down costs one factor of n+1, for any subadditive size function into an ordered ring). `delta_zero`, `delta_succ_sub_one`, `norm_delta_sub_one_le` retire into it; ContinuationBoundary uses the same Core bound (stays 6). Ratchet-diff clean.
- **GammaKnownCases 57 → 44** (ready, waits for #11515 + #11566). New `QOU/Core/GammaMonomialLattice.lean` over the exponent lattice `(ℚ →₀ ℤ) × ℤ`: basis vectors, admissibility closure, the standard relations in the basis, `eq_sum_basis`, `algebraicIndependent_pair_of_triple` over any `CommRing`; re-exported, names unchanged. Remaining algebraic: the two ℂ/cpow lemmas. Ratchet-diff clean.
- CarlsonTheorem / CarlsonReduction / ZetaGrowth: genuinely Phragmén–Lindelöf; little honest algebraic content (candidates `one_le_norm_sin_of_im`, `S_eq_zero_iff`, `eventually_S_ne`). Next: GammaMultiplication (`P_pos`, `one_sub_exp_two_mul`, `P_add_one`), GammaStandardRelations (`isAlgebraic_natCast_cpow_rat`).
- Durable copies (branches only, no PR, stacked on the open PR heads; do not merge as-is): `claude/rhs1-hasse-newton-core-1796429523` (4a143e2507, on #11505 head 5f05431807) and `claude/rhs1-gamma-lattice-core-1796429523` (6791b7a733, on #11566 head cf390493ad). Once those PRs merge: fresh branch off main, cherry-pick, re-verify (lean-direct-cone, audit, strangler-ratchet-diff), shrink baseline via the audit's own mechanism, open PR.

## Update 2026-12-06 (Hasse/p-adic strangler thread, owner: "update the work item so the derivation will be done")

- HasseConvergence 26 → 23 landed as PR 12507 (`Core/NewtonDifference`: fwdDiff, shift recurrence, Newton kernel x(1-x)^n and bounds). It overlaps the 12-05 fork's unpushed `Core/NewtonDifferenceStep` branch; that branch should be dropped or rebased onto 12507, not merged as a second file. Its `size_newtonDiff_succ_natMul_le` (one step down costs n+1) is not yet in 12507 and could still retire `norm_delta_sub_one_le`.
- PadicZetaKummer 9 → 6 (PR 12459, `Core/PadicNatDensity`). `Core/GammaLocatedCut` (log Γ(y+m) cut, rate 1/(n+1)) merged.
- **Derivation to do (owner-assigned): the Hasse bound, no archimedean Γ/Mellin step.** Goal: replace mellin_kernel / norm_Gamma_mul_delta_le / norm_delta_le (HasseConvergence, 23 debt) by one located-cut statement giving polynomial-in-n growth of Δ_n(s) for Re s > 0. Warning recorded: Hermite–Genocchi with a sup bound gives only |(s)_n| (factorial) and is NOT sufficient; the decay of (x+1)^(-s-n) along the simplex, or Sondow's base-n differences, must be used. Literature first: Sondow 1994 (bib sondow1994-zeta-euler-transformation) is not ingested; Hasse 1930 missing. Plan: derive the bound for real s>0 first as a Core located cut (Δ_n(s) = ∫ kernel is positive-term, so a Beta-function identity may give it in closed form), then extend to complex s by the shift recurrence already in Core.
- Remaining after that: HasseFractionalDividedPower 14, ZetaGrowth 7, PadicZetaKummer 6.
