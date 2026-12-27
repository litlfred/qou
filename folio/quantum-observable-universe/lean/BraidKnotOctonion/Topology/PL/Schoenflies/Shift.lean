/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.PLMaps
import Mathlib.Analysis.Convex.Hull
import Mathlib.Tactic.FieldSimp

set_option autoImplicit false

/-!
# Compactly supported PL homeomorphisms and the shift along a vector

Over any strict ordered field `𝕜`:

* `IsCompactPL 𝕜 h` — the bijection `h : E ≃ E` is piecewise linear in both directions, equal to the
  identity outside the convex hull of a finite set. Such maps are closed under identity, inverse and
  composition.
* `AmbientPL 𝕜 A B` — some such `h` carries `A` onto `B`; an equivalence relation.
* `shiftEquiv` — for finitely many affine functions `b i` with `-1 < (b i).linear w`, the map
  `x ↦ x + max 0 (minᵢ b i x) • w`. Its inverse is
  `y ↦ y - max 0 (minᵢ b i y / (1 + (b i).linear w)) • w`, so both directions are piecewise linear
  by inspection and no continuity argument is needed.
-/

namespace QOU.MathlibExt.PL

open Set

variable {𝕜 : Type*} [Field 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]
variable {E : Type*} [AddCommGroup E] [Module 𝕜 E]

/-- `h` is a **compactly supported PL homeomorphism**: piecewise linear both ways and the identity
outside a polytope. -/
structure IsCompactPL (𝕜 : Type*) [Field 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]
    {E : Type*} [AddCommGroup E] [Module 𝕜 E] (h : E ≃ E) : Prop where
  isPL : IsPL 𝕜 h
  isPL_symm : IsPL 𝕜 h.symm
  support : ∃ V : Finset E, ∀ x, x ∉ convexHull 𝕜 (V : Set E) → h x = x

namespace IsCompactPL

lemma refl : IsCompactPL 𝕜 (Equiv.refl E) :=
  ⟨IsPL.id 𝕜, IsPL.id 𝕜, ∅, fun _ _ => rfl⟩

lemma symm {h : E ≃ E} (hh : IsCompactPL 𝕜 h) : IsCompactPL 𝕜 h.symm := by
  obtain ⟨V, hV⟩ := hh.support
  exact ⟨hh.isPL_symm, hh.isPL, V, fun x hx => by rw [Equiv.symm_apply_eq, hV x hx]⟩

lemma trans {h k : E ≃ E} (hh : IsCompactPL 𝕜 h) (hk : IsCompactPL 𝕜 k) :
    IsCompactPL 𝕜 (h.trans k) := by
  classical
  obtain ⟨V, hV⟩ := hh.support
  obtain ⟨W, hW⟩ := hk.support
  refine ⟨hk.isPL.comp hh.isPL, hh.isPL_symm.comp hk.isPL_symm, V ∪ W, fun x hx => ?_⟩
  have h1 : x ∉ convexHull 𝕜 (V : Set E) := fun h => hx (convexHull_mono (by simp) h)
  have h2 : x ∉ convexHull 𝕜 (W : Set E) := fun h => hx (convexHull_mono (by simp) h)
  rw [Equiv.trans_apply, hV x h1, hW x h2]

end IsCompactPL

/-- `A` and `B` are **ambient PL equivalent**: a compactly supported PL homeomorphism of the whole
space carries `A` onto `B`. -/
def AmbientPL (𝕜 : Type*) [Field 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]
    {E : Type*} [AddCommGroup E] [Module 𝕜 E] (A B : Set E) : Prop :=
  ∃ h : E ≃ E, IsCompactPL 𝕜 h ∧ h '' A = B

namespace AmbientPL

@[refl] lemma refl (A : Set E) : AmbientPL 𝕜 A A := ⟨_, IsCompactPL.refl, by simp⟩

@[symm] lemma symm {A B : Set E} (h : AmbientPL 𝕜 A B) : AmbientPL 𝕜 B A := by
  obtain ⟨h, hh, rfl⟩ := h
  exact ⟨h.symm, hh.symm, by simp⟩

