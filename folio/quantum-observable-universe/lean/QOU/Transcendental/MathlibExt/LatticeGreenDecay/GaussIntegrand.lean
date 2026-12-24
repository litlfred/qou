import QOU.Transcendental.MathlibExt.LatticeGreenDecay.Defs
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousDot
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousSq
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.GaussSymEq
import Mathlib.Analysis.SpecialFunctions.Gaussian.FourierTransform
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic

/-!
# `gauss_integrand`

Step of `QOU.Transcendental.MathlibExt.LatticeGreenDecay`; bean qou-okca.

Archimedean step: T3 gauss_integrand
-/

set_option autoImplicit false

namespace LatticeGreenDecay

open Real MeasureTheory

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

variable {S : Finset (ι → ℤ)} {w : (ι → ℤ) → ℝ} {T U : (ι → ℝ) →ₗ[ℝ] (ι → ℝ)}

omit [DecidableEq ι] in
/-- The integrand is a Gaussian in `T k`. -/
theorem gauss_integrand
    (hT : ∀ k l, ∑ e ∈ S, w e * (dot e k * dot e l) = 2 * ∑ j, T k j * T l j)
    (hU : ∀ v k, ∑ j, U v j * T k j = ∑ j, v j * k j) (t : ℝ) (v : ι → ℤ) (k η : ι → ℝ) :
    tilt η v * (chi v k * Complex.exp (-(t * gaussSym S w k η)))
      = Complex.exp ((4 * π ^ 2 * t * sq (T η) - 2 * π * dot v η : ℝ))
        * Complex.exp (-((4 * π ^ 2 * t : ℝ) : ℂ) * ∑ j, (T k j : ℂ) ^ 2
          + ∑ j, (2 * π * Complex.I * (U (fun i => (v i : ℝ)) j - 4 * π * t * T η j)) * T k j) := by
  have hv : dot v k = ∑ j, U (fun i => (v i : ℝ)) j * T k j := (hU _ k).symm
  rw [tilt, chi, ← Complex.exp_add, ← Complex.exp_add, ← Complex.exp_add, gaussSym_eq hT, hv, sq]
  congr 1
  push_cast
  simp only [Finset.mul_sum, Finset.sum_mul, neg_mul, ← Finset.sum_neg_distrib]
  rw [sub_eq_add_neg, add_right_comm, add_comm (-(2 * (π : ℂ) * ((dot v η : ℝ) : ℂ)))]
  congr 1
  simp only [← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun j _ => ?_
  linear_combination (-(4 * (π : ℂ) ^ 2 * t * (T η j : ℂ) ^ 2)) * Complex.I_sq

end LatticeGreenDecay
