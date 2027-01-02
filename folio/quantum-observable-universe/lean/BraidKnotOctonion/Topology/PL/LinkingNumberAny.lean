/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.InfinitesimalOrder
import BraidKnotOctonion.Topology.PL.LinkingWellDefined
import BraidKnotOctonion.Topology.PL.VertexMove
import BraidKnotOctonion.Topology.PL.HopfLink

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false

/-!
# The linking number of any two polygons, over an ordered commutative ring

`lkCone o P Q` counts the crossings of `Q` with the cone over `P` from `o`, and it is an invariant
only for points in general position. This file removes that hypothesis, over any linearly ordered
commutative ring `𝕜`. Move every vertex, and the cone point, by an infinitesimal: replace `x` by
`near x t = x + X (t, t², t³)` over the ordered ring `𝕜[X]`, with a different tag `t` for each
point. The moved points are always in general position, and the cone count of the moved polygons is
the linking number `linkNum P Q`.

The proof changes the tags one at a time. Such a change crosses only a triangle whose constant terms
lie on one edge of `P` or of `Q`, and a crossing over `𝕜[X]` gives one of the constant terms
(`Crosses.of_near`). So all that is needed is `Apart P Q`: no edge of `Q` crosses an edge of `P`.

## What is a THEOREM here

* `coneCount_eq_linkNum` : the count does not depend on the tags or on the cone point.
* `linkNum_eq_lkCone` : it is `lkCone o P Q` when `o` is generic for `P` and `Q`.
* `linkNum_symm`, `linkNum_rotateBy_left`, `linkNum_rotateBy_right`.
* `linkNum_subdivideLast` : a Δ-move of `P` whose triangle `Q` does not cross keeps it.
* `linkNum_eq_zero` : it is `0` for polygons on the two sides of a horizontal plane.
* `linkNumL_deltaEquiv` : when positive scalars are invertible, as in an ordered field, the linking
  number of the two components is an invariant of Δ-equivalence.
* `linkNum_hopf` : the two components of the Hopf link have linking number `1`, over every `𝕜`.
* `hopfLink_not_deltaEquiv` : over such a `𝕜` the Hopf link is not Δ-equivalent to a link whose two
  components lie on the two sides of a horizontal plane.

Over the reals this gives the linking number without compactness, density of general position, or
any other limit argument. No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Polygon Polynomial Infinitesimal
open scoped Infinitesimal

variable {𝕜 : Type*} [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]

/-! ## Crossings of segments -/

/-- The common point of a segment and a segment can be read from either side. -/
lemma Crosses.flip {p q a b : Fin 3 → 𝕜} (h : Crosses p q a a b) : Crosses a b p p q := by
  obtain ⟨s, t, u, v, w, hs, ht, hu, hv, hw, h0, h1, e⟩ := h
  refine ⟨u + v, w, s, 0, t, add_nonneg hu hv, hw, hs, le_rfl, ht, h1 ▸ h0, by rw [h1, add_zero],
    ?_⟩
  rw [zero_smul, add_zero, e, add_smul]

/-- The degenerate triangle `a, b, b` is the segment `ab`. -/
lemma Crosses.of_right {p q a b : Fin 3 → 𝕜} (h : Crosses p q a b b) : Crosses p q a a b := by
  obtain ⟨s, t, u, v, w, hs, ht, hu, hv, hw, h0, h1, e⟩ := h
  refine ⟨s, t, u, 0, v + w, hs, ht, hu, le_rfl, add_nonneg hv hw, h0, by rw [← h1]; ring, ?_⟩
  rw [e, zero_smul, add_smul]; abel

/-- **No edge of `Q` crosses an edge of `P`.** -/
def Apart (P Q : Polygon 𝕜 (Fin 3 → 𝕜)) : Prop :=
  ∀ i j, ¬ Crosses (Q.v j) (Q.v (Q.next j)) (P.v i) (P.v i) (P.v (P.next i))

lemma Apart.symm {P Q : Polygon 𝕜 (Fin 3 → 𝕜)} (h : Apart P Q) : Apart Q P :=
  fun j i hc => h i j hc.flip

/-- When positive scalars are invertible, disjoint polygons are apart. -/
lemma apart_of_disjoint (hu : ∀ x : 𝕜, 0 < x → IsUnit x) {P Q : Polygon 𝕜 (Fin 3 → 𝕜)}
    (h : Disjoint P.carrier Q.carrier) : Apart P Q := fun i j => by
  refine not_crosses_of_disjoint hu ?_
  rw [Set.insert_eq_of_mem (Set.mem_insert _ _), convexHull_pair]
  exact (h.mono (P.edge_subset_carrier i) (Q.edge_subset_carrier j)).symm

