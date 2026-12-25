import QOU.Transcendental.MathlibExt.LatticeGreenDecay.Defs
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousDot
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousSq
import Mathlib.Analysis.SpecialFunctions.Gaussian.FourierTransform
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic

/-!
# `gaussSym_eq`

Step of `QOU.Transcendental.MathlibExt.LatticeGreenDecay`; bean qou-okca.

Archimedean step: T3 gaussSym_eq
-/

set_option autoImplicit false

namespace LatticeGreenDecay

open Real MeasureTheory

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

omit [DecidableEq ι] in
theorem gaussSym_eq {S : Finset (ι → ℤ)} {w : (ι → ℤ) → ℝ} {T : (ι → ℝ) →ₗ[ℝ] (ι → ℝ)}
    (hT : ∀ k l, ∑ e ∈ S, w e * (dot e k * dot e l) = 2 * ∑ j, T k j * T l j) (k η : ι → ℝ) :
    gaussSym S w k η
      = 4 * π ^ 2 * ∑ j, ((T k j : ℂ) + (T η j : ℂ) * Complex.I) ^ 2 := by
  have h1 : gaussSym S w k η = 2 * π ^ 2 * ((∑ e ∈ S, w e * (dot e k * dot e k) : ℝ) : ℂ)
      - 2 * π ^ 2 * ((∑ e ∈ S, w e * (dot e η * dot e η) : ℝ) : ℂ)
      + 4 * π ^ 2 * ((∑ e ∈ S, w e * (dot e k * dot e η) : ℝ) : ℂ) * Complex.I := by
    push_cast
    simp only [gaussSym, Finset.mul_sum, Finset.sum_mul, ← Finset.sum_sub_distrib,
      ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun e _ => ?_
    rw [freq]; push_cast
    linear_combination (2 * (w e : ℂ) * (π : ℂ) ^ 2 * (((dot e η : ℝ) : ℂ) : ℂ) ^ 2) * Complex.I_sq
  rw [h1, hT, hT, hT]
  push_cast
  simp only [Finset.mul_sum, Finset.sum_mul, ← Finset.sum_sub_distrib, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun j _ => ?_
  linear_combination (-(4 * (π : ℂ) ^ 2 * (T η j : ℂ) ^ 2)) * Complex.I_sq

end LatticeGreenDecay
