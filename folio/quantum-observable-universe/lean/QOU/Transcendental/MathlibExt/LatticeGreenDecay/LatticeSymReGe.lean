import QOU.Transcendental.MathlibExt.LatticeGreenDecay.Defs
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousDot
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousSq
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.CoshSubOneLe
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.FreqLe
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.LatticeSymEqCos
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.NormFreqSq
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp

/-!
# `latticeSym_re_ge`

Step of `QOU.Transcendental.MathlibExt.LatticeGreenDecay`; bean qou-okca.

Archimedean step: T3 latticeSym_re_ge
-/

set_option autoImplicit false

namespace LatticeGreenDecay

open Real

variable {ι : Type*} [Fintype ι]

/-- The real part of the symbol drops by at most a multiple of `|η|²`. -/
theorem latticeSym_re_ge {S : Finset (ι → ℤ)} {w : (ι → ℤ) → ℝ} (hw : ∀ e ∈ S, 0 ≤ w e)
    (hS : ∀ e ∈ S, -e ∈ S ∧ w (-e) = w e) :
    ∃ C, 0 < C ∧ ∀ k η : ι → ℝ, sq η ≤ 1 →
      ∑ e ∈ S, w e * (1 - cos (2 * π * dot e k)) - C * sq η ≤ (latticeSym S w k η).re := by
  obtain ⟨R, hR, hf⟩ := freq_le S
  have hW : 0 ≤ ∑ e ∈ S, w e := Finset.sum_nonneg hw
  refine ⟨(∑ e ∈ S, w e) * (R * exp √R) + 1, by positivity, fun k η h => ?_⟩
  have hη := sq_nonneg' η
  rw [latticeSym_eq_cos hS, Complex.re_sum]
  have key : ∀ e ∈ S, w e * (1 - cos (2 * π * dot e k)) - w e * (R * exp √R * sq η)
      ≤ ((w e : ℂ) * (1 - Complex.cos (freq e k η))).re := by
    intro e he
    have h1 : (Complex.cos (freq e k η)).re = cos (2 * π * dot e k) * cosh (2 * π * dot e η) := by
      rw [freq, Complex.cos_add_mul_I, ← Complex.ofReal_cos, ← Complex.ofReal_cosh,
        ← Complex.ofReal_sin, ← Complex.ofReal_sinh, ← Complex.ofReal_mul, ← Complex.ofReal_mul,
        Complex.sub_re, Complex.ofReal_re, Complex.re_ofReal_mul, Complex.I_re]
      ring
    rw [Complex.re_ofReal_mul, Complex.sub_re, Complex.one_re, h1, ← mul_sub]
    refine mul_le_mul_of_nonneg_left ?_ (hw e he)
    have h2 := hf e he 0 η
    rw [norm_freq_sq] at h2
    have h3 : (2 * π * dot e η) ^ 2 ≤ R * sq η := by
      have h0 : sq (0 : ι → ℝ) = 0 := by simp [sq]
      rw [dot_zero_right, h0] at h2
      nlinarith
    have h4 : |2 * π * dot e η| ≤ √R := Real.abs_le_sqrt (h3.trans (by nlinarith))
    have h5 : cosh (2 * π * dot e η) - 1 ≤ R * exp √R * sq η := by
      calc _ ≤ (2 * π * dot e η) ^ 2 * exp |2 * π * dot e η| := cosh_sub_one_le _
        _ ≤ (R * sq η) * exp √R := by gcongr
        _ = _ := by ring
    have h6 := Real.one_le_cosh (2 * π * dot e η)
    nlinarith [cos_le_one (2 * π * dot e k)]
  have := Finset.sum_le_sum key
  rw [Finset.sum_sub_distrib, ← Finset.sum_mul] at this
  nlinarith

end LatticeGreenDecay