/-! ## The count of the moved polygons -/

/-- The polygon with its vertices moved by the infinitesimals of the tags `t`. -/
noncomputable def Polygon.nearby (P : Polygon 𝕜 (Fin 3 → 𝕜)) (t : Fin (P.n + 1) → ℕ) :
    Polygon 𝕜[X] (Fin 3 → 𝕜[X]) := ⟨P.n, P.two_le, fun i => near (P.v i) (t i)⟩

variable (P Q : Polygon 𝕜 (Fin 3 → 𝕜))

/-- The cone count of the moved polygons and the moved cone point. -/
noncomputable def coneCount (o : Fin 3 → 𝕜) (t : Idx P.n Q.n → ℕ) : ℤ :=
  lkCone (near o (t none)) (P.nearby fun i => t (some (.inl i)))
    (Q.nearby fun j => t (some (.inr j)))

/-- The points of a configuration: the cone point and the vertices. -/
def linkConf (o : Fin 3 → 𝕜) : Idx P.n Q.n → Fin 3 → 𝕜
  | none => o
  | some (.inl i) => P.v i
  | some (.inr j) => Q.v j

/-- The points of a configuration and one more point `z` are in general position after the move. -/
lemma generalPosition_linkConf (o z : Fin 3 → 𝕜) {t : Idx P.n Q.n → ℕ}
    (ht : Function.Injective t) {m : ℕ} (hm : ∀ a, t a ≠ m) :
    GeneralPosition fun a : Option (Idx P.n Q.n) =>
      near (a.elim z (linkConf P Q o)) (a.elim m t) := by
  refine generalPosition_near (𝕜 := 𝕜) (t := fun a : Option (Idx P.n Q.n) => a.elim m t)
    (fun a : Option (Idx P.n Q.n) => a.elim z (linkConf P Q o)) ?_
  rintro (_ | a) (_ | b) h
  · rfl
  · exact absurd h.symm (hm b)
  · exact absurd h (hm a)
  · exact congrArg some (ht h)

