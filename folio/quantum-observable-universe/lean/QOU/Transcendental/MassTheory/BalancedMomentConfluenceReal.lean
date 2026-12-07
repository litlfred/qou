import QOU.MassTheory.BalancedMomentConfluence
import QOU.Transcendental.MassTheory.BalancedKernelConfluence
import Mathlib.Data.Real.Sqrt
import Mathlib.Analysis.SpecialFunctions.Log.Basic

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
-/

set_option autoImplicit false

namespace QOU.Archimedean.BalancedMomentConfluence

open Finset Filter Topology MeasureTheory
open QOU.Mass.QDifferenceConfluentObstruction (qint qfact)
open QOU.MathlibExt.FrechetShohat

/-- The real balanced normalizer in the substrate variable `q`:
`N^bal_q(n) = balancedNormalizer (√q) n`. For `q > 0` this is
`q^{−(n−1)(n−2)/4}·[n−1]_q!`, the quarter-powers of `q` being integer powers
of `√q`. -/
noncomputable def balancedNormalizerR (q : ℝ) (n : ℕ) : ℝ :=
  balancedNormalizer (Real.sqrt q) n

/-- Continuity of `v ↦ [k]_v` on `ℝ`. -/
theorem continuous_qint (k : ℕ) : Continuous fun v : ℝ => qint v k := by
  simp only [qint]
  exact continuous_finset_sum _ fun i _ => continuous_pow i

/-- Continuity of `v ↦ [m]_v!` on `ℝ`. -/
theorem continuous_qfact (m : ℕ) : Continuous fun v : ℝ => qfact v m := by
  induction m with
  | zero =>
      show Continuous fun _ : ℝ => (1 : ℝ)
      exact continuous_const
  | succ m ih =>
      show Continuous fun v : ℝ => qint v (m + 1) * qfact v m
      exact (continuous_qint (m + 1)).mul ih

/-- Continuity of `w ↦ balancedNormalizer w n` away from `0`. -/
theorem continuousAt_balancedNormalizer {v : ℝ} (hv : v ≠ 0) (n : ℕ) :
    ContinuousAt (fun w : ℝ => balancedNormalizer w n) v := by
  simp only [balancedNormalizer]
  exact ((continuous_pow _).continuousAt.inv₀ (pow_ne_zero _ hv)).mul
    ((continuous_qfact _).comp (continuous_pow 2)).continuousAt

/-- **The per-`n` balanced moment confluence:** `N^bal_q(n) → (n−1)!` as `q → 1`. -/
theorem tendsto_balancedNormalizerR (n : ℕ) :
    Tendsto (fun q : ℝ => balancedNormalizerR q n) (𝓝 1)
      (𝓝 ((n - 1).factorial : ℝ)) := by
  have h : ContinuousAt (fun q : ℝ => balancedNormalizerR q n) 1 := by
    have h2 : ContinuousAt (fun v : ℝ => balancedNormalizer v n) (Real.sqrt 1) := by
      rw [Real.sqrt_one]
      exact continuousAt_balancedNormalizer one_ne_zero n
    exact h2.comp Real.continuous_sqrt.continuousAt
  have hval : balancedNormalizerR (1 : ℝ) n = ((n - 1).factorial : ℝ) := by
    simp [balancedNormalizerR, Real.sqrt_one]
  simpa [hval] using h.tendsto

/-- Sequence form of the confluence: along any `qs → 1`,
`N^bal_{qs j}(n) → (n−1)!`. -/
theorem tendsto_balancedNormalizerR_seq {qs : ℕ → ℝ}
    (hqs : Tendsto qs atTop (𝓝 1)) (n : ℕ) :
    Tendsto (fun j => balancedNormalizerR (qs j) n) atTop
      (𝓝 ((n - 1).factorial : ℝ)) :=
  (tendsto_balancedNormalizerR n).comp hqs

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