@[trans] lemma trans {A B C : Set E} (h₁ : AmbientPL 𝕜 A B) (h₂ : AmbientPL 𝕜 B C) :
    AmbientPL 𝕜 A C := by
  obtain ⟨h, hh, rfl⟩ := h₁
  obtain ⟨k, hk, rfl⟩ := h₂
  exact ⟨_, hh.trans hk, by rw [Equiv.coe_trans, image_comp]⟩

lemma equivalence : Equivalence (AmbientPL 𝕜 (E := E)) := ⟨refl, symm, trans⟩

end AmbientPL

section Shift

variable {ι : Type*} [Fintype ι] [Nonempty ι]

/-- `max 0 (minᵢ b i x)`. -/
def shiftAmount (b : ι → E →ᵃ[𝕜] 𝕜) (x : E) : 𝕜 :=
  max 0 (Finset.univ.inf' Finset.univ_nonempty fun i => b i x)

omit [IsStrictOrderedRing 𝕜] in
lemma shiftAmount_nonneg (b : ι → E →ᵃ[𝕜] 𝕜) (x : E) : 0 ≤ shiftAmount b x := le_max_left _ _

omit [IsStrictOrderedRing 𝕜] in
/-- `shiftAmount b x` is the number `t ≥ 0` below every `b i x` when positive, and attained (or
undercut) by some `b i x`. -/
lemma shiftAmount_eq_iff (b : ι → E →ᵃ[𝕜] 𝕜) (x : E) (t : 𝕜) :
    shiftAmount b x = t ↔ 0 ≤ t ∧ (0 < t → ∀ i, t ≤ b i x) ∧ ∃ i, b i x ≤ t := by
  set m := Finset.univ.inf' Finset.univ_nonempty fun i => b i x with hm
  have hmle : ∀ i, m ≤ b i x := fun i => Finset.inf'_le _ (Finset.mem_univ i)
  obtain ⟨j, -, hj⟩ := Finset.exists_mem_eq_inf' Finset.univ_nonempty fun i => b i x
  rw [← hm] at hj
  constructor
  · rintro rfl
    refine ⟨le_max_left _ _, fun h i => ?_, j, by rw [← hj]; exact le_max_right _ _⟩
    have : (0 : 𝕜) < m := (lt_max_iff.mp h).resolve_left (lt_irrefl _)
    exact (max_eq_right this.le).le.trans (hmle i)
  · rintro ⟨h0, h1, i, hi⟩
    apply le_antisymm
    · exact max_le h0 ((hmle i).trans hi)
    · rcases h0.eq_or_lt with h | h
      · rw [← h]; exact le_max_left _ _
      · exact (Finset.le_inf' _ _ fun i _ => h1 h i).trans (le_max_right _ _)

omit [IsStrictOrderedRing 𝕜] in
lemma shiftAmount_pos_iff (b : ι → E →ᵃ[𝕜] 𝕜) (x : E) :
    0 < shiftAmount b x ↔ ∀ i, 0 < b i x := by
  rw [shiftAmount, lt_max_iff, Finset.lt_inf'_iff]
  simp

lemma isPL_shiftAmount (b : ι → E →ᵃ[𝕜] 𝕜) : IsPL 𝕜 (shiftAmount b) := by
  classical
  refine (IsPL.const 𝕜 0).max ?_
  suffices h : ∀ (s : Finset ι) (hs : s.Nonempty), IsPL 𝕜 fun x => s.inf' hs fun i => b i x from
    h _ _
  intro s hs
  induction hs using Finset.Nonempty.cons_induction with
  | singleton a => simpa using IsPL.affine 𝕜 (b a)
  | cons a s ha hs ih =>
    simp only [Finset.inf'_cons hs]
    exact (IsPL.affine 𝕜 (b a)).min ih

variable (b : ι → E →ᵃ[𝕜] 𝕜) (w : E)

/-- `x ↦ x + max 0 (minᵢ b i x) • w`. -/
def shift (x : E) : E := x + shiftAmount b x • w

/-- The affine functions whose shift amount undoes `shift b w`. -/
def unshiftFun (i : ι) : E →ᵃ[𝕜] 𝕜 := (1 + (b i).linear w)⁻¹ • b i

omit [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜] [Fintype ι] [Nonempty ι] in
lemma apply_add_smul (i : ι) (x : E) (t : 𝕜) :
    b i (x + t • w) = b i x + t * (b i).linear w := by
  have := (b i).map_vadd x (t • w)
  simp only [vadd_eq_add, map_smul, smul_eq_mul] at this
  rw [add_comm x, this, add_comm]

variable {b w} (hw : ∀ i, -1 < (b i).linear w)
include hw

lemma shiftAmount_unshiftFun_shift (x : E) :
    shiftAmount (unshiftFun b w) (shift b w x) = shiftAmount b x := by
  obtain ⟨h0, h1, i, hi⟩ := (shiftAmount_eq_iff b x _).mp rfl
  set t := shiftAmount b x with ht
  have hp : ∀ i, 0 < 1 + (b i).linear w := fun i => by linarith [hw i]
  have e : ∀ i, unshiftFun b w i (shift b w x) =
      (b i x + t * (b i).linear w) / (1 + (b i).linear w) := fun i => by
    change (1 + (b i).linear w)⁻¹ * b i (x + t • w) = _
    rw [apply_add_smul, div_eq_inv_mul]
  rw [shiftAmount_eq_iff]
  refine ⟨h0, fun h j => ?_, i, ?_⟩
  · rw [e, le_div_iff₀ (hp j)]
    linarith [h1 h j]
  · rw [e, div_le_iff₀ (hp i)]
    linarith

lemma shiftAmount_sub (y : E) :
    shiftAmount b (y - shiftAmount (unshiftFun b w) y • w) = shiftAmount (unshiftFun b w) y := by
  obtain ⟨h0, h1, i, hi⟩ := (shiftAmount_eq_iff (unshiftFun b w) y _).mp rfl
  set t := shiftAmount (unshiftFun b w) y with ht
  have hp : ∀ i, 0 < 1 + (b i).linear w := fun i => by linarith [hw i]
  have e : ∀ i, unshiftFun b w i y = b i y / (1 + (b i).linear w) := fun i => by
    simp only [unshiftFun, AffineMap.coe_smul, Pi.smul_apply, smul_eq_mul, div_eq_inv_mul]
  have e' : ∀ i, b i (y - t • w) = b i y - t * (b i).linear w := fun i => by
    rw [sub_eq_add_neg, ← neg_smul, apply_add_smul]; ring
  rw [shiftAmount_eq_iff]
  refine ⟨h0, fun h j => ?_, i, ?_⟩
  · have := h1 h j
    rw [e, le_div_iff₀ (hp j)] at this
    rw [e']; linarith
  · rw [e, div_le_iff₀ (hp i)] at hi
    rw [e']; linarith

/-- **The shift is a bijection**, with an explicit piecewise-linear inverse. -/
def shiftEquiv : E ≃ E where
  toFun := shift b w
  invFun y := y - shiftAmount (unshiftFun b w) y • w
  left_inv x := by
    simp only [shiftAmount_unshiftFun_shift hw]
    simp [shift]
  right_inv y := by
    simp only [shift, shiftAmount_sub hw, sub_add_cancel]

lemma shiftEquiv_apply (x : E) : shiftEquiv hw x = x + shiftAmount b x • w := rfl

lemma isPL_shiftEquiv : IsPL 𝕜 (shiftEquiv hw) :=
  (IsPL.id 𝕜).add ((isPL_shiftAmount b).smul_const w)

lemma isPL_shiftEquiv_symm : IsPL 𝕜 (shiftEquiv hw).symm :=
  (IsPL.id 𝕜).sub ((isPL_shiftAmount (unshiftFun b w)).smul_const w)

/-- The shift fixes each point at which some `b i` is not positive. -/
lemma shiftEquiv_eq_self {x : E} (hx : ∃ i, b i x ≤ 0) : shiftEquiv hw x = x := by
  have : shiftAmount b x = 0 := (shiftAmount_eq_iff b x 0).mpr
    ⟨le_rfl, fun h => absurd h (lt_irrefl _), hx⟩
  rw [shiftEquiv_apply, this, zero_smul, add_zero]

end Shift

end QOU.MathlibExt.PL