/-- Changing the cone point and its tag. -/
lemma coneCount_none (o o' : Fin 3 → 𝕜) {t : Idx P.n Q.n → ℕ} (ht : Function.Injective t) {m : ℕ}
    (hm : ∀ a, t a ≠ m) : coneCount P Q o' (Function.update t none m) = coneCount P Q o t := by
  have e : coneCount P Q o' (Function.update t none m) = lkCone (near o' m)
      (P.nearby fun i => t (some (.inl i))) (Q.nearby fun j => t (some (.inr j))) := by
    simp [coneCount]
  rw [e]
  refine (lkCone_indep _ _ _ _ fun i j => ?_).symm
  exact genPos6_of_generalPosition (generalPosition_linkConf P Q o o' ht hm)
    (i0 := some (some (.inr j)))
    (i1 := some (some (.inr (Q.next j)))) (i2 := some none) (i3 := none)
    (i4 := some (some (.inl i))) (i5 := some (some (.inl (P.next i))))
    (by simp [List.nodup_cons, (P.next_ne _).symm, (Q.next_ne _).symm])

lemma nearby_update (t : Fin (P.n + 1) → ℕ) (a : Fin (P.n + 1)) (m : ℕ) :
    P.nearby (Function.update t a m) = (P.nearby t).setV a (near (P.v a) m) := by
  show (⟨P.n, P.two_le, _⟩ : Polygon 𝕜[X] _) = ⟨P.n, P.two_le, _⟩
  congr 1
  funext k
  by_cases hk : k = a
  · subst hk; simp
  · rw [Function.update_of_ne hk, Function.update_of_ne hk]; rfl

variable {P Q}

/-- Changing the tag of a vertex of `P`. -/
lemma coneCount_inl (hA : Apart P Q) (o : Fin 3 → 𝕜) {t : Idx P.n Q.n → ℕ}
    (ht : Function.Injective t) {m : ℕ} (hm : ∀ a, t a ≠ m) (a : Fin (P.n + 1)) :
    coneCount P Q o (Function.update t (some (.inl a)) m) = coneCount P Q o t := by
  have e : coneCount P Q o (Function.update t (some (.inl a)) m) = lkCone (near o (t none))
      ((P.nearby fun i => t (some (.inl i))).setV a (near (P.v a) m))
      (Q.nearby fun j => t (some (.inr j))) := by
    rw [← nearby_update]
    unfold coneCount
    congr 2
    funext k
    by_cases hk : k = a
    · subst hk; simp
    · rw [Function.update_of_ne hk, Function.update_of_ne (by simpa using hk)]
  have hg := generalPosition_linkConf P Q o (P.v a) ht hm
  rw [e]
  refine lkCone_setV_left _ _ _ _ _ (fun j => ?_) (fun j h => ?_) (fun j => ?_) (fun j h => ?_)
  · exact genPos6_of_generalPosition hg (i0 := some (some (.inr j)))
      (i1 := some (some (.inr (Q.next j)))) (i2 := some none) (i3 := some (some (.inl a)))
      (i4 := none) (i5 := some (some (.inl (P.next a))))
      (by simp [List.nodup_cons, (P.next_ne _).symm, (Q.next_ne _).symm])
  · have := h.of_near
    simp only [Polygon.nearby, st_near] at this
    exact hA a j this
  · exact genPos6_of_generalPosition hg (i0 := some (some (.inr j)))
      (i1 := some (some (.inr (Q.next j)))) (i2 := some none)
      (i3 := some (some (.inl (P.prev a)))) (i4 := some (some (.inl a))) (i5 := none)
      (by simp [List.nodup_cons, P.prev_ne, (Q.next_ne _).symm])
  · have := h.of_near
    simp only [Polygon.nearby, st_near] at this
    replace this := this.of_right
    refine hA (P.prev a) j ?_
    rw [P.next_prev]; exact this

/-- Changing the tag of a vertex of `Q`. -/
lemma coneCount_inr (hA : Apart P Q) (o : Fin 3 → 𝕜) {t : Idx P.n Q.n → ℕ}
    (ht : Function.Injective t) {m : ℕ} (hm : ∀ a, t a ≠ m) (a : Fin (Q.n + 1)) :
    coneCount P Q o (Function.update t (some (.inr a)) m) = coneCount P Q o t := by
  have e : coneCount P Q o (Function.update t (some (.inr a)) m) = lkCone (near o (t none))
      (P.nearby fun i => t (some (.inl i)))
      ((Q.nearby fun j => t (some (.inr j))).setV a (near (Q.v a) m)) := by
    rw [← nearby_update]
    unfold coneCount
    congr 2
    funext k
    by_cases hk : k = a
    · subst hk; simp
    · rw [Function.update_of_ne hk, Function.update_of_ne (by simpa using hk)]
  have hg := generalPosition_linkConf P Q o (Q.v a) ht hm
  rw [e]
  refine lkCone_setV_right _ _ _ _ _ (fun i => ?_) (fun i h => ?_) (fun i => ?_) (fun i h => ?_)
  · exact genPos6_of_generalPosition hg (i0 := some (some (.inr a))) (i1 := none)
      (i2 := some (some (.inr (Q.next a)))) (i3 := some none) (i4 := some (some (.inl i)))
      (i5 := some (some (.inl (P.next i))))
      (by simp [List.nodup_cons, (P.next_ne _).symm, (Q.next_ne _).symm])
  · have := h.of_near
    simp only [Polygon.nearby, st_near] at this
    exact hA i a this.flip
  · exact genPos6_of_generalPosition hg (i0 := some (some (.inr (Q.prev a))))
      (i1 := some (some (.inr a))) (i2 := none) (i3 := some none) (i4 := some (some (.inl i)))
      (i5 := some (some (.inl (P.next i))))
      (by simp [List.nodup_cons, (P.next_ne _).symm, Q.prev_ne])
  · have := h.of_near
    simp only [Polygon.nearby, st_near] at this
    replace this := this.of_right
    refine hA i (Q.prev a) ?_
    rw [Q.next_prev]; exact this.flip

/-- **The count depends neither on the tags nor on the cone point.** -/
theorem coneCount_eq (hA : Apart P Q) (o o' : Fin 3 → 𝕜) {t t' : Idx P.n Q.n → ℕ}
    (ht : Function.Injective t) (ht' : Function.Injective t') :
    coneCount P Q o t = coneCount P Q o' t' := by
  -- two systems of tags without a common tag
  have key : ∀ (o : Fin 3 → 𝕜) (t t' : Idx P.n Q.n → ℕ), Function.Injective t →
      Function.Injective t' → (∀ a b, t a ≠ t' b) → coneCount P Q o t = coneCount P Q o t' := by
    intro o t t' ht ht' hd
    let x : Bool × Idx P.n Q.n → ℕ := fun a => if a.1 then t' a.2 else t a.2
    have hx : Function.Injective x := by
      rintro ⟨_ | _, a⟩ ⟨_ | _, b⟩ h
      · exact congrArg _ (ht h)
      · exact absurd h (hd a b)
      · exact absurd h.symm (hd b a)
      · exact congrArg _ (ht' h)
    have hs : ∀ s, Function.Injective (sel x s) := fun s a b h => congrArg Prod.snd (hx h)
    have hn : ∀ (s : Idx P.n Q.n → Bool) a, s a = false → ∀ b, sel x s b ≠ x (true, a) := by
      intro s a ha b h
      have := hx h
      simp only [Prod.mk.injEq] at this
      obtain ⟨h1, rfl⟩ := this
      rw [ha] at h1; exact absurd h1 (by decide)
    exact joint_switch_invariant x (coneCount P Q o)
      (fun s h => by rw [sel_update]; exact coneCount_none P Q o o (hs s) (hn s _ h))
      (fun s i h => by rw [sel_update]; exact coneCount_inl hA o (hs s) (hn s _ h) i)
      (fun s j h => by rw [sel_update]; exact coneCount_inr hA o (hs s) (hn s _ h) j)
  -- tags larger than all given ones
  let N := ∑ a, (t a + t' a) + 1
  have hN : ∀ a, t a < N ∧ t' a < N := fun a => by
    have := Finset.single_le_sum (f := fun a => t a + t' a) (fun _ _ => Nat.zero_le _)
      (Finset.mem_univ a)
    simp only [N] at this ⊢; omega
  have hk : Function.Injective fun a => N + t a := fun a b h => ht (Nat.add_left_cancel h)
  have h1 := key o t _ ht hk fun a b => ((hN a).1.trans_le (Nat.le_add_right _ _)).ne
  have h2 := key o' t' _ ht' hk fun a b => ((hN a).2.trans_le (Nat.le_add_right _ _)).ne
  have hm : ∀ a, N + t a ≠ N + (N + t none) := fun a h => by have := (hN a).1; omega
  have h3 := coneCount_none P Q o o' hk hm
  have h4 := coneCount_none P Q o' o' hk hm
  exact h1.trans ((h3.symm.trans h4).trans h2.symm)

/-! ## The linking number -/

/-- A system of tags. -/
def stdTags (n m : ℕ) : Idx n m → ℕ
  | none => 0
  | some (.inl i) => i.val + 1
  | some (.inr j) => n + 2 + j.val

lemma stdTags_injective (n m : ℕ) : Function.Injective (stdTags n m) := by
  rintro (_ | i | i) (_ | j | j) h <;> simp only [stdTags] at h
  · rfl
  · omega
  · omega
  · omega
  · rw [Fin.ext (show i.val = j.val by omega)]
  · have := i.2; omega
  · omega
  · have := j.2; omega
  · rw [Fin.ext (show i.val = j.val by omega)]

variable (P Q) in
/-- **The linking number of two polygons**: the crossings of `Q` with a cone over `P`, after an
infinitesimal move into general position. -/
noncomputable def linkNum : ℤ := coneCount P Q 0 (stdTags P.n Q.n)

theorem coneCount_eq_linkNum (hA : Apart P Q) (o : Fin 3 → 𝕜) {t : Idx P.n Q.n → ℕ}
    (ht : Function.Injective t) : coneCount P Q o t = linkNum P Q :=
  coneCount_eq hA _ _ ht (stdTags_injective _ _)

omit [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜] in
lemma coeff_det4 (a b c d : Fin 3 → 𝕜[X]) :
    (det4 a b c d).coeff 0 = det4 (st a) (st b) (st c) (st d) := by
  simp only [det4, st, coeff_zero_eq_eval_zero, eval_add, eval_sub, eval_mul]

/-- **The linking number is the cone count from a generic point.** -/
theorem linkNum_eq_lkCone (hA : Apart P Q) (o : Fin 3 → 𝕜)
    (h : ∀ j i, det4 o (P.v i) (P.v (P.next i)) (Q.v j) ≠ 0 ∧
      det4 o (P.v i) (P.v (P.next i)) (Q.v (Q.next j)) ≠ 0 ∧
      det4 (Q.v j) (Q.v (Q.next j)) o (P.v i) ≠ 0 ∧
      det4 (Q.v j) (Q.v (Q.next j)) (P.v i) (P.v (P.next i)) ≠ 0 ∧
      det4 (Q.v j) (Q.v (Q.next j)) (P.v (P.next i)) o ≠ 0) :
    linkNum P Q = lkCone o P Q := by
  rw [← coneCount_eq_linkNum hA o (stdTags_injective _ _)]
  unfold coneCount lkCone
  refine Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun i _ => ?_
  obtain ⟨h1, h2, h3, h4, h5⟩ := h j i
  have key : ∀ (a b c d : Fin 3 → 𝕜) (k l m n : ℕ), det4 a b c d ≠ 0 →
      posB (det4 (near a k) (near b l) (near c m) (near d n)) = posB (det4 a b c d) := by
    intro a b c d k l m n h
    have e : (det4 (near a k) (near b l) (near c m) (near d n)).coeff 0 = det4 a b c d := by
      simp only [coeff_det4, st_near]
    rw [posB_eq (by rwa [e]), e]
  show iota (near (Q.v j) _) (near (Q.v (Q.next j)) _) (near o _) (near (P.v i) _)
    (near (P.v (P.next i)) _) = _
  unfold iota
  rw [key _ _ _ _ _ _ _ _ h1, key _ _ _ _ _ _ _ _ h2, key _ _ _ _ _ _ _ _ h3,
    key _ _ _ _ _ _ _ _ h4, key _ _ _ _ _ _ _ _ h5]

/-- **The linking number is symmetric.** -/
theorem linkNum_symm (hA : Apart P Q) : linkNum Q P = linkNum P Q := by
  let m := P.n + Q.n + 3
  have hm : ∀ a, stdTags P.n Q.n a ≠ m := by
    rintro (_ | i | j)
    · simp [stdTags, m]
    · have := i.2; simp only [stdTags, m]; omega
    · have := j.2; simp only [stdTags, m]; omega
  let t : Idx Q.n P.n → ℕ := fun a => match a with
    | none => m
    | some (.inl j) => stdTags P.n Q.n (some (.inr j))
    | some (.inr i) => stdTags P.n Q.n (some (.inl i))
  have ht : Function.Injective t := by
    rintro (_ | a | a) (_ | b | b) h
    · rfl
    · exact absurd h.symm (hm _)
    · exact absurd h.symm (hm _)
    · exact absurd h (hm _)
    · have := stdTags_injective _ _ h; simpa using this
    · have := stdTags_injective _ _ h; simp at this
    · exact absurd h (hm _)
    · have := stdTags_injective _ _ h; simp at this
    · have := stdTags_injective _ _ h; simpa using this
  rw [← coneCount_eq_linkNum hA.symm 0 ht]
  refine (lkCone_symm _ _ (P.nearby _) (Q.nearby _) fun i j => ?_).symm
  exact genPos6_of_generalPosition (generalPosition_linkConf P Q 0 0 (stdTags_injective _ _) hm)
    (i0 := none)
    (i1 := some (some (.inr j))) (i2 := some (some (.inr (Q.next j)))) (i3 := some none)
    (i4 := some (some (.inl i))) (i5 := some (some (.inl (P.next i))))
    (by simp [List.nodup_cons, (P.next_ne _).symm, (Q.next_ne _).symm])

lemma Apart.rotate (hA : Apart P Q) : Apart P.rotate Q := fun i j => hA (P.next i) j

/-- **The starting vertex does not matter.** -/
theorem linkNum_rotate (hA : Apart P Q) : linkNum P.rotate Q = linkNum P Q := by
  let g : Idx P.n Q.n → Idx P.n Q.n := fun a => match a with
    | none => none
    | some (.inl i) => some (.inl (P.next i))
    | some (.inr j) => some (.inr j)
  have hg : Function.Injective g := by
    rintro (_ | a | a) (_ | b | b) hab <;> simp_all [g, P.next_injective.eq_iff]
  rw [← coneCount_eq_linkNum hA.rotate 0 ((stdTags_injective P.n Q.n).comp hg)]
  unfold linkNum coneCount lkCone
  refine Finset.sum_congr rfl fun j _ => ?_
  exact Equiv.sum_comp (finRotate (P.n + 1)) fun i =>
    iota ((Q.nearby fun j => stdTags P.n Q.n (some (.inr j))).v j)
      ((Q.nearby fun j => stdTags P.n Q.n (some (.inr j))).v (Q.next j)) (near 0 0)
      ((P.nearby fun i => stdTags P.n Q.n (some (.inl i))).v i)
      ((P.nearby fun i => stdTags P.n Q.n (some (.inl i))).v (P.next i))

lemma Apart.rotateBy (hA : Apart P Q) (r : ℕ) : Apart (P.rotateBy r) Q := by
  induction r with
  | zero => exact hA
  | succ r ih => exact ih.rotate

theorem linkNum_rotateBy_left (hA : Apart P Q) (r : ℕ) :
    linkNum (P.rotateBy r) Q = linkNum P Q := by
  induction r with
  | zero => rfl
  | succ r ih => rw [← ih]; exact linkNum_rotate (hA.rotateBy r)

theorem linkNum_rotateBy_right (hA : Apart P Q) (r : ℕ) :
    linkNum P (Q.rotateBy r) = linkNum P Q := by
  rw [linkNum_symm (hA.symm.rotateBy r), linkNum_rotateBy_left hA.symm, linkNum_symm hA]

/-- **A Δ-move on the closing edge of `P`** does not change the linking number, when `Q` does not
cross its triangle. -/
theorem linkNum_subdivideLast (z : Fin 3 → 𝕜) (hA : Apart P Q)
    (h : ∀ j, ¬ Crosses (Q.v j) (Q.v (Q.next j)) (P.v (Fin.last _)) z (P.v 0)) :
    linkNum (P.subdivideLast z) Q = linkNum P Q := by
  let T := stdTags (P.n + 1) Q.n
  have hT : Function.Injective T := stdTags_injective _ _
  let r : Idx P.n Q.n → Idx (P.n + 1) Q.n := fun a => match a with
    | none => none
    | some (.inl i) => some (.inl i.castSucc)
    | some (.inr j) => some (.inr j)
  have hr : Function.Injective r := by
    rintro (_ | a | a) (_ | b | b) hab <;> simp_all [r, Fin.castSucc_inj]
  rw [← coneCount_eq_linkNum hA 0 (hT.comp hr)]
  have e : (P.subdivideLast z).nearby (fun i => T (some (.inl i))) =
      (P.nearby fun i => T (some (.inl i.castSucc))).subdivideLast
        (near z (T (some (.inl (Fin.last _))))) := by
    show (⟨P.n + 1, _, _⟩ : Polygon 𝕜[X] _) = ⟨P.n + 1, _, _⟩
    congr 1
    funext k
    induction k using Fin.lastCases with
    | last =>
      show near (Fin.snoc (α := fun _ => Fin 3 → 𝕜) P.v z (Fin.last (P.n + 1))) _ =
        Fin.snoc (α := fun _ => Fin 3 → 𝕜[X]) _ _ (Fin.last (P.n + 1))
      rw [Fin.snoc_last, Fin.snoc_last]; rfl
    | cast k =>
      show near (Fin.snoc (α := fun _ => Fin 3 → 𝕜) P.v z k.castSucc) _ =
        Fin.snoc (α := fun _ => Fin 3 → 𝕜[X]) _ _ k.castSucc
      rw [Fin.snoc_castSucc, Fin.snoc_castSucc]; rfl
  show lkCone (near 0 (T none)) ((P.subdivideLast z).nearby fun i => T (some (.inl i))) _ = _
  rw [e]
  let y : Idx (P.n + 1) Q.n → Fin 3 → 𝕜 := linkConf (P.subdivideLast z) Q 0
  have hy : GeneralPosition fun a => near (y a) (T a) := generalPosition_near y hT
  refine lkCone_delta_left _ _ _ _ (fun j => ?_) fun j hc => ?_
  · have := genPos6_of_generalPosition hy (i0 := some (.inr j)) (i1 := some (.inr (Q.next j)))
      (i2 := none) (i3 := some (.inl (Fin.last P.n).castSucc))
      (i4 := some (.inl (Fin.last (P.n + 1)))) (i5 := some (.inl (Fin.castSucc 0)))
      (by simp [List.nodup_cons, (Q.next_ne _).symm, Fin.ext_iff]; have := P.two_le; omega)
    have e1 : ∀ k, y (some (.inl (Fin.castSucc k))) = P.v k := fun k =>
      Fin.snoc_castSucc (α := fun _ => Fin 3 → 𝕜) z P.v k
    have e2 : y (some (.inl (Fin.last (P.n + 1)))) = z :=
      Fin.snoc_last (α := fun _ => Fin 3 → 𝕜) z P.v
    rw [e1, e1, e2] at this
    exact this
  · have := hc.of_near
    simp only [Polygon.nearby, st_near] at this
    exact h j this

/-- **Polygons on the two sides of a horizontal plane have linking number `0`.** -/
theorem linkNum_eq_zero (c : 𝕜) (hP : ∀ i, P.v i 2 ≤ c) (hQ : ∀ j, c < Q.v j 2) :
    linkNum P Q = 0 := by
  have key : ∀ {p q a b d : Fin 3 → 𝕜}, c < p 2 → c < q 2 → a 2 ≤ c → b 2 ≤ c → d 2 ≤ c →
      ¬ Crosses p q a b d := by
    rintro p q a b d hp hq ha hb hd ⟨s, t, u, v, w, hs, ht, hu, hv, hw, h0, h1, e⟩
    have e2 := congrFun e 2
    simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul] at e2
    have h3 : (s + t) * c < s * p 2 + t * q 2 := by
      rcases hs.eq_or_lt with rfl | hs
      · rw [zero_add] at h0 ⊢; nlinarith [mul_lt_mul_of_pos_left hq h0]
      · nlinarith [mul_lt_mul_of_pos_left hp hs, mul_le_mul_of_nonneg_left hq.le ht]
    have h4 : (u + v + w) * c = (s + t) * c := by rw [h1]
    linarith [mul_le_mul_of_nonneg_left ha hu, mul_le_mul_of_nonneg_left hb hv,
      mul_le_mul_of_nonneg_left hd hw, add_mul (u + v) w c, add_mul u v c]
  have hA : Apart P Q := fun i j => key (hQ _) (hQ _) (hP _) (hP _) (hP _)
  rw [← coneCount_eq_linkNum hA (fun _ => c) (stdTags_injective _ _)]
  unfold coneCount lkCone
  refine Finset.sum_eq_zero fun j _ => Finset.sum_eq_zero fun i _ => iota_eq_zero fun h => ?_
  have := h.of_near
  simp only [Polygon.nearby, st_near] at this
  exact key (hQ _) (hQ _) le_rfl (hP _) (hP _) this

/-! ## Links of two components -/

/-- **The linking number of a link of two components**, and `0` for other links. -/
noncomputable def linkNumL (L : PolygonalLink 𝕜 (Fin 3 → 𝕜)) : ℤ :=
  if h : L.k = 2 then linkNum (L.comp ⟨0, by omega⟩) (L.comp ⟨1, by omega⟩) else 0

section units

variable (hu : ∀ x : 𝕜, 0 < x → IsUnit x)
include hu

lemma linkNumL_eq (L : PolygonalLink 𝕜 (Fin 3 → 𝕜)) (h : L.k = 2) {i j : Fin L.k} (hij : i ≠ j) :
    linkNumL L = linkNum (L.comp i) (L.comp j) := by
  rw [linkNumL, dif_pos h]
  have hi := i.2
  have hj := j.2
  have hv : i.val ≠ j.val := fun e => hij (Fin.ext e)
  rcases Nat.lt_or_ge i.val 1 with h1 | h1
  · have ei : i = ⟨0, by omega⟩ := Fin.ext (by simp; omega)
    have ej : j = ⟨1, by omega⟩ := Fin.ext (by simp; omega)
    rw [ei, ej]
  · have ei : i = ⟨1, by omega⟩ := Fin.ext (by simp; omega)
    have ej : j = ⟨0, by omega⟩ := Fin.ext (by simp; omega)
    rw [ei, ej]
    exact linkNum_symm (apart_of_disjoint hu (L.disjoint (by simp)))

/-- **One move keeps the linking number.** -/
theorem linkNumL_move {L L' : PolygonalLink 𝕜 (Fin 3 → 𝕜)} (hm : Move L L') :
    linkNumL L = linkNumL L' := by
  have other : ∀ {L : PolygonalLink 𝕜 (Fin 3 → 𝕜)}, L.k = 2 → ∀ m : Fin L.k, ∃ m', m' ≠ m :=
    fun h m => ⟨⟨1 - m.val, by omega⟩, fun e => by
      have := congrArg Fin.val e; simp only at this; have := m.2; omega⟩
  cases hm with
  | relabel e r h =>
    have hk : L.k = L'.k := by simpa using Fintype.card_congr e
    by_cases h2 : L.k = 2
    swap
    · rw [linkNumL, linkNumL, dif_neg h2, dif_neg (by rw [← hk]; exact h2)]
    obtain ⟨m', hm'⟩ := other h2 ⟨0, by omega⟩
    have hA := apart_of_disjoint hu (L.disjoint hm'.symm)
    rw [linkNumL_eq hu L h2 hm'.symm, linkNumL_eq hu L' (hk ▸ h2) (e.injective.ne hm'.symm), h, h,
      linkNum_rotateBy_left (hA.symm.rotateBy _).symm, linkNum_rotateBy_right hA]
  | delta e m c hother hmm htri =>
    have hk : L.k = L'.k := by simpa using Fintype.card_congr e
    by_cases h2 : L.k = 2
    swap
    · rw [linkNumL, linkNumL, dif_neg h2, dif_neg (by rw [← hk]; exact h2)]
    obtain ⟨m', hm'⟩ := other h2 m
    have hd := L.disjoint hm'.symm
    rw [linkNumL_eq hu L h2 hm'.symm, linkNumL_eq hu L' (hk ▸ h2) (e.injective.ne hm'.symm), hmm,
      hother m' hm']
    refine (linkNum_subdivideLast c (apart_of_disjoint hu hd) 
      fun j => not_crosses_of_disjoint hu (Set.disjoint_left.2 fun x hx hx' => ?_)).symm
    have hx1 : x ∈ (L.comp m').carrier := (L.comp m').edge_subset_carrier j hx
    have hx2 : x ∈ segment 𝕜 ((L.comp m).v (Fin.last _)) ((L.comp m).v 0) := by
      rw [← htri]
      refine ⟨?_, L.comp_carrier_subset m' hx1⟩
      rwa [show ({(L.comp m).v (Fin.last _), (L.comp m).v 0, c} : Set (Fin 3 → 𝕜)) =
        {(L.comp m).v (Fin.last _), c, (L.comp m).v 0} by rw [Set.pair_comm]]
    refine Set.disjoint_left.1 hd ((L.comp m).edge_subset_carrier (Fin.last _) ?_) hx1
    rw [Polygon.edge, Polygon.next_last]; exact hx2

/-- **The linking number is an invariant of Δ-equivalence.** -/
theorem linkNumL_deltaEquiv {L L' : PolygonalLink 𝕜 (Fin 3 → 𝕜)} (h : DeltaEquiv L L') :
    linkNumL L = linkNumL L' := by
  induction h with
  | rel _ _ h => exact linkNumL_move hu h
  | refl => rfl
  | symm _ _ _ ih => exact ih.symm
  | trans _ _ _ _ _ ih1 ih2 => exact ih1.trans ih2

end units

/-! ## The Hopf link -/

variable (𝕜) in
/-- No edge of one component of the Hopf link crosses an edge of the other. -/
theorem hopf_apart : Apart (hopfP 𝕜) (hopfQ 𝕜) := by
  rintro i j ⟨s, t, u, v, w, hs, ht, hu, hv, hw, h0, h1, e⟩
  have e0 := congrFun e 0
  have e1 := congrFun e 1
  have e2 := congrFun e 2
  fin_cases i <;> fin_cases j <;>
    simp [hopfP, hopfQ, Polygon.next] at e0 e1 e2 <;> linarith

variable (𝕜) in
/-- **The components of the Hopf link have linking number `1`**, over every linearly ordered
commutative ring. -/
theorem linkNum_hopf : linkNum (hopfP 𝕜) (hopfQ 𝕜) = 1 := by
  rw [linkNum_eq_lkCone (hopf_apart 𝕜) (hopfO 𝕜) fun j i => ?_, hopf_lkCone]
  obtain ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14⟩ := hopf_genPos6 𝕜 i j
  refine ⟨?_, ?_, h1, h5, ?_⟩
  · rw [det4_p1230]; exact neg_ne_zero.2 h8
  · rw [det4_p1230]; exact neg_ne_zero.2 h12
  · rw [det4_swap23]; exact neg_ne_zero.2 h2

/-- **The Hopf link has linking number `1`.** -/
theorem linkNumL_hopfLink : linkNumL (hopfLink 𝕜) = 1 :=
  (dif_pos rfl).trans (linkNum_hopf 𝕜)

/-- **The Hopf link is not split.** When positive scalars are invertible, as in an ordered field, it
is not Δ-equivalent to a link whose two components lie on the two sides of a horizontal plane. -/
theorem hopfLink_not_deltaEquiv (hu : ∀ x : 𝕜, 0 < x → IsUnit x)
    (L : PolygonalLink 𝕜 (Fin 3 → 𝕜)) {i j : Fin L.k} (hij : i ≠ j) (c : 𝕜)
    (hi : ∀ a, (L.comp i).v a 2 ≤ c) (hj : ∀ a, c < (L.comp j).v a 2) :
    ¬ DeltaEquiv (hopfLink 𝕜) L := fun h => by
  have h1 := linkNumL_deltaEquiv hu h
  have hk : L.k = 2 := h.card_eq.symm
  rw [linkNumL_eq hu L hk hij, linkNum_eq_zero c hi hj, linkNumL_hopfLink] at h1
  exact one_ne_zero h1

end QOU.MathlibExt.PL
