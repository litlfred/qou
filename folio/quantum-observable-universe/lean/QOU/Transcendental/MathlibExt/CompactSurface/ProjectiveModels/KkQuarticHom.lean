import QOU.Transcendental.MathlibExt.CompactSurface.ProjectiveModels.IsCurveBringIff

/-!
# Bring's curve and the quartics as Riemann surfaces and as function fields: `kkQuartic_hom`

One step towards `isCurve_bring_iff`; see `ProjectiveModels.lean`.

Archimedean step: T3 kkQuartic_hom
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
open Set Filter Topology RiemannRoch
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

namespace CompactSurface

variable {X : CompactRiemannSurface}

section quartic

open MvPolynomial KleinFourQuartic

theorem kkQuartic_hom (t : ℂ) : ∀ p ∈ ({kkQuartic t} : Set (MvPolynomial (Fin 3) ℂ)), ∃ d : ℕ,
    ∀ (c : ℂ) (v : Fin 3 → ℂ), eval (c • v) p = c ^ d * eval v p := by
  rintro p rfl
  refine ⟨4, fun c v => ?_⟩
  simp only [kkQuartic, map_add, map_mul, map_pow, eval_X, eval_C, Pi.smul_apply, smul_eq_mul]
  ring

end quartic

end CompactSurface
