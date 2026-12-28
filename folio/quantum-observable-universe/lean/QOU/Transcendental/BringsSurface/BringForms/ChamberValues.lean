/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.BringsSurface.BringForms.SideIntegrals

/-!
# Primitives of the holomorphic forms on the chambers of Bring's curve

`ChamberIntegrals B` has the primitives of the five coordinate forms along the fundamental triangle
and its mirror image, with the two numbers `α` and `β`. From these, `val a i` is a primitive of the
form with the coefficients `a` along the chamber `i`, and it changes across a side of the kind `e`
by the constant `jmp a i e`, a combination of `α` and `β`.

Archimedean step: T2 `ChamberIntegrals.isPrimAlong_val`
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
  if e = 0 then jump (fun j => I.α * (cA j / 3) + I.β * (cB j / 15)) a i else 0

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

theorem val_nb (a : Fin 5 → ℂ) (i : Fin 240) {e : Fin 3} {t : Tri} (ht : t.1 e = 0) :
    I.val a (nb e i) t = I.val a i t + I.jmp a i e := by
  fin_cases e
  · exact value_nb_zero (I.side0 t ht) a i
  · refine (value_nb (e := 1) (by decide) (I.side1 t ht) a i).trans ?_
    exact (add_zero _).symm
  · refine (value_nb (e := 2) (by decide) (I.side2 t ht) a i).trans ?_
    exact (add_zero _).symm

theorem jmp_nb (a : Fin 5 → ℂ) (i : Fin 240) (e : Fin 3) : I.jmp a (nb e i) e = -I.jmp a i e := by
  obtain ⟨k, hk⟩ : ∃ k : Fin 3, k ≠ e := (by decide : ∀ e : Fin 3, ∃ k, k ≠ e) e
  have h0 : (cor k).1 e = 0 := corner_ne hk.symm
  have h1 := I.val_nb a i h0
  have h2 := I.val_nb a (nb e i) h0
  rw [nb_nb] at h2
  linear_combination -h1 - h2

theorem jmp_orb (a : Fin 5 → ℂ) (i : Fin 240) (f e : Fin 3) (he : e ≠ f) :
    ∑ n ∈ Finset.range (nc e), I.jmp a (orb e i f n).1 (orb e i f n).2 = 0 :=
  orb_sum (T := fun i e => I.val a i (cor e))
    (fun i _ _ hf => I.val_nb a i (corner_ne hf)) i f e he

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

theorem BringSetup.nonempty_chamberIntegrals (B : BringSetup X) {Λ : AddSubgroup ℂ}
    (hΛ : IsDiscreteGroup Λ) {u : X.X → ℂ} (hu : IsTorusMap Λ (form B.F B.r coeffB) u) :
    Nonempty (ChamberIntegrals B) := by
  obtain ⟨P, Q, α, β, h1, h2, h0, h3, h4, h5⟩ := B.exists_side_integrals hΛ hu
  exact ⟨⟨P, Q, α, β, h1, h2, h0, h3, h4, h5⟩⟩

end RiemannSurfaceField
