import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import QOU.Nuclear.BohrWheelerSpheroidShapeFactors

/-!
# BohrWheelerSpheroidShapeFactors: the archimedean step

The algebraic part of this module lives in `QOU.Nuclear.BohrWheelerSpheroidShapeFactors`
(namespace `QOU.Nuclear.BohrWheelerSpheroid`): jets, the even-quartic coefficients and every
shape-factor identity, over a commutative ring, for any `PolarMean`. This file keeps what
needs the real place: the interval integral `∫_{-1}^{1}` over the polar cosine is a
`PolarMean`, i.e. `15 ∫ (a₀ + a₂ x² + a₄ x⁴) = 30 a₀ + 10 a₂ + 6 a₄`
(`even_quartic_integral`). With it, every statement there reads as a statement about the
actual surface, volume and Coulomb integrals of the deformed drop.

Archimedean step: T3 even_quartic_integral
-/

namespace QOU.Nuclear.BohrWheelerSpheroid

open intervalIntegral

/-- **The polar-cosine integral of an even quartic**, cleared of denominators:
`15 ∫_{-1}^{1} (a₀ + a₂ x² + a₄ x⁴) dx = 30 a₀ + 10 a₂ + 6 a₄`. -/
theorem even_quartic_integral (a₀ a₂ a₄ : ℝ) :
    15 * ∫ x in (-1 : ℝ)..1, (a₀ + a₂ * x ^ 2 + a₄ * x ^ 4) = 30 * a₀ + 10 * a₂ + 6 * a₄ := by
  have hd : ∀ x ∈ Set.uIcc (-1 : ℝ) 1,
      HasDerivAt (fun x : ℝ => 15 * a₀ * x + 5 * a₂ * x ^ 3 + 3 * a₄ * x ^ 5)
        (15 * (a₀ + a₂ * x ^ 2 + a₄ * x ^ 4)) x := by
    intro x _
    have := ((((hasDerivAt_id x).const_mul (15 * a₀)).add
      ((hasDerivAt_pow 3 x).const_mul (5 * a₂))).add ((hasDerivAt_pow 5 x).const_mul (3 * a₄)))
    convert this using 1 <;> first | rfl | ring | (funext t; simp only [Pi.add_apply, Pi.sub_apply, id]) |
      (funext t; simp only [Pi.add_apply, Pi.sub_apply, id]; ring)
  rw [← integral_const_mul, integral_eq_sub_of_hasDerivAt hd
    (Continuous.intervalIntegrable (by fun_prop) _ _)]
  ring

/-- The real polar mean: `I (a₀, a₂, a₄) = ∫_{-1}^{1} (a₀ + a₂ x² + a₄ x⁴) dx`. -/
noncomputable def realPolarMean : PolarMean ℝ where
  I a₀ a₂ a₄ := ∫ x in (-1 : ℝ)..1, (a₀ + a₂ * x ^ 2 + a₄ * x ^ 4)
  law := even_quartic_integral

end QOU.Nuclear.BohrWheelerSpheroid
