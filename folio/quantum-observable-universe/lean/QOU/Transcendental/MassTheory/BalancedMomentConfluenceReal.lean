import QOU.Transcendental.MassTheory.BalancedMomentConfluenceReal.TendstoBalancedNormalizerRSeq

/-!
# Real-analytic `q → 1` confluence of the balanced q-Borel normalizer

Real-analytic half of `QOU.Archimedean.BalancedMomentConfluence`, placed inside
the `QOU/Transcendental/` analytic boundary (`qou-dk7p`).

Specialises the algebraic half-variable normalizer `balancedNormalizer` of
`QOU.MassTheory.BalancedMomentConfluence` at `v = √q`, proves continuity and the
per-`n` limit `N^bal_q(n) → (n - 1)!` as `q → 1`, records the `BalancedH2Expansion`
hypothesis class, and discharges the `hmom` moment-convergence premise of
`balanced_kernel_tendsto_schwinger`.

-- Ref: [leitner2026] predicted-spectra, conj:schwinger-measure-computational-time;
--      docs/audits/2026-07-25-balanced-moment-confluence-lean.md; bean `qou-dk7p`.

The earlier steps of this file are a chain of modules under `BalancedMomentConfluenceReal/`, one
archimedean step each (issue #12834).

Archimedean step: T2 balanced_kernel_tendsto_schwinger_of_confluence
-/
set_option autoImplicit false

namespace QOU.Archimedean.BalancedMomentConfluence

open Finset Filter Topology MeasureTheory
open QOU.Mass.QDifferenceConfluentObstruction (qint qfact)
open QOU.MathlibExt.FrechetShohat

/-- **The quantitative `h²` asymptotic (probe-exact, Lean-open) —
content-bearing hypothesis class, NO instance in this repo.** -/
class BalancedH2Expansion : Prop where
  /-- Remainder bound `O(h⁴)` for `log(N^bal_{e^h}(n)/(n-1)!) - c₂(n) h²`. -/
  expansion : ∀ n : ℕ, ∃ C : ℝ, 0 < C ∧ ∃ δ : ℝ, 0 < δ ∧
    ∀ h : ℝ, 0 < h → h < δ →
      |Real.log (balancedNormalizerR (Real.exp h) n / ((n - 1).factorial : ℝ))
          - (((n - 1) * (n - 2) * (2 * n + 3) : ℕ) : ℝ) / 144 * h ^ 2|
        ≤ C * h ^ 4

/-- **Balanced-kernel weak convergence with `hmom` DISCHARGED** via
`tendsto_balancedNormalizerR_seq`. -/
theorem balanced_kernel_tendsto_schwinger_of_confluence
    [FrechetShohatStieltjes] [CarlemanDeterminacyStieltjes]
    (K : ℕ → ProbabilityMeasure ℝ) (qs : ℕ → ℝ)
    (hqs : Tendsto qs atTop (𝓝 1))
    (hsupp : ∀ j, (K j : Measure ℝ) (Set.Iio 0) = 0)
    (hint : ∀ j k, Integrable (fun s : ℝ => s ^ k) (K j : Measure ℝ))
    (hrep : ∀ j k, ∫ s, s ^ k ∂(K j : Measure ℝ)
      = balancedNormalizerR (qs j) (k + 1)) :
    Tendsto K atTop (𝓝 schwingerProbabilityMeasure) := by
  refine QOU.Archimedean.BalancedKernelConfluence.balanced_kernel_tendsto_schwinger
    K hsupp hint fun k => ?_
  have h := tendsto_balancedNormalizerR_seq hqs (k + 1)
  rw [Nat.add_sub_cancel] at h
  simpa [hrep] using h

end QOU.Archimedean.BalancedMomentConfluence
