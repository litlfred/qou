import MathlibExt.PlaneForms
import Mathlib.Analysis.SpecialFunctions.Gamma.Beta
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.MeasureTheory.Integral.Prod

/-!
# The volume integral of a simplex in three dimensions, step 1 of 7: `integrableOn_beta`

The overview is in `QOU.Transcendental.MathlibExt.IdealSimplexVolume`.

Archimedean step: T3 `MathlibExt.IdealSimplex.integrableOn_beta`
-/

set_option autoImplicit false

namespace MathlibExt.IdealSimplex

open MeasureTheory Set

/-- The integrand of the volume of a simplex. -/
noncomputable def volKernel (m : Fin 10 → ℝ) (x : ℝ × ℝ × ℝ) : ℝ := x.2.1 * x.2.2 ^ 2 / simplexQuad m x ^ 2

/-- The open cube. -/
def openCube : Set (ℝ × ℝ × ℝ) := Ioo 0 1 ×ˢ Ioo 0 1 ×ˢ Ioo 0 1

/-- The volume of the simplex, as a function of the values of the quadratic form. -/
noncomputable def cubeVolume (m : Fin 10 → ℝ) : ℝ := ∫ x in openCube, volKernel m x

/-- The values for which the integral converges. -/
def volDomain : Set (Fin 10 → ℝ) := {m | (∀ i, i.1 < 4 → 0 ≤ m i) ∧ ∀ i, 4 ≤ i.1 → 0 < m i}

/-- An integrable bound for the integrand. -/
noncomputable def volBound (x : ℝ × ℝ × ℝ) : ℝ :=
  (Real.rpow x.1 (-(3 / 4)) * Real.rpow (1 - x.1) (-(3 / 4))) *
    ((Real.rpow x.2.1 (-(1 / 2)) * Real.rpow (1 - x.2.1) (-(3 / 4))) * Real.rpow (1 - x.2.2) (-(1 / 2)))

/-- The integrand of the beta function is integrable on the unit interval. -/
theorem integrableOn_beta {a b : ℝ} (ha : -1 < a) (hb : -1 < b) :
    IntegrableOn (fun x : ℝ => x ^ a * (1 - x) ^ b) (Ioo 0 1) := by
  have h := Complex.betaIntegral_convergent (u := (a + 1 : ℝ)) (v := (b + 1 : ℝ))
    (by rw [Complex.ofReal_re]; linarith) (by rw [Complex.ofReal_re]; linarith)
  have h' := ((intervalIntegrable_iff_integrableOn_Ioo_of_le zero_le_one).1 h).norm
  refine IntegrableOn.congr_fun h' (fun x hx => ?_) measurableSet_Ioo
  have h₁ : (1 - (x : ℂ)) = ((1 - x : ℝ) : ℂ) := by push_cast; ring
  have e₁ : (((a + 1 : ℝ) : ℂ) - 1) = (a : ℂ) := by push_cast; ring
  have e₂ : (((b + 1 : ℝ) : ℂ) - 1) = (b : ℂ) := by push_cast; ring
  simp only [norm_mul]
  rw [h₁, e₁, e₂, Complex.norm_cpow_eq_rpow_re_of_pos hx.1, Complex.norm_cpow_eq_rpow_re_of_pos (sub_pos.2 hx.2)]
  rfl

end MathlibExt.IdealSimplex
