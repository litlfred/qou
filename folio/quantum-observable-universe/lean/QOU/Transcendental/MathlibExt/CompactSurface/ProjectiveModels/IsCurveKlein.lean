/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.CompactSurface.ProjectiveModels
import QOU.Transcendental.MathlibExt.CompactSurface.ProjectiveModels.IsCurveOfLinearEquiv
import QOU.Transcendental.MathlibExt.CompactSurface.ProjectiveModels.KleinLinInjective
import QOU.MathlibExt.RiemannHurwitz.KleinQuartic

set_option autoImplicit false

/-!
# Projective curves as Riemann surfaces: `isCurve_klein`

Archimedean step: T3 `isCurve_klein`
-/

open Filter Topology MvPolynomial RiemannRoch
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

namespace CompactSurface

/-- Klein's quartic `x³ y + y³ z + z³ x` in `ℙ²`. -/
noncomputable def kleinQuartic : MvPolynomial (Fin 3) ℂ := X 0 ^ 3 * X 1 + X 1 ^ 3 * X 2 + X 2 ^ 3 * X 0

variable {X : CompactRiemannSurface}
  [Algebra (Polynomial ℂ) (Mero X.X)] [Algebra (RatFunc ℂ) (Mero X.X)]
  [IsScalarTower (Polynomial ℂ) (RatFunc ℂ) (Mero X.X)] [IsScalarTower ℂ (Polynomial ℂ) (Mero X.X)]
  [IsScalarTower ℂ (RatFunc ℂ) (Mero X.X)] [FiniteDimensional (RatFunc ℂ) (Mero X.X)]
  [Algebra.IsSeparable (RatFunc ℂ) (Mero X.X)]

/-- **Klein's curve.** If the function field of a compact Riemann surface of genus 3 is the function field of Klein's quartic, the
surface is Klein's quartic in `ℙ²`. -/
theorem isCurve_klein (hg : RiemannRoch.genus ℂ (Mero X.X) = 3) {u v : Mero X.X} (h : IsKlein ℂ u v) :
    IsCurve X {kleinQuartic} := by
  obtain ⟨t, x, y, a1, a2, a3, a4, a5, a6, -, -, w, hw, rfl⟩ := h.exists_quartic
  have h1 := ((isCurve_quartic_iff hg).2 ⟨x, y, a1, a2, a3, a4, a5, a6⟩).2
  refine isCurve_of_linearEquiv h1 (LinearEquiv.ofInjectiveEndo _ (kleinLin_injective hw)) fun v => ?_
  have hc : 16 * (6 * w ^ 5 + 10 * w ^ 4 + 5 * w ^ 3 + 5 * w ^ 2 + 10 * w + 6) ≠ 0 := fun h0 => by
    have h2 : (1 : ℂ) = 0 := by
      linear_combination (3/112 * w^5 + 3/112*w^4 + 5/112*w^2 - 1/56*w + 5/112) * h0 -
        (18/7*w^4 + 30/7*w^3 - 3/7*w^2 + 15/7*w + 23/7) * hw
    exact one_ne_zero h2
  have h3 := KleinFourQuartic.klein_identity_hom hw (v 0) (v 1) (v 2) rfl rfl rfl
  have h4 : eval (kleinLin w v) (kkQuartic (3 * (w + w ^ 2 + w ^ 4))) =
      16 * (6 * w ^ 5 + 10 * w ^ 4 + 5 * w ^ 3 + 5 * w ^ 2 + 10 * w + 6) * eval v kleinQuartic := by
    simp only [kkQuartic, kleinQuartic, map_add, map_mul, map_pow, eval_X, eval_C]
    exact h3
  simp only [Set.mem_singleton_iff, forall_eq]
  change _ ↔ eval (kleinLin w v) _ = 0
  rw [h4, mul_eq_zero, or_iff_right hc]

end CompactSurface
