/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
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

Archimedean step: T2 `ChamberIntegrals.exists_isTorusMap`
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

/-- The chambers are continuous. -/
theorem BringSetup.continuous_curvePoint (B : BringSetup X) (i : Fin 240) :
    Continuous fun t : Tri => B.S.curvePoint B.s i t := by
  refine ((B.model.continuous_symmetries B.S).1 (pm i)).comp ?_
  cases hi : sg i
  · simpa [hi] using B.cont
  · simpa [hi] using (B.model.continuous_symmetries B.S).2.comp B.cont

namespace ChamberIntegrals

variable (I : ChamberIntegrals B)

theorem exists_isTorusMap {a : Fin 5 → ℂ} {Λ : AddSubgroup ℂ}
    (hA : ∀ k : Fin 4, I.β * (a k.castSucc - a 4) ∈ Λ)
    (hB : ∀ k : Fin 4, I.α * (5 * a k.castSucc - ∑ c, a c) ∈ Λ) :
    ∃ u : X.X → ℂ, IsTorusMap Λ (form B.F B.r a) u := by
  -- the changes across the sides are exact modulo `Λ`
  have hs : ∀ (N : ℕ) (g : ℕ → ℂ), ∑ j ∈ range N, ((g j : ℂ) : ℂ ⧸ Λ) =
      ((∑ j ∈ range N, g j : ℂ) : ℂ ⧸ Λ) := fun N g => (map_sum (QuotientAddGroup.mk' Λ) g _).symm
  obtain ⟨k, hk⟩ := exists_potential_of_loops (fun i f => ((I.jmp a i f : ℂ) : ℂ ⧸ Λ))
    (fun i f => by dsimp only; rw [I.jmp_nb]; rfl)
    (fun i f e he => by dsimp only; rw [hs, I.jmp_orb a i f e he]; rfl)
    (fun t c => by
      dsimp only
      rw [hs, I.sum_jmp, QuotientAddGroup.eq_zero_iff, neg_mem_iff]
      cases t
      · exact hA c
      · simpa using hB c)
  choose m hm using fun i => QuotientAddGroup.mk_surjective (k i)
  have hm' : ∀ i f, I.jmp a i f - (m (nb f i) - m i) ∈ Λ := fun i f => by
    have h1 := hk i f
    rw [← hm, ← hm, ← QuotientAddGroup.mk_sub, eq_comm, QuotientAddGroup.eq, neg_add_eq_sub] at h1
    exact h1
  haveI : CompactSpace Tri := isCompact_iff_compactSpace.1 (isCompact_stdSimplex (Fin 3))
  obtain ⟨u, hu, -⟩ := exists_isTorusMap_of_pieces (Λ := Λ) (ω := form B.F B.r a)
    (exists_isPrim (B.hol a)) (q := fun (i : Fin 240) (t : Tri) => B.S.curvePoint B.s i t)
    B.continuous_curvePoint
    (fun x => by
      obtain ⟨i, t, ht, e⟩ := B.model.exists_curvePoint B.S B.tri x
      exact ⟨i, ⟨t, ht⟩, e⟩)
    (v := fun i t => I.val a i t + -m i) (fun i => (I.isPrimAlong_val a i).add_const _)
    fun i j z w h => by
      obtain ⟨h1, h2⟩ := (B.model.curvePoint_eq_iff B.S B.tri B.std z.2 w.2).1 h
      obtain rfl : z = w := Subtype.ext h1
      have h3 := eq_of_wt (fun i => ((I.val a i z + -m i : ℂ) : ℂ ⧸ Λ)) z.2 (fun e he i => by
        rw [QuotientAddGroup.eq, neg_add_eq_sub, I.val_nb a i he]
        have h4 : I.val a i z + -m i - (I.val a i z + I.jmp a i e + -m (nb e i)) =
            -(I.jmp a i e - (m (nb e i) - m i)) := by ring
        rw [h4]
        exact Λ.neg_mem (hm' i e)) h2
      rw [eq_comm, QuotientAddGroup.eq, neg_add_eq_sub] at h3
      exact h3
  exact ⟨u, hu⟩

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
  rw [I.sum_jmp, QuotientAddGroup.eq_zero_iff, neg_mem_iff] at h3
  cases t
  · exact h3
  · simpa using h3

end ChamberIntegrals

end RiemannSurfaceField
