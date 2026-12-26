import QOU.Transcendental.MathlibExt.LatticeGreenDecay.Defs
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousDot
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousSq
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.CosTaylor
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.FreqLe
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.LatticeSymEqCos
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.Complex.Trigonometric

/-!
# The symbol and its quadratic part at a complex frequency

`latticeSym` is the symbol `∑ w e (1 - e^{2π i e·(k + i η)})`, `gaussSym` its quadratic part
`2π² ∑ w e (e·(k + i η))²`.  For a symmetric walk they differ by the fourth power of the frequency, and
the real part of each is the value at `k` up to a multiple of `|η|²`.

Step of `QOU.Transcendental.MathlibExt.LatticeGreenDecay`; bean qou-okca.

Archimedean step: T3 sym_sub_le
-/

set_option autoImplicit false

namespace LatticeGreenDecay

open Real

variable {ι : Type*} [Fintype ι]

/-- **The symbol minus its quadratic part is of fourth order**, uniformly for `|k|² + |η|² ≤ r`. -/
theorem sym_sub_le {S : Finset (ι → ℤ)} {w : (ι → ℤ) → ℝ} (hw : ∀ e ∈ S, 0 ≤ w e)
    (hS : ∀ e ∈ S, -e ∈ S ∧ w (-e) = w e) (r : ℝ) :
    ∃ C, 0 < C ∧ ∀ k η : ι → ℝ, sq k + sq η ≤ r →
      ‖latticeSym S w k η - gaussSym S w k η‖ ≤ C * (sq k + sq η) ^ 2 := by
  obtain ⟨R, hR, hf⟩ := freq_le S
  have hW : 0 ≤ ∑ e ∈ S, w e := Finset.sum_nonneg hw
  refine ⟨(∑ e ∈ S, w e) * (R ^ 2 * exp √(R * r)) + 1, by positivity, fun k η h => ?_⟩
  rw [latticeSym_eq_cos hS, gaussSym, ← Finset.sum_sub_distrib]
  have hE : 0 ≤ sq k + sq η := add_nonneg (sq_nonneg' k) (sq_nonneg' η)
  calc _ ≤ ∑ e ∈ S, w e * (R ^ 2 * exp √(R * r) * (sq k + sq η) ^ 2) := by
        refine norm_sum_le_of_le _ fun e he => ?_
        rw [← mul_sub, norm_mul, Complex.norm_real, Real.norm_of_nonneg (hw e he)]
        refine mul_le_mul_of_nonneg_left ((cos_taylor _).trans ?_) (hw e he)
        have h1 := hf e he k η
        have h2 : ‖freq e k η‖ ≤ √(R * r) := Real.le_sqrt_of_sq_le (h1.trans (by gcongr))
        calc ‖freq e k η‖ ^ 4 * exp ‖freq e k η‖
            = (‖freq e k η‖ ^ 2) ^ 2 * exp ‖freq e k η‖ := by ring
          _ ≤ (R * (sq k + sq η)) ^ 2 * exp √(R * r) := by gcongr
          _ = _ := by ring
    _ = (∑ e ∈ S, w e) * (R ^ 2 * exp √(R * r)) * (sq k + sq η) ^ 2 := by
        rw [← Finset.sum_mul]; ring
    _ ≤ _ := by nlinarith [_root_.sq_nonneg (sq k + sq η)]

end LatticeGreenDecay
