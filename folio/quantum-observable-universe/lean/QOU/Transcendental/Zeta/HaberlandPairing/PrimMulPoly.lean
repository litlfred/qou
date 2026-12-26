import QOU.Transcendental.MathlibExt.UpperPrimitive.DecayingHasDerivAtPrim
import QOU.Transcendental.MathlibExt.UpperPrimitive.DecayingIntegrableOnRay
import QOU.Transcendental.Zeta.HaberlandPairing.IsLevelOneCuspFormDecaying
import QOU.Transcendental.Zeta.HaberlandPairing

/-!
# The primitive of `f` times a polynomial, through the moments

Step of Haberland's formula, `QOU.Transcendental.Zeta.HaberlandPairing.HaberlandFormula`.

Archimedean step: T3 prim_mul_poly
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.Haberland
open Complex MeasureTheory Set Filter Topology ComplexConjugate Polynomial PeriodPolynomial
open UpperPrimitive

variable {k w : ℕ} {f g : ℂ → ℂ}

/-- The moments `∫_z^{i∞} f(τ) τⁿ dτ`. -/
noncomputable def moment (f : ℂ → ℂ) (n : ℕ) (z : ℂ) : ℂ := prim (fun τ => f τ * τ ^ n) z

/-- The primitive of `f` times a polynomial, through the moments. -/
theorem prim_mul_poly (hf : IsLevelOneCuspForm k f) {p : ℂ[X]} (hp : p.natDegree ≤ w) {z : ℂ}
    (hz : 0 < z.im) :
    prim (fun τ => f τ * p.eval τ) z = ∑ n ∈ Finset.range (w + 1), p.coeff n * moment f n z := by
  simp only [moment, prim, ← integral_const_mul]
  rw [← integral_finset_sum _ fun n _ =>
    (((hf.decaying n).integrableOn_ray hz).mul_const I).const_mul _]
  refine integral_congr_ae (Eventually.of_forall fun t => ?_)
  beta_reduce
  rw [eval_eq_sum_range' (Nat.lt_succ_of_le hp), Finset.mul_sum, Finset.sum_mul]
  exact Finset.sum_congr rfl fun n _ => by ring

end QOU.Transcendental.Zeta.Haberland
