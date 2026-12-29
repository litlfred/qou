/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.LinkDiagram.Colouring

set_option autoImplicit false

/-!
# The colouring equations of a diagram in two parts

* `Shadow.colourDet_eq_zero_of_split` : let a set `S` of edges be closed under the walk along the link, and let no crossing join an edge of `S`
  and an edge outside `S`. If `S` is not empty and does not contain `v₀`, then the determinant of the colouring equations is `0`: the colouring
  that is `1` on `S` and `0` elsewhere satisfies all equations.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL.Shadow

variable {R : Type*} [CommRing R] {q qi : R} {V X : Type*} [Fintype V] [DecidableEq V] [Fintype X] [DecidableEq X] {D : Shadow V X}

/-- **The determinant of the colouring equations of a diagram in two parts is zero.** -/
theorem colourDet_eq_zero_of_split (S : V → Prop) [DecidablePred S] (hσ : ∀ v, S (D.σ v) ↔ S v) (hx : ∀ x, S (D.a x) ↔ S (D.c x)) {v₀ w : V}
    (h₀ : ¬ S v₀) (hw : S w) (A : Finset X) (ε : X → Bool) : D.colourDet q qi v₀ A ε = 0 := by
  let l : (V → R) →ₗ[R] R := ∑ v, if S v then LinearMap.proj v else 0
  have le : ∀ v, l (ed R v) = if S v then 1 else 0 := fun v => by
    simp only [l, LinearMap.sum_apply]
    rw [Finset.sum_eq_single v]
    · split_ifs
      · exact Pi.single_eq_same (M := fun _ : V => R) v 1
      · rfl
    · intro u _ hu
      split_ifs
      · exact Pi.single_eq_of_ne (M := fun _ : V => R) hu 1
      · rfl
    · exact fun h => (h (Finset.mem_univ v)).elim
  have lx : ∀ x, l (ed R (D.c x)) = l (ed R (D.a x)) := fun x => by simp only [le, hx x]
  have lo : ∀ v, l (D.out q qi A ε v) = l (ed R v) := fun v => by
    unfold out
    rw [map_add, map_sum, Finset.sum_eq_zero, add_zero]
    intro x _
    rw [map_add, map_smul, map_smul, map_sub, map_sub, lx, sub_self, smul_zero, smul_zero, add_zero]
  have lr : ∀ u, l (D.row q qi v₀ A ε u) = 0 := fun u => by
    unfold row
    split_ifs
    · rw [le, if_neg h₀]
    · rw [map_sub, lo, le, le, sub_eq_zero]
      have := hσ (D.σ.symm u)
      rw [Equiv.apply_symm_apply] at this
      simp only [this]
  -- the projection along the edge `w`
  let π : (V → R) →ₗ[R] (V → R) := LinearMap.id - l.smulRight (ed R w)
  have h1 : (π ∘ D.row q qi v₀ A ε) = D.row q qi v₀ A ε := by
    funext u
    change D.row q qi v₀ A ε u - l (D.row q qi v₀ A ε u) • ed R w = _
    rw [lr, zero_smul, sub_zero]
  have h2 : LinearMap.det π = 0 := by
    rw [← mul_one (LinearMap.det π), ← (Pi.basisFun R V).det_self, ← (Pi.basisFun R V).det_comp]
    refine AlternatingMap.map_coord_zero _ w ?_
    change π (Pi.basisFun R V w) = 0
    rw [Pi.basisFun_apply]
    change ed R w - l (ed R w) • ed R w = 0
    rw [le, if_pos hw, one_smul, sub_self]
  unfold colourDet
  rw [← h1, (Pi.basisFun R V).det_comp, h2, zero_mul]

end QOU.MathlibExt.PL.Shadow
