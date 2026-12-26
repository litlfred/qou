/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Polynomial.Bivariate
import MathlibExt.CurveDifferential.Derivation
import MathlibExt.CurveDifferential.PlaneCurve

/-!
# Points of a plane curve, and its first jet

`P` is a polynomial in `x` with coefficients in `R[z]`, and `PlaneCurve P` the ring of the curve
`P(x, z) = 0` away from the points with `∂P/∂x = 0`. A solution `(x₀, z₀)` with `∂P/∂x` a unit there
is a point of the curve (`exists_point`). For the derivation `δ = d/dz`, the first jet `δ x` is
the implicit derivative: `∂P/∂x · δ x = -∂P/∂z` (`first_jet`).
-/

set_option autoImplicit false

open Polynomial KaehlerDifferential

namespace MathlibExt.CurveDifferential.PlaneCurve

universe u

variable {R : Type u} [CommRing R] (P : R[X][X])

/-- The function `z` on the curve. -/
noncomputable def z : PlaneCurve P := algebraMap R[X] _ X

/-- `dz` generates the differentials of the curve. -/
theorem span_D_z : Submodule.span (PlaneCurve P) {D R (PlaneCurve P) (z P)} = ⊤ :=
  span_D_eq_top R (PlaneCurve P)

/-- The derivation `d/dz` exists on the curve and is unique. -/
theorem existsUnique_d_dz : ∃! δ : Derivation R (PlaneCurve P) (PlaneCurve P), δ (z P) = 1 :=
  existsUnique_derivation R (PlaneCurve P)

variable {P}

/-- A point of the curve is determined by its coordinates. -/
theorem hom_ext_base {C : Type*} [CommRing C] [Algebra R C] {f g : PlaneCurve P →ₐ[R] C}
    (hz : f (z P) = g (z P)) (hx : f (x P) = g (x P)) : f = g := by
  let i : R[X] →ₐ[R] PlaneCurve P := IsScalarTower.toAlgHom R R[X] (PlaneCurve P)
  have hfg : f.comp i = g.comp i := Polynomial.algHom_ext hz
  letI : Algebra R[X] C := (f.comp i).toRingHom.toAlgebra
  let f' : PlaneCurve P →ₐ[R[X]] C := { f.toRingHom with commutes' := fun _ => rfl }
  let g' : PlaneCurve P →ₐ[R[X]] C :=
    { g.toRingHom with commutes' := fun c => (DFunLike.congr_fun hfg c).symm }
  have h : f' = g' := hom_ext (P := P) hx
  exact AlgHom.ext fun a => DFunLike.congr_fun h a

/-- **Points of the curve**: a solution of `P(x₀, z₀) = 0` at which `∂P/∂x` is a unit. -/
theorem exists_point {C : Type*} [CommRing C] [Algebra R C] (z₀ x₀ : C)
    (h0 : eval₂ (aeval z₀ : R[X] →ₐ[R] C).toRingHom x₀ P = 0)
    (h1 : IsUnit (eval₂ (aeval z₀ : R[X] →ₐ[R] C).toRingHom x₀ (derivative P))) :
    ∃ φ : PlaneCurve P →ₐ[R] C, φ (z P) = z₀ ∧ φ (x P) = x₀ := by
  letI : Algebra R[X] C := (aeval z₀ : R[X] →ₐ[R] C).toRingHom.toAlgebra
  haveI : IsScalarTower R R[X] C := IsScalarTower.of_algebraMap_eq fun r =>
    ((aeval z₀ : R[X] →ₐ[R] C).commutes r).symm
  obtain ⟨f, hf⟩ := exists_hom (P := P) x₀ h0 h1
  refine ⟨f.restrictScalars R, ?_, hf⟩
  exact (f.commutes X).trans (aeval_X z₀)

/-- **The first jet of `x` is the implicit derivative.** `P.map d/dz`, with the derivative taken in
the coefficients, is `∂P/∂z`. -/
theorem first_jet (δ : Derivation R (PlaneCurve P) (PlaneCurve P)) (hδ : δ (z P) = 1) :
    aeval (x P) (derivative P) * δ (x P) =
      -P.sum fun n c => algebraMap R[X] (PlaneCurve P) (derivative c) * x P ^ n := by
  have hc : ∀ c : R[X], δ (algebraMap R[X] (PlaneCurve P) c) =
      algebraMap R[X] (PlaneCurve P) (derivative c) := fun c => by
    have h : algebraMap R[X] (PlaneCurve P) c = aeval (z P) c := by
      rw [z, aeval_algebraMap_apply, aeval_X_left_apply]
    have h' : algebraMap R[X] (PlaneCurve P) (derivative c) = aeval (z P) (derivative c) := by
      rw [z, aeval_algebraMap_apply, aeval_X_left_apply]
    rw [h, h', δ.map_aeval, hδ, smul_eq_mul, mul_one]
  have key : ∀ Q : R[X][X], δ (aeval (x P) Q) = aeval (x P) (derivative Q) * δ (x P) +
      Q.sum fun n c => algebraMap R[X] (PlaneCurve P) (derivative c) * x P ^ n := fun Q => by
    induction Q using Polynomial.induction_on' with
    | add p q hp hq =>
      rw [Polynomial.sum_add_index _ _ _ (by simp) (by intros; simp [add_mul]), map_add, map_add,
        hp, hq, derivative_add, map_add]
      ring
    | monomial n c =>
      rw [Polynomial.sum_monomial_index _ _ (by simp), aeval_monomial, δ.leibniz, δ.leibniz_pow, hc,
        derivative_monomial, aeval_monomial]
      simp only [smul_eq_mul, nsmul_eq_mul, map_mul, map_natCast]
      ring
  have h := key P
  rw [aeval_x_self, map_zero] at h
  exact eq_neg_of_add_eq_zero_left h.symm

end MathlibExt.CurveDifferential.PlaneCurve
