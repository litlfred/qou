/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.BringsSurface.SurfaceFunctionField.IsEmbeddingOfIsCurve

set_option autoImplicit false

/-!
# The meromorphic functions on a projective curve: `aeval_eq_zero`

Archimedean step: T3 `aeval_eq_zero`
-/

open Filter Topology RiemannRoch MvPolynomial

open scoped Manifold ContDiff

namespace RiemannSurfaceField

section curve

open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

variable (X : CompactRiemannSurface)

variable {X}

/-- The coordinates in the field of meromorphic functions satisfy the equations of the curve. -/
theorem aeval_eq_zero {n : ℕ} {I : Set (MvPolynomial (Fin (n + 1)) ℂ)} {F : X.X → X.X → Fin (n + 1) → ℂ} (hF : IsEmbedding F)
    (hI : ∀ v : Fin (n + 1) → ℂ, v ≠ 0 → ((∀ p ∈ I, eval v p = 0) ↔ ∃ x, ∃ c : ℂ, c ≠ 0 ∧ v = c • F x x)) {p : X.X}
    {l : Fin (n + 1)} (hl : F p p l ≠ 0) (P) (hP : P ∈ I) : aeval (fun i => hF.quot i l) P = 0 := by
  obtain ⟨a, ha⟩ := aeval_ofMap (fun i => hF.mero_ratio i l) P
  refine ha.trans (MeroFun.ofMap_eq_zero.2 fun q => (hF.eventually_coord_ne hl q).mono fun x hx => ?_)
  refine (hI _ fun e => ?_).2 ⟨x, (F x x l)⁻¹, inv_ne_zero hx, funext fun i => ?_⟩ P hP
  · exact one_ne_zero ((div_self hx).symm.trans (congrFun e l))
  · exact div_eq_inv_mul _ _

end curve

end RiemannSurfaceField
