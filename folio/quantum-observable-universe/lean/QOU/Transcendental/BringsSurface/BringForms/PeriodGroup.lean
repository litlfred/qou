/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.BringsSurface.BringForms.ExistsIsTorusMap
import QOU.Transcendental.BringsSurface.BringForms.ChamberValues
import QOU.Transcendental.BringsSurface.CurveTriangulation.ExistsCurvePoint
import QOU.Transcendental.MathlibExt.FormPrimitive.Glue

/-!
# The group of the periods of a form on Bring's curve

Let `Λ` be a group that contains the periods of a form over the eight curves. Then the form has a
primitive modulo `Λ` on the whole curve (`exists_isTorusMap`). Conversely, if a form has a primitive
modulo `Λ`, then `Λ` contains the eight periods (`period_mem`).

**Why.** The primitives along the chambers change by constants across the sides. If the sums of
these constants along the eight curves are in `Λ`, then the constants are the changes of a function
on the chambers modulo `Λ`, by `exists_potential_of_loops`. Subtract this function: then the
primitives agree modulo `Λ` at the common points of the chambers, and they glue.

Archimedean step: T2 `period_mem`
-/

set_option autoImplicit false

open Equiv Finset

open scoped Manifold

open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected
    CompactSurface

open QOU.Brings.CurveChambers QOU.Brings.ChamberTable MathlibExt.FormPrimitive
    QOU.Brings.TriangleSides

namespace RiemannSurfaceField

variable {X : CompactRiemannSurface} {B : BringSetup X}

namespace ChamberIntegrals

variable (I : ChamberIntegrals B)

theorem period_mem {a : Fin 5 → ℂ} {Λ : AddSubgroup ℂ} {u : X.X → ℂ}
    (hu : IsTorusMap Λ (form B.F B.r a) u) (t : Bool) (k : Fin 4) :
    (if t then I.α * (5 * a k.castSucc - ∑ c, a c) else I.β * (a k.castSucc - a 4)) ∈ Λ := by
  -- on each chamber the primitive differs from `u` by a constant modulo `Λ`
  haveI : PreconnectedSpace Tri :=
    isPreconnected_iff_preconnectedSpace.1 (convex_stdSimplex ℝ (Fin 3)).isPreconnected
  let κ : Fin 240 → Tri → ℂ ⧸ Λ := fun i t =>
      ((I.val a i t - u (B.S.curvePoint B.s i t) : ℂ) : ℂ ⧸ Λ)
  have h1 : ∀ i t t', κ i t = κ i t' := fun i => by
    have h2 : IsLocallyConstant (κ i) := (IsLocallyConstant.iff_eventually_eq _).2 fun z => by
      obtain ⟨W, hW, e⟩ := I.isPrimAlong_val a i z
      obtain ⟨W', hW', e'⟩ := hu (B.S.curvePoint B.s i z)
      have hc := (B.continuous_curvePoint i).continuousAt (x := z)
      filter_upwards [e, hc.eventually e', hc.eventually (hW.eventually_sub_eq hW')] with w h3 h4 h5
      rw [eq_comm, QuotientAddGroup.eq, neg_add_eq_sub]
      have h6 := Λ.sub_mem e'.self_of_nhds h4
      have h7 : I.val a i w - u (B.S.curvePoint B.s i w) -
          (I.val a i z - u (B.S.curvePoint B.s i z)) =
          u (B.S.curvePoint B.s i z) - W' (B.S.curvePoint B.s i z) -
            (u (B.S.curvePoint B.s i w) - W' (B.S.curvePoint B.s i w)) := by
        rw [h3, e.self_of_nhds]
        linear_combination h5
      rw [h7]
      exact h6
    exact h2.apply_eq_of_preconnectedSpace
  have h2 : ∀ i f, ((I.jmp a i f : ℂ) : ℂ ⧸ Λ) = κ (nb f i) (cor 0) - κ i (cor 0) := fun i f => by
    obtain ⟨e, he⟩ : ∃ e : Fin 3, f ≠ e := (by decide : ∀ f : Fin 3, ∃ e, f ≠ e) f
    have h0 : (cor e).1 f = 0 := corner_ne he
    rw [h1 _ (cor 0) (cor e), h1 i (cor 0) (cor e), ← QuotientAddGroup.mk_sub]
    have h7 : B.S.curvePoint B.s (nb f i) (cor e) = B.S.curvePoint B.s i (cor e) :=
      B.model.curvePoint_nb B.S B.std (cor e).2 h0 i
    rw [I.val_nb a i h0, h7]
    congr 1
    ring
  have h3 : ((∑ j ∈ range (len t), I.jmp a (leave false t k j).1 (leave false t k j).2 : ℂ) :
      ℂ ⧸ Λ) =
      0 := by
    refine (map_sum (QuotientAddGroup.mk' Λ) _ _).trans ?_
    have h4 : ∀ j ∈ range (len t), (QuotientAddGroup.mk' Λ)
        (I.jmp a (leave false t k j).1 (leave false t k j).2) =
          κ (enter false t k (j + 1)).1 (cor 0) - κ (enter false t k j).1 (cor 0) := fun j hj => by
      have h5 := leave_enter false t k (mem_range.1 hj)
      rw [← h5.1, ← h5.2]
      exact h2 _ _
    rw [sum_congr rfl h4, sum_range_sub fun j => κ (enter false t k j).1 (cor 0), enter_len,
        sub_self]
  have h4 : ∑ j ∈ range (len t), I.jmp a (leave false t k j).1 (leave false t k j).2 = _ :=
    sum_across (mul_div_cancel₀ I.α three_ne_zero) (mul_div_cancel₀ I.β (by norm_num)) a false t k
  rw [h4, QuotientAddGroup.eq_zero_iff, neg_mem_iff] at h3
  cases t
  · exact h3
  · simpa using h3

end ChamberIntegrals

end RiemannSurfaceField
