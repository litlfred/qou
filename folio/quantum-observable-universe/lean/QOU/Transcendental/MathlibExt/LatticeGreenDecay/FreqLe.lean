import QOU.Transcendental.MathlibExt.LatticeGreenDecay.Defs
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousDot
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousSq
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.NormFreqSq
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.Complex.Trigonometric

/-!
# `freq_le`

Step of `QOU.Transcendental.MathlibExt.LatticeGreenDecay`; bean qou-okca.

Archimedean step: T3 freq_le
-/

set_option autoImplicit false

namespace LatticeGreenDecay

open Real

variable {ι : Type*} [Fintype ι]

/-- The square of the frequency of a step is at most `R (|k|² + |η|²)`, for one `R`. -/
theorem freq_le (S : Finset (ι → ℤ)) : ∃ R, 0 < R ∧ ∀ e ∈ S, ∀ k η : ι → ℝ,
    ‖freq e k η‖ ^ 2 ≤ R * (sq k + sq η) := by
  refine ⟨4 * π ^ 2 * (1 + ∑ e ∈ S, sq fun i => (e i : ℝ)), ?_, fun e he k η => ?_⟩
  · have h0 : ∀ e ∈ S, 0 ≤ sq fun i => (e i : ℝ) := fun e _ => sq_nonneg' _
    have := Finset.sum_nonneg h0
    positivity
  · have h1 := Finset.single_le_sum (f := fun e : ι → ℤ => sq fun i => (e i : ℝ))
      (fun e _ => sq_nonneg' fun i => (e i : ℝ)) he
    have h2 := dot_sq_le e k
    have h3 := dot_sq_le e η
    have hk := sq_nonneg' k
    have hη := sq_nonneg' η
    try simp only at h1
    have h4 : dot e k ^ 2 + dot e η ^ 2
        ≤ (1 + ∑ e ∈ S, sq fun i => (e i : ℝ)) * (sq k + sq η) := by nlinarith
    calc ‖freq e k η‖ ^ 2 = 4 * π ^ 2 * (dot e k ^ 2 + dot e η ^ 2) := norm_freq_sq e k η
      _ ≤ 4 * π ^ 2 * ((1 + ∑ e ∈ S, sq fun i => (e i : ℝ)) * (sq k + sq η)) :=
          mul_le_mul_of_nonneg_left h4 (by positivity)
      _ = _ := by ring

end LatticeGreenDecay
