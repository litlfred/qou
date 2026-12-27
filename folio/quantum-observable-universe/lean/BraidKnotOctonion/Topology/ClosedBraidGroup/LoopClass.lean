/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import MathlibExt.SeifertVanKampen

set_option autoImplicit false

/-!
# Classes of loops in the order of travel

`loopCls p` is the class of the loop `p` in the fundamental group, with `loopCls (p.trans q) = loopCls p * loopCls q`.
For two paths `a`, `b` with the same ends, `diffCls a b` is the class of the loop that runs along `a` and back along `b`.
The rules `diffCls a b * diffCls b c = diffCls a c` and `diffCls (a.trans c) (b.trans c) = diffCls a b` are the cocycle
identities of the universal colouring in `VerticalCover`.
-/

namespace MathlibExt

open Topology Set unitInterval

/-- The class of a loop, with the product of `π₁` in the order of travel. -/
noncomputable def loopCls {X : Type} [TopologicalSpace X] {x : X} (p : Path x x) : FundamentalGroup X x :=
  (VanKampen.ofLoop p)⁻¹

section loopCls

variable {X : Type} [TopologicalSpace X] {x y : X}

/-- The class of a composition is the product, in the order of travel. -/
theorem loopCls_trans (p q : Path x x) : loopCls (p.trans q) = loopCls p * loopCls q := by
  simp only [loopCls, VanKampen.ofLoop_trans, mul_inv_rev]

/-- Homotopic loops have the same class. -/
theorem loopCls_eq {p q : Path x x} (h : p.Homotopic q) : loopCls p = loopCls q := by
  simp only [loopCls, VanKampen.ofLoop_eq h]

/-- Two loops have the same class if and only if they are homotopic. -/
theorem loopCls_eq_iff {p q : Path x x} : loopCls p = loopCls q ↔ p.Homotopic q := by
  refine ⟨fun h => ?_, loopCls_eq⟩
  have h := inv_injective h
  simp only [VanKampen.ofLoop] at h
  exact Quotient.exact ((CategoryTheory.Groupoid.isoEquivHom _ _).symm.injective h)

/-- Every element of the fundamental group is the class of a loop. -/
theorem loopCls_surjective (g : FundamentalGroup X x) : ∃ p : Path x x, loopCls p = g := by
  obtain ⟨p, hp⟩ := VanKampen.ofLoop_surjective g⁻¹
  exact ⟨p, by rw [loopCls, hp, inv_inv]⟩

/-- The class of the constant loop. -/
theorem loopCls_refl : loopCls (Path.refl x) = 1 := by
  have h := loopCls_trans (Path.refl x) (Path.refl x)
  rw [loopCls_eq ⟨Path.Homotopy.reflTrans _⟩] at h
  exact mul_eq_left.mp h.symm

open CategoryTheory in
/-- The arrow of a path in the fundamental groupoid. -/
def arr (a : Path x y) : FundamentalGroupoid.mk x ⟶ FundamentalGroupoid.mk y := ⟦a⟧

/-- Two paths give the same morphism if and only if they are homotopic. -/
theorem arr_eq_iff {a b : Path x y} : arr a = arr b ↔ a.Homotopic b := Quotient.eq (r := Path.Homotopic.setoid x y)

open CategoryTheory in
/-- Composition of paths is composition of morphisms. -/
theorem arr_trans {z : X} (a : Path x y) (b : Path y z) : arr (a.trans b) = arr a ≫ arr b := rfl

open CategoryTheory in
/-- The reversed path is the inverse morphism. -/
theorem arr_symm (a : Path x y) : arr a.symm = Groupoid.inv (arr a) := rfl

/-- The class of the loop `a b⁻¹`. -/
noncomputable def diffCls (a b : Path x y) : FundamentalGroup X x := loopCls (a.trans b.symm)

/-- `a b⁻¹ · b c⁻¹ = a c⁻¹`. -/
theorem diffCls_mul (a b c : Path x y) : diffCls a b * diffCls b c = diffCls a c := by
  unfold diffCls
  rw [← loopCls_trans]
  refine loopCls_eq (arr_eq_iff.1 ?_)
  simp only [arr_trans, arr_symm, CategoryTheory.Category.assoc]
  congr 1
  rw [← CategoryTheory.Category.assoc, CategoryTheory.Groupoid.inv_comp, CategoryTheory.Category.id_comp]

/-- A path followed by its reverse is trivial. -/
theorem diffCls_self (a : Path x y) : diffCls a a = 1 := mul_eq_left.mp (diffCls_mul a a a)

/-- `diffCls` depends only on the homotopy classes of the paths. -/
theorem diffCls_congr {a b a' b' : Path x y} (h : a.Homotopic a') (h' : b.Homotopic b') :
    diffCls a b = diffCls a' b' := by
  refine loopCls_eq (arr_eq_iff.1 ?_)
  simp only [arr_trans, arr_symm, arr_eq_iff.2 h, arr_eq_iff.2 h']

/-- A common last part of the two paths cancels. -/
theorem diffCls_trans_right {z : X} (a b : Path x y) (c : Path y z) :
    diffCls (a.trans c) (b.trans c) = diffCls a b := by
  refine loopCls_eq (arr_eq_iff.1 ?_)
  simp only [arr_trans, arr_symm, CategoryTheory.Category.assoc]
  congr 1
  rw [CategoryTheory.Groupoid.inv_eq_inv, CategoryTheory.IsIso.inv_comp, CategoryTheory.IsIso.hom_inv_id_assoc,
    CategoryTheory.Groupoid.inv_eq_inv]

end loopCls
end MathlibExt
