/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.BringRealSide
import QOU.BringsSurface.CurveTriangulation.TriangleSides
import QOU.Transcendental.BringsSurface.BringForms.BringSetup

/-!
# On a side the complex conjugation permutes the coordinates

Archimedean step: T3 `BringSetup.exists_conj`
-/

set_option autoImplicit false

open Equiv ComplexConjugate

open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected
    CompactSurface

open QOU.Brings.CurveChambers QOU.Brings.ChamberTable QOU.Brings.QuinticRoots
    QOU.Brings.TriangleSides

open BringRealSide

namespace RiemannSurfaceField

variable {X : CompactRiemannSurface} (B : BringSetup X)

/-- On a side the complex conjugation permutes the coordinates. -/
theorem BringSetup.exists_conj {t : Fin 3 → ℝ} (ht : t ∈ Tri) {e : Fin 3} (he : t e = 0) :
    ∃ c : ℂ, c ≠ 0 ∧ ∀ i, conj (B.F (B.s t) (B.s t) i) =
      c * B.F (B.s t) (B.s t) (QOU.Brings.ChamberTable.std e i) := by
  obtain ⟨c, hc, h1⟩ := B.S.kappa_spec (B.s t)
  obtain ⟨d, -, h2⟩ := B.S.act_spec (QOU.Brings.ChamberTable.std e) (B.s t)
  rw [← B.std e t ht he, h1] at h2
  have h0 : ∀ i, conj (B.F (B.s t) (B.s t) i) =
      c⁻¹ * d * B.F (B.s t) (B.s t) (QOU.Brings.ChamberTable.std e i) := fun i => by
    have h3 : c * conj (B.F (B.s t) (B.s t) i) =
        d * B.F (B.s t) (B.s t) ((QOU.Brings.ChamberTable.std e)⁻¹ i) := congrFun h2 i
    rw [inv_eq_of_mul_eq_one_left (std_sq e)] at h3
    rw [mul_assoc, ← h3, inv_mul_cancel_left₀ hc]
  refine ⟨c⁻¹ * d, fun h => B.model.ne (B.s t) (funext fun i => ?_), h0⟩
  have h3 := h0 i
  rw [h, zero_mul] at h3
  exact (map_eq_zero _).1 h3

end RiemannSurfaceField
