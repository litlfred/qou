import QOU.Transcendental.MathlibExt.UpperPrimitive.DecayingIntegrableOnRay
import QOU.Transcendental.Zeta.HaberlandPairing.IntegralIooMoment
import QOU.Transcendental.Zeta.HaberlandPairing.IsLevelOneCuspFormDecaying
import QOU.Transcendental.Zeta.HaberlandPairing.MomentI
import QOU.Transcendental.Zeta.HaberlandPairing.PrimMulPoly
import QOU.Transcendental.Zeta.HaberlandPairing.ShiftRay
import QOU.Transcendental.Zeta.HaberlandPairing

/-!
# The periods through the moments at `i`

Step of Haberland's formula, `QOU.Transcendental.Zeta.HaberlandPairing.HaberlandFormula`.

Archimedean step: T3 periodCoeff_eq
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.Haberland
open Complex MeasureTheory Set Filter Topology ComplexConjugate Polynomial PeriodPolynomial
open UpperPrimitive

variable {w : ℕ} {f g : ℂ → ℂ}

/-- The periods through the moments at `i`. -/
theorem periodCoeff_eq (hf : IsLevelOneCuspForm (w + 2) f) {n : ℕ} (hn : n ≤ w) :
    periodCoeff f n = moment f n I - (-1) ^ n * moment f (w - n) I := by
  obtain ⟨h1, h2⟩ := integral_Ioo_moment hf hn
  have h3 : IntegrableOn (fun t : ℝ => f (I * t) * (I * t) ^ n * I) (Ioi 1) := by
    have := ((hf.decaying n).integrableOn_ray (z := I) (by simp)).mul_const I
    refine (shift_ray _).1.mp (this.congr (Eventually.of_forall fun t => ?_))
    simp only [ofReal_add, ofReal_one]
    rw [show I + (t : ℂ) * I = I * (t + 1) by ring]
  have h4 : Ioi (0 : ℝ) = Ioc 0 1 ∪ Ioi 1 := (Ioc_union_Ioi_eq_Ioi zero_le_one).symm
  have h1' := (integrableOn_Ioc_iff_integrableOn_Ioo (μ := volume)).mpr h1
  rw [periodCoeff, h4, setIntegral_union (Ioc_disjoint_Ioi le_rfl) measurableSet_Ioi h1' h3,
    integral_Ioc_eq_integral_Ioo, h2, moment_I, moment_I]
  ring

end QOU.Transcendental.Zeta.Haberland
