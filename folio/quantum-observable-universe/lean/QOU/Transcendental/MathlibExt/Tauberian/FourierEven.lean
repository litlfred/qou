import Mathlib.Analysis.Distribution.FourierSchwartz
import Mathlib.MeasureTheory.Group.Integral

/-!
# The Fourier transform of an even function

The Fourier transform of an even real function is real.

Archimedean step: T3 `fourier_even_real`
-/

set_option autoImplicit false

namespace Tauberian

open MeasureTheory Complex FourierTransform
open scoped ComplexConjugate

/-- The Fourier transform of an even real function is real. -/
theorem fourier_even_real {r : ℝ → ℝ} (h : ∀ x, r (-x) = r x) (u : ℝ) :
    conj (𝓕 (fun x => (r x : ℂ)) u) = 𝓕 (fun x => (r x : ℂ)) u := by
  rw [Real.fourierIntegral_real_eq_integral_exp_smul, ← integral_conj, ← integral_neg_eq_self]
  refine integral_congr_ae (Filter.Eventually.of_forall fun v => ?_)
  show conj (cexp _ • (r (-v) : ℂ)) = _ • _
  rw [h, smul_eq_mul, smul_eq_mul, map_mul, conj_ofReal, ← Complex.exp_conj, map_mul, conj_I, conj_ofReal]
  congr 2; push_cast; ring

end Tauberian
