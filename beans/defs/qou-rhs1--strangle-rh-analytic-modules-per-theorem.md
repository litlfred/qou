---
# qou-rhs1
$schema: bean/1.0.0
title: 'STRANGLE: RH-thread analytic modules admitted over the per-theorem ratchet (Carlson, ζ growth, Hasse convergence, ...)'
status: completed
type: task
priority: normal
tags:
    - lean
    - strangler
    - transcendental-per-theorem
    - rh
    - paper-qou
created_at: 2026-12-04T22:35:00Z
updated_at: 2026-12-22T17:22:39Z
parent: qou-tnz0
---

## Why

Dec 4 2026 the RH thread (cmsg_01CLiYvjTLE97k3bqmy2GDQM6NhBgrQehrPrA5vVAjLPvD) merged new analytic modules in QOU/Transcendental/Zeta whose archimedean-theorem count exceeds the transcendental-per-theorem ratchet's one-per-module rule. Card cmsg_01CLiYvjTLE97k3bqmy2GDQMRxa5KNZvUEc7415imgey3t "Admit with debt bean" (recommended option, applied under Carl's standing rule via the coordinator, 22:34Z). Each PR body carries a `Strangler-admit: transcendental-per-theorem <n> — <module>` line.

Admitted (initial): HasseConvergence 26 (#11465), ContinuationBoundary 6 (#11498), CarlsonTheorem 24, CarlsonReduction 10, ZetaGrowth 7 (#11505), HasseFractionalDividedPower 14 (#11509). Also: PadicZetaKummer 9 (#11497); ArchimedeanExpCut 2, ArchimedeanGammaCut 3 (#11510); GammaMultiplication 11, GammaStandardRelations 11 (#11515); GammaKnownCases 57 (#11566); GammaGaussSpectralDual 8 (was 5; +3 Hasse–Davenport n=1,2 and reduction to n≥3), KloostermanSelbergDual 2 (#11573); BraidSpectralConjectures 3 (#11554); SpectralLinearIndependence 11 (#11562); JonesRootOfUnityWeights 7, HaberlandPairing 5, WeilPositivity 9 (#11570). Base-ring reviewed exceptions: Core/BracketCut (#11510), FunctionField/ThakurGammaFinite (#11557), GaussSumSpectralDual (#11573), HasseDavenportTwo (#11573, finite-field binder). Added 2026-12-11: FunctionalEquationOneStep 4 (#13450; one T2 step theta_inversion; the four 'algebraic' hits are statements on Mathlib's completed ζ).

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

## Update 2026-12-07 (thread "Prove the Hasse bound", project QOU; wave 2b)

- **Sondow's bound proved** (`QOU/Transcendental/Zeta/SondowBound.lean`, T3, one statement): ‖Δ_k (x+l)^(−s)‖ ≤ ∏_{l<k}‖s+l‖ · x^(−(Re s+k)) for x>0, Re s+k ≥ 0. FTC once per difference; no Γ, no Mellin.
- **Euler transform** (`QOU/Transcendental/Core/EulerTransform.lean`, T2, one statement) and Core `fwdDiff_succ`, `fwdDiff_add`, `fwdDiff_mul_left`.
- HasseConvergence: convergence everywhere, the Re s>1 identity and entireness rebuilt on them. Debt 23 → 15. The Mellin uniform bound stays only as ContinuationBoundary (H1) and the HasseFractionalDividedPower Mellin step. Old file in fsh-guts `retired-lean/hasse-mellin-route-2026-12-07`.
- Fixed a main break from #12507 in HasseFractionalDividedPower (beta_reduce).
- Branch `claude/project-thread-8ugy22`, pushed; ratchet-diff clean 9/9; KG PASS. PR waits on the owner's go-ahead (issue #12458 comment).
- Next: ContinuationBoundary H1 could take Sondow's bound instead of the Γ strip bound (then mellin_kernel/norm_delta_le/gammaRatio/continuousOn_gammaRatio leave the convergence family); move delta_succ_sub_one/delta_zero/delta_neg_nat to Core.

## Update 2026-12-11

All 20 RH-thread PRs landed on main via merge train #11812 (2026-12-05). The two RH-thread debt branches (claude/rhs1-hasse-newton-core-1796429523, claude/rhs1-gamma-lattice-core-1796429523) are SUPERSEDED: main already carries the same moves and more (Core/NewtonDifference 947912edb0c; Core/GammaMonomial{Algebra,Reduction} 3618c7e6ca5, 3a8bc86c363, f946e312744; strangler hand-split 483a1670fc6). No PRs opened from them; branches kept, not to be merged.

Current per-theorem debt on origin/main 82523a7fc5a: HasseConvergence 13 (was 26), CarlsonTheorem 16 (was 24), CarlsonReduction 0 (split, was 10), ZetaGrowth 7, ContinuationBoundary 6, PadicZetaKummer 6 (was 9), GammaMultiplication 11, SpectralLinearIndependence 5 (was 11), WeilPositivity 5 (was 9). Remaining work: the modules above.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22 claim
Claimed by thread "Clear stalled milestone items, part 2". Re-measuring the per-theorem debt on current main first.

## 2026-12-22 completed (session_01Qmmkt8g4fxNdSNvS5gDFek)
Re-measured on main, 2026-12-22 (scripts/transcendental-per-theorem-audit.py): per-theorem debt is 0 in every named module and its chain (HasseConvergence, ContinuationBoundary, CarlsonTheorem, CarlsonReduction, ZetaGrowth, HasseFractionalDividedPower, PadicZetaKummer, ArchimedeanExpCut, ArchimedeanGammaCut, GammaMultiplication, GammaStandardRelations, GammaKnownCases, GammaGaussSpectralDual, KloostermanSelbergDual, SpectralLinearIndependence, JonesRootOfUnityWeights, HaberlandPairing, WeilPositivity, SondowBound). BraidSpectralConjectures is now in QOU/Core; FunctionalEquationOneStep is not on main under that name (the θ step is Zeta/ThetaInversion). No Zeta module is left in the ratchet baseline.
