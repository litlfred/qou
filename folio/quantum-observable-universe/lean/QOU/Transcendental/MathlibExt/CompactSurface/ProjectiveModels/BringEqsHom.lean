import QOU.Transcendental.MathlibExt.CompactSurface.CurveField
import QOU.Transcendental.MathlibExt.CompactSurface.Genus

/-!
# Bring's curve and the quartics as Riemann surfaces and as function fields: `bringEqs_hom`

One step towards `isCurve_bring_iff`; see `ProjectiveModels.lean`.

Archimedean step: T3 bringEqs_hom
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
open Set Filter Topology RiemannRoch
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

namespace CompactSurface

variable {X : CompactRiemannSurface}

section bring

open MvPolynomial

theorem bringEqs_hom : ∀ p ∈ bringEqs, ∃ d : ℕ, ∀ (c : ℂ) (v : Fin 5 → ℂ),
    eval (c • v) p = c ^ d * eval v p := by
  rintro p (rfl | rfl | rfl)
  · refine ⟨1, fun c v => ?_⟩
    simp only [map_sum, eval_X, Pi.smul_apply, smul_eq_mul, Finset.mul_sum, pow_one]
  · refine ⟨2, fun c v => ?_⟩
    simp only [map_sum, map_pow, eval_X, Pi.smul_apply, smul_eq_mul, Finset.mul_sum, mul_pow]
  · refine ⟨3, fun c v => ?_⟩
    simp only [map_sum, map_pow, eval_X, Pi.smul_apply, smul_eq_mul, Finset.mul_sum, mul_pow]

end bring

end CompactSurface
