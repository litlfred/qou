/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.BringsSurface.CurveTriangulation.ChamberAcross
import QOU.Transcendental.BringsSurface.BringForms.SideIntegrals

/-!
# The chosen function on a triangle is a primitive along the triangle

Archimedean step: T2 `isPrimAlong_val`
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

/-- The primitives of the coordinate forms along the fundamental triangle and its mirror image. -/
structure ChamberIntegrals (B : BringSetup X) where
  /-- Along the fundamental triangle. -/
  P : Fin 5 → Tri → ℂ
  /-- Along the mirror image. -/
  Q : Fin 5 → Tri → ℂ
  /-- The first number. -/
  α : ℂ
  /-- The second number. -/
  β : ℂ
  hP : ∀ j, IsPrimAlong (form B.F B.r (Pi.single j 1)) (fun t : Tri => B.s t) (P j)
  hQ : ∀ j, IsPrimAlong (form B.F B.r (Pi.single j 1)) (fun t : Tri => B.S.kappa (B.s t)) (Q j)
  zero : ∀ j, P j (cor 0) = 0 ∧ Q j (cor 0) = 0
  side1 : ∀ t : Tri, t.1 1 = 0 → ∀ j, Q j t = P (s4 j) t
  side2 : ∀ t : Tri, t.1 2 = 0 → ∀ j, Q j t = P (s2 j) t
  side0 : ∀ t : Tri, t.1 0 = 0 → ∀ j, Q j t + P (s5 j) t = α * (cA j / 3) + β * (cB j / 15)

namespace ChamberIntegrals

variable {B : BringSetup X} (I : ChamberIntegrals B)

/-- The primitive along the chamber `i`. -/
noncomputable def val (a : Fin 5 → ℂ) (i : Fin 240) (t : Tri) : ℂ :=
  value (fun j => I.P j t) (fun j => I.Q j t) a i

/-- The change across the side `e`. -/
noncomputable def jmp (a : Fin 5 → ℂ) (i : Fin 240) (e : Fin 3) : ℂ :=
  across (fun j => I.α / 3 * cA j + I.β / 15 * cB j) a i e

theorem isPrimAlong_val (a : Fin 5 → ℂ) (i : Fin 240) :
    IsPrimAlong (form B.F B.r a) (fun t : Tri => B.S.curvePoint B.s i t) (I.val a i) := by
  have h1 := B.isPrimAlong_act I.hP (pm i) a
  have h2 := B.isPrimAlong_act I.hQ (pm i) a
  cases h : sg i
  · have e1 : (fun t : Tri => B.S.curvePoint B.s i t) = fun t : Tri => B.S.act (pm i) (B.s t) :=
      funext fun t => by rw [Symmetries.curvePoint, h]; rfl
    have e2 : I.val a i = fun t => ((Perm.sign (pm i) : ℤ) : ℂ) * ∑ j, a (pm i j) * I.P j t :=
      funext fun t => by rw [val, value, h, sn]; rfl
    rw [e1, e2]
    exact h1
  · have e1 : (fun t : Tri => B.S.curvePoint B.s i t) =
        fun t : Tri => B.S.act (pm i) (B.S.kappa (B.s t)) :=
      funext fun t => by rw [Symmetries.curvePoint, h]; rfl
    have e2 : I.val a i = fun t => ((Perm.sign (pm i) : ℤ) : ℂ) * ∑ j, a (pm i j) * I.Q j t :=
      funext fun t => by rw [val, value, h, sn]; rfl
    rw [e1, e2]
    exact h2

end ChamberIntegrals

end RiemannSurfaceField
