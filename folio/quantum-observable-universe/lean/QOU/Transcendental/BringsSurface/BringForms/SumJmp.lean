/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.BringsSurface.BringForms.JmpOrb

/-!
# The sums of the changes along the closed curves

Archimedean step: T2 `sum_jmp`
-/

set_option autoImplicit false

open Equiv

open scoped Manifold

open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected
    CompactSurface

open QOU.Brings.CurveChambers QOU.Brings.ChamberTable MathlibExt.FormPrimitive
    QOU.Brings.TriangleSides

namespace RiemannSurfaceField

variable {X : CompactRiemannSurface}

namespace ChamberIntegrals

variable {B : BringSetup X} (I : ChamberIntegrals B)

theorem sum_jmp (a : Fin 5 → ℂ) (o t : Bool) (k : Fin 4) :
    ∑ j ∈ Finset.range (len t), I.jmp a (leave o t k j).1 (leave o t k j).2 =
      -if t then (if o then -1 else 1) * I.α * (5 * a k.castSucc - ∑ c, a c)
        else I.β * (a k.castSucc - a 4) := by
  have h := sum_jump (I.α / 3) (I.β / 15) a o t k
  have h1 : (fun j => I.α / 3 * (cA j : ℂ) + I.β / 15 * cB j) =
      fun j => I.α * (cA j / 3) + I.β * (cB j / 15) := funext fun j => by ring
  rw [h1, mul_div_cancel₀ _ (by norm_num), mul_div_cancel₀ _ (by norm_num)] at h
  exact h

end ChamberIntegrals

end RiemannSurfaceField
