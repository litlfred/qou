/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.BringsSurface.BringForms.ValNb

/-!
# The changes across a side in the two directions are opposite

Archimedean step: T2 `jmp_nb`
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

theorem jmp_nb (a : Fin 5 → ℂ) (i : Fin 240) (e : Fin 3) : I.jmp a (nb e i) e = -I.jmp a i e := by
  obtain ⟨k, hk⟩ : ∃ k : Fin 3, k ≠ e := (by decide : ∀ e : Fin 3, ∃ k, k ≠ e) e
  have h0 : (cor k).1 e = 0 := corner_ne hk.symm
  have h1 := I.val_nb a i h0
  have h2 := I.val_nb a (nb e i) h0
  rw [nb_nb] at h2
  linear_combination -h1 - h2

end ChamberIntegrals

end RiemannSurfaceField
