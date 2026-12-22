import QOU.Transcendental.StieltjesCompactDeterminacy.EqOfHasStieltjesMomentsOfIoiNull
import QOU.Transcendental.FrechetShohat
import Mathlib.Topology.ContinuousMap.Weierstrass
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# QOU.MathlibExt.StieltjesCompactDeterminacy

**Transcendental subgraph (moved from `QOU/Core/` 2026-11-27, bean `qou-e1uf`).**
Measures on `ℝ`, weak convergence and integrals are analytic, so this module
lives behind the boundary `QOU/Transcendental/`. The algebraic side of the
q-CLT uses finite moments in `ℤ[q]` (`QOU.Core.QGaussianMoments`) instead.

The **compact-support leg** of Stieltjes moment determinacy, proved
sorry-free on top of the predicates `HasStieltjesMoments` /
`StieltjesDeterminate` of `QOU.MathlibExt.FrechetShohat`.

## What is proved

1. `measure_Ioi_eq_zero_of_moment_bound` — if a finite measure `μ` on `ℝ`
   has Stieltjes moment data `M` with `M k ≤ C · R^k` for every `k`
   (`0 ≤ R`), then `μ (Ioi R) = 0`: the moment bound forces the support
   into `[0, R]` (Markov's inequality on `s^k`, then `k → ∞`).
2. `eq_of_ae_mem_Icc_of_moments_eq` — two finite measures on `ℝ`, both
   concentrated on a compact interval `[a, b]`, with equal integrals of
   every monomial `s^k` (all integrable), are equal (Weierstrass
   approximation on `[a, b]` + separation of finite measures by bounded
   continuous functions, `ext_of_forall_integral_eq_of_IsFiniteMeasure`).
3. `stieltjesDeterminate_of_moment_bound` — **main theorem**: if
   `M k ≤ C · R^k` for all `k` (some `C`, some `R ≥ 0`), then the Stieltjes
   moment problem for `M` is determinate (`StieltjesDeterminate M`).
4. `eq_of_hasStieltjesMoments_of_Ioi_null` — measure-level form: a
   probability measure `μ` supported in `[0, R]` is the unique probability
   measure on `[0, ∞)` with its moment sequence.

## What is NOT proved here

- Carleman's criterion (`CarlemanDeterminacyStieltjes`) and
  Fréchet–Shohat (`FrechetShohatStieltjes`) remain Mathlib-gap hypothesis
  classes in `FrechetShohat.lean`; nothing here instantiates them.
  Geometric moment growth (`M k ≤ C R^k`) is far stronger than Carleman
  and does NOT cover the factorial (Schwinger) moments `M k = k!`, which
  are the case the q-Borel kernel-convergence theorem needs.

-- Ref: [leitner2026] P. Billingsley, Probability and Measure, 3rd ed.,
-- Wiley 1995, Thm 30.1 (compactly supported / bounded measures are
-- determined by their moments); N. I. Akhiezer, The Classical Moment
-- Problem, Oliver & Boyd 1965, Ch. 2.

This file is split into a chain under `StieltjesCompactDeterminacy/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; it is the chain end.
Names and namespaces are unchanged.

-/
