import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Polynomial
import Mathlib.Analysis.Calculus.FDeriv.Pow
import Mathlib.Analysis.Complex.Basic
import MathlibExt.CurveDifferential.Points

/-!
# Functions on a plane curve are differentiable along a differentiable path

Archimedean step: T3 differentiableOn_point

## References
- [leitner2026] brings-surface/sw-classical-jet-exactness
-/

set_option autoImplicit false

open Polynomial MathlibExt.CurveDifferential

namespace QOU.Transcendental.BringsSurface

/-- If the coordinates `z` and `x` are differentiable along a path on a plane curve, then so is
every function of the curve. -/
-- Ref: [leitner2026] brings-surface/sw-classical-jet-exactness
theorem differentiableOn_point {P : ℂ[X][X]} (φ : ℝ → PlaneCurve P →ₐ[ℂ] ℂ) {s : Set ℝ}
    (hz : DifferentiableOn ℝ (fun t => φ t (PlaneCurve.z P)) s)
    (hx : DifferentiableOn ℝ (fun t => φ t (PlaneCurve.x P)) s) (f : PlaneCurve P) :
    DifferentiableOn ℝ (fun t => φ t f) s := by
  have h1 : ∀ c : ℂ[X], DifferentiableOn ℝ (fun t => φ t (algebraMap ℂ[X] _ c)) s := fun c => by
    have h : algebraMap ℂ[X] (PlaneCurve P) c = aeval (PlaneCurve.z P) c := by
      rw [PlaneCurve.z, aeval_algebraMap_apply, aeval_X_left_apply]
    simp only [h]
    induction c using Polynomial.induction_on' with
    | add p q hp hq =>
      simp only [map_add]
      exact (hp (by rw [PlaneCurve.z, aeval_algebraMap_apply, aeval_X_left_apply])).add
        (hq (by rw [PlaneCurve.z, aeval_algebraMap_apply, aeval_X_left_apply]))
    | monomial n a =>
      simp only [aeval_monomial, map_mul, map_pow, AlgHom.commutes]
      exact (hz.pow n).const_mul _
  have h2 : ∀ Q : ℂ[X][X], DifferentiableOn ℝ (fun t => φ t (aeval (PlaneCurve.x P) Q)) s :=
    fun Q => by
    induction Q using Polynomial.induction_on' with
    | add p q hp hq => simp only [map_add]; exact hp.add hq
    | monomial n a => simp only [aeval_monomial, map_mul, map_pow]; exact (h1 a).mul (hx.pow n)
  obtain ⟨⟨a, ⟨_, n, rfl⟩⟩, hf⟩ := IsLocalization.surj
    (Submonoid.powers (AdjoinRoot.mk P (derivative P))) f
  obtain ⟨Q, rfl⟩ := AdjoinRoot.mk_surjective a
  have hu : ∀ t, φ t (aeval (PlaneCurve.x P) (derivative P ^ n)) ≠ 0 := fun t => by
    rw [map_pow, map_pow]
    exact pow_ne_zero _ ((PlaneCurve.isUnit_aeval_x_derivative P).map (φ t)).ne_zero
  refine ((h2 Q).mul ((h2 (derivative P ^ n)).inv fun t _ => hu t)).congr fun t _ => ?_
  rw [Pi.mul_apply, Pi.inv_apply, eq_mul_inv_iff_mul_eq₀ (hu t), ← map_mul, PlaneCurve.aeval_x,
    PlaneCurve.aeval_x, map_pow]
  exact congrArg (φ t) hf

end QOU.Transcendental.BringsSurface
