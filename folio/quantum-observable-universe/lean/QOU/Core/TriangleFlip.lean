import QOU.Core.SimplexGluing
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic

/-!
# QOU.Core.TriangleFlip — a tetrahedron on a triangulated surface flips an edge

`IsMarked μ` says that `μ : S → Point (Fin 3) R 2 → Z` is a triangulation of `Z` by triangles without their
vertices, named by `S`: a point inside a triangle lies on no other triangle, and at most two triangles meet in
a point of an edge.

A tetrahedron `0123` has the faces `Point.B₃`, `Point.B₂` (without the vertex `3` or `2`) below and `Point.T₁`,
`Point.T₀` (without `1` or `0`) above. `Point.foot p` is the point below `p` on the bottom.

* `IsMarked.exists_flip`: when the bottom lies on two triangles `f`, `g` that meet in the edge `01`, the
  tetrahedron lies over `Z` by a map `q`, with thickness `H`, and its top gives a new triangulation.

No division is needed: the coordinates are in any ordered commutative ring.
-/

set_option autoImplicit false

namespace QOU.Core.SimplexGluing

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

namespace Point

theorem coord_lt_one {I : Type*} [Fintype I] [DecidableEq I] (p : Point I R 2) (i : I) :
    p.coord i < 1 := by
  obtain ⟨j, hj, hji⟩ := Finset.exists_mem_ne (Nat.lt_of_succ_le p.card) i
  have h1 : p.coord i + p.coord j ≤ 1 := by
    rw [← p.sum_eq, ← Finset.sum_pair hji.symm]
    exact Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _) fun k _ _ => p.nonneg k
  have h2 := lt_of_le_of_ne (p.nonneg j) (Ne.symm (Finset.mem_filter.1 hj).2)
  linarith

/-- A point is not a vertex when all its coordinates are less than `1`. -/
def ofLt {I : Type*} [Fintype I] [DecidableEq I] (q : I → R) (h0 : ∀ i, 0 ≤ q i)
    (hq : ∑ i, q i = 1) (h1 : ∀ i, q i < 1) : Point I R 2 where
  coord := q
  nonneg := h0
  sum_eq := hq
  card := by
    by_contra hc
    have hc' := Finset.card_le_one.1 (Nat.lt_succ_iff.1 (not_le.1 hc))
    by_cases h : ∃ k, q k ≠ 0
    · obtain ⟨k, hk⟩ := h
      have : ∑ i, q i = q k := Finset.sum_eq_single k (fun i _ hi => by_contra fun h' =>
        hi (hc' i (Finset.mem_filter.2 ⟨Finset.mem_univ _, h'⟩) k
          (Finset.mem_filter.2 ⟨Finset.mem_univ _, hk⟩))) fun h => absurd (Finset.mem_univ k) h
      exact absurd (this.symm.trans hq) (h1 k).ne
    · have : ∑ i, q i = 0 := Finset.sum_eq_zero fun i _ => by_contra fun h' => h ⟨i, h'⟩
      exact zero_ne_one (this.symm.trans hq)

/-- The face of the tetrahedron without the vertex `3`. -/
def face (a : Point (Fin 3) R 2) : Point (Fin 4) R 2 :=
  ofLt ![a.coord 0, a.coord 1, a.coord 2, 0]
    (fun i => by fin_cases i <;> first | exact a.nonneg _ | exact le_rfl)
    (by have := a.sum_eq; rw [Fin.sum_univ_three] at this; rw [Fin.sum_univ_four]
        change a.coord 0 + a.coord 1 + a.coord 2 + 0 = 1; rw [add_zero, this])
    (fun i => by fin_cases i <;> first | exact a.coord_lt_one _ | exact zero_lt_one)

/-- The tetrahedron's faces: below without `2`, above without `1`, above without `0`. -/
def permB₂ : Equiv.Perm (Fin 4) := Equiv.swap 2 3
@[inherit_doc permB₂]
def permT₁ : Equiv.Perm (Fin 4) := ⟨![2, 3, 0, 1], ![2, 3, 0, 1], by decide, by decide⟩
@[inherit_doc permB₂]
def permT₀ : Equiv.Perm (Fin 4) := ⟨![2, 3, 1, 0], ![3, 2, 0, 1], by decide, by decide⟩

theorem face_coord (a : Point (Fin 3) R 2) :
    (face a).coord = ![a.coord 0, a.coord 1, a.coord 2, 0] := rfl

theorem face_coords (a : Point (Fin 3) R 2) :
    ((face a).map permB₂).coord = ![a.coord 0, a.coord 1, 0, a.coord 2] ∧
    ((face a).map permT₁).coord = ![a.coord 2, 0, a.coord 0, a.coord 1] ∧
    ((face a).map permT₀).coord = ![0, a.coord 2, a.coord 0, a.coord 1] := by
  refine ⟨?_, ?_, ?_⟩ <;> funext i <;> fin_cases i <;> rfl

/-- Every point of the face is a point of the triangle. -/
theorem exists_face (p : Point (Fin 4) R 2) (h : p.coord 3 = 0) : ∃ a, face a = p := by
  have hs := p.sum_eq
  rw [Fin.sum_univ_four, h, add_zero] at hs
  refine ⟨ofLt ![p.coord 0, p.coord 1, p.coord 2]
    (fun i => by fin_cases i <;> exact p.nonneg _) (by rw [Fin.sum_univ_three]; exact hs)
    (fun i => by fin_cases i <;> exact p.coord_lt_one _), Point.ext (funext fun i => ?_)⟩
  fin_cases i
  · rfl
  · rfl
  · rfl
  · exact h.symm

theorem face_injective : Function.Injective (face (R := R)) := fun a b h => by
  have h := congrArg coord h
  refine Point.ext (funext fun i => ?_)
  fin_cases i
  · exact congrFun h 0
  · exact congrFun h 1
  · exact congrFun h 2

/-- The point under `p` on the bottom of the tetrahedron. -/
def foot (p : Point (Fin 4) R 2) : Point (Fin 4) R 2 :=
  have hs : p.coord 0 + p.coord 1 + p.coord 2 + p.coord 3 = 1 := by
    rw [← Fin.sum_univ_four]; exact p.sum_eq
  have hm := min_add_max (p.coord 2) (p.coord 3)
  have h0 := le_min (p.nonneg 2) (p.nonneg 3)
  have h1 : 0 < max (p.coord 2) (p.coord 3) ∨ (p.coord 2 = 0 ∧ p.coord 3 = 0) := by
    rcases (p.nonneg 2).lt_or_eq with h | h
    · exact .inl (h.trans_le (le_max_left _ _))
    · rcases (p.nonneg 3).lt_or_eq with h' | h'
      · exact .inl (h'.trans_le (le_max_right _ _))
      · exact .inr ⟨h.symm, h'.symm⟩
  have key : ∀ i, i = 0 ∨ i = 1 → p.coord i + min (p.coord 2) (p.coord 3) < 1 := fun i hi => by
    rcases h1 with h | ⟨h, h'⟩
    · rcases hi with rfl | rfl
      · linarith [p.nonneg 1]
      · linarith [p.nonneg 0]
    · rw [h, h', min_self, add_zero]; exact p.coord_lt_one i
  ofLt ![p.coord 0 + min (p.coord 2) (p.coord 3), p.coord 1 + min (p.coord 2) (p.coord 3),
      p.coord 2 - min (p.coord 2) (p.coord 3), p.coord 3 - min (p.coord 2) (p.coord 3)]
    (fun i => by
      fin_cases i
      · exact add_nonneg (p.nonneg 0) h0
      · exact add_nonneg (p.nonneg 1) h0
      · exact sub_nonneg.2 (min_le_left _ _)
      · exact sub_nonneg.2 (min_le_right _ _))
    (by rw [Fin.sum_univ_four]
        change p.coord 0 + min (p.coord 2) (p.coord 3) + (p.coord 1 + min (p.coord 2) (p.coord 3)) +
          (p.coord 2 - min (p.coord 2) (p.coord 3)) + (p.coord 3 - min (p.coord 2) (p.coord 3)) = 1
        linarith)
    (fun i => by
      fin_cases i
      · exact key 0 (.inl rfl)
      · exact key 1 (.inr rfl)
      · exact (sub_le_self _ h0).trans_lt (p.coord_lt_one 2)
      · exact (sub_le_self _ h0).trans_lt (p.coord_lt_one 3))

theorem foot_coord (p : Point (Fin 4) R 2) : (foot p).coord =
    ![p.coord 0 + min (p.coord 2) (p.coord 3), p.coord 1 + min (p.coord 2) (p.coord 3),
      p.coord 2 - min (p.coord 2) (p.coord 3), p.coord 3 - min (p.coord 2) (p.coord 3)] := rfl

/-- The thickness of the tetrahedron over the place of `p`. -/
def thick (p : Point (Fin 4) R 2) : R := min (p.coord 0) (p.coord 1) + min (p.coord 2) (p.coord 3)

theorem thick_foot (p : Point (Fin 4) R 2) : min ((foot p).coord 0) ((foot p).coord 1) = thick p :=
  min_add_add_right _ _ _

theorem foot_bottom (p : Point (Fin 4) R 2) : min ((foot p).coord 2) ((foot p).coord 3) = 0 := by
  change min (p.coord 2 - min (p.coord 2) (p.coord 3)) (p.coord 3 - min (p.coord 2) (p.coord 3)) = 0
  rw [min_sub_sub_right, sub_self]

/-- A point is determined by the place under it and its height. -/
theorem foot_ext {p p' : Point (Fin 4) R 2} (h : foot p = foot p')
    (hm : min (p.coord 2) (p.coord 3) = min (p'.coord 2) (p'.coord 3)) : p = p' := by
  have h := congrArg coord h
  rw [foot_coord, foot_coord, hm] at h
  refine Point.ext (funext fun i => ?_)
  fin_cases i
  · exact add_right_cancel (congrFun h 0)
  · exact add_right_cancel (congrFun h 1)
  · exact sub_left_injective (congrFun h 2)
  · exact sub_left_injective (congrFun h 3)

theorem foot_of_bottom {p : Point (Fin 4) R 2} (h : min (p.coord 2) (p.coord 3) = 0) : foot p = p := by
  refine Point.ext (funext fun i => ?_)
  rw [foot_coord, h]
  fin_cases i
  · exact add_zero _
  · exact add_zero _
  · exact sub_zero _
  · exact sub_zero _

/-- The point over `p` on the top of the tetrahedron. -/
def lid (p : Point (Fin 4) R 2) : Point (Fin 4) R 2 := (foot (p.map permT₁)).map permT₁

theorem lid_coord (p : Point (Fin 4) R 2) : (lid p).coord =
    ![p.coord 0 - min (p.coord 0) (p.coord 1), p.coord 1 - min (p.coord 0) (p.coord 1),
      p.coord 2 + min (p.coord 0) (p.coord 1), p.coord 3 + min (p.coord 0) (p.coord 1)] := by
  funext i
  fin_cases i <;> rfl

theorem foot_lid (p : Point (Fin 4) R 2) : foot (lid p) = foot p := by
  refine Point.ext (funext fun i => ?_)
  rw [foot_coord, foot_coord, lid_coord]
  change ![p.coord 0 - min (p.coord 0) (p.coord 1) + min (p.coord 2 + min (p.coord 0) (p.coord 1))
      (p.coord 3 + min (p.coord 0) (p.coord 1)),
    p.coord 1 - min (p.coord 0) (p.coord 1) + min (p.coord 2 + min (p.coord 0) (p.coord 1))
      (p.coord 3 + min (p.coord 0) (p.coord 1)),
    p.coord 2 + min (p.coord 0) (p.coord 1) - min (p.coord 2 + min (p.coord 0) (p.coord 1))
      (p.coord 3 + min (p.coord 0) (p.coord 1)),
    p.coord 3 + min (p.coord 0) (p.coord 1) - min (p.coord 2 + min (p.coord 0) (p.coord 1))
      (p.coord 3 + min (p.coord 0) (p.coord 1))] i = _
  rw [min_add_add_right]
  fin_cases i
  · change p.coord 0 - _ + _ = p.coord 0 + _; ring
  · change p.coord 1 - _ + _ = p.coord 1 + _; ring
  · change p.coord 2 + _ - _ = p.coord 2 - _; ring
  · change p.coord 3 + _ - _ = p.coord 3 - _; ring

/-- The top consists of the two upper faces. -/
theorem exists_lid (p : Point (Fin 4) R 2) :
    (∃ a, (face a).map permT₁ = lid p) ∨ ∃ a, (face a).map permT₀ = lid p := by
  have key : ∀ (σ : Equiv.Perm (Fin 4)), (lid p).coord (σ 3) = 0 → ∃ a, (face a).map σ = lid p :=
    fun σ h => by
      obtain ⟨a, ha⟩ := exists_face ((lid p).map σ⁻¹) h
      refine ⟨a, ?_⟩
      rw [ha]
      exact Point.ext (funext fun i => congrArg (lid p).coord (σ.apply_symm_apply i))
  rcases min_choice (p.coord 0) (p.coord 1) with h | h
  · refine .inr (key _ ?_)
    rw [lid_coord]; exact sub_eq_zero.2 h.symm
  · refine .inl (key _ ?_)
    rw [lid_coord]; exact sub_eq_zero.2 h.symm

/-- **The points over a place** lie at the heights from `0` to the thickness. -/
theorem exists_height (p : Point (Fin 4) R 2) {c : R} (h0 : 0 ≤ c) (h1 : c ≤ thick p) :
    ∃ p' : Point (Fin 4) R 2, foot p' = foot p ∧ min (p'.coord 2) (p'.coord 3) = c := by
  have b2 := foot_bottom p
  have hs := (foot p).sum_eq
  rw [Fin.sum_univ_four] at hs
  rw [← thick_foot] at h1
  have z0 := h1.trans (min_le_left _ _)
  have z1 := h1.trans (min_le_right _ _)
  have k2 := (foot p).nonneg 2
  have k3 := (foot p).nonneg 3
  have key : ∀ j, j = 2 ∨ j = 3 → (foot p).coord j + c < 1 := fun j hj => by
    rcases h0.eq_or_lt with h | h
    · rw [← h, add_zero]; exact (foot p).coord_lt_one j
    · rcases hj with rfl | rfl <;> linarith
  have hm : min ((foot p).coord 2 + c) ((foot p).coord 3 + c) = c := by
    rw [min_add_add_right, b2, zero_add]
  refine ⟨ofLt ![(foot p).coord 0 - c, (foot p).coord 1 - c, (foot p).coord 2 + c, (foot p).coord 3 + c]
    (fun i => ?_) ?_ (fun i => ?_), Point.ext (funext fun i => ?_), hm⟩
  · fin_cases i
    · exact sub_nonneg.2 z0
    · exact sub_nonneg.2 z1
    · exact add_nonneg k2 h0
    · exact add_nonneg k3 h0
  · rw [Fin.sum_univ_four]
    change (foot p).coord 0 - c + ((foot p).coord 1 - c) + ((foot p).coord 2 + c) +
      ((foot p).coord 3 + c) = 1
    linarith
  · fin_cases i
    · exact (sub_le_self _ h0).trans_lt ((foot p).coord_lt_one 0)
    · exact (sub_le_self _ h0).trans_lt ((foot p).coord_lt_one 1)
    · exact key 2 (.inl rfl)
    · exact key 3 (.inr rfl)
  · rw [foot_coord]
    fin_cases i
    · exact (congrArg (_ + ·) hm).trans (sub_add_cancel _ _)
    · exact (congrArg (_ + ·) hm).trans (sub_add_cancel _ _)
    · exact (congrArg (_ - ·) hm).trans (add_sub_cancel_right _ _)
    · exact (congrArg (_ - ·) hm).trans (add_sub_cancel_right _ _)

end Point

open Point

/-- **A triangulation of `Z`** by triangles without their vertices, named by `S`. -/
structure IsMarked {S Z : Type*} (μ : S → Point (Fin 3) R 2 → Z) : Prop where
  one : ∀ {s s' a a'}, (∀ i, a.coord i ≠ 0) → μ s a = μ s' a' → s = s' ∧ a = a'
  two : ∀ (u v w : S × Point (Fin 3) R 2), μ u.1 u.2 = μ v.1 v.2 → μ u.1 u.2 = μ w.1 w.2 →
    u = v ∨ u = w ∨ v = w
  surj : ∀ z, ∃ s a, μ s a = z

/-- **A tetrahedron on two adjacent triangles.** `q p` is the place under `p`, `H` the thickness, and `μ'` is
the triangulation given by the top. -/
theorem IsMarked.exists_flip {S Z : Type*} [DecidableEq S] {μ : S → Point (Fin 3) R 2 → Z}
    (hμ : IsMarked μ) {f g : S} (hfg : f ≠ g) (hadj : ∀ a, a.coord 2 = 0 → μ f a = μ g a) :
    ∃ (q : Point (Fin 4) R 2 → Z) (H : Z → R) (μ' : S → Point (Fin 3) R 2 → Z),
      (∀ p a, face a = foot p → q p = μ f a) ∧ (∀ p a, (face a).map permB₂ = foot p → q p = μ g a) ∧
      (∀ p, H (q p) = thick p) ∧ (∀ z, (∀ p, q p ≠ z) → H z = 0) ∧
      (∀ s a, s ≠ f → s ≠ g → H (μ s a) = 0) ∧
      (∀ p p', q p = q p' → foot p = foot p' ∨ (thick p = 0 ∧ thick p' = 0)) ∧
      (∀ a, μ' f a = q ((face a).map permT₁)) ∧ (∀ a, μ' g a = q ((face a).map permT₀)) ∧
      (∀ s a, s ≠ f → s ≠ g → μ' s a = μ s a) ∧ IsMarked μ' := by
  -- The place under a point.
  have hq : ∀ p : Point (Fin 4) R 2, ∃ z, (∀ a, face a = foot p → z = μ f a) ∧
      ∀ a, (face a).map permB₂ = foot p → z = μ g a := fun p => by
    have h0 : (foot p).coord 3 = 0 ∨ (foot p).coord 2 = 0 := by
      rcases min_choice ((foot p).coord 2) ((foot p).coord 3) with h | h
      · exact .inr (h.symm.trans (foot_bottom p))
      · exact .inl (h.symm.trans (foot_bottom p))
    rcases h0 with h | h
    · obtain ⟨a, ha⟩ := exists_face _ h
      refine ⟨μ f a, fun a' h' => by rw [face_injective (h'.trans ha.symm)], fun a' h' => ?_⟩
      have e := congrArg coord (ha.trans h'.symm)
      rw [face_coord, (face_coords a').1] at e
      have : a = a' := Point.ext (funext fun i => by
        fin_cases i
        · exact congrFun e 0
        · exact congrFun e 1
        · exact (congrFun e 2).trans (congrFun e 3))
      rw [← this]
      exact hadj a (congrFun e 2)
    · obtain ⟨a, ha⟩ := exists_face ((foot p).map permB₂) h
      have ha' : (face a).map permB₂ = foot p := by
        rw [ha]; exact Point.ext (funext fun i => congrArg (foot p).coord (by revert i; decide))
      refine ⟨μ g a, fun a' h' => ?_, fun a' h' => ?_⟩
      · have e := congrArg coord (ha'.trans h'.symm)
        rw [face_coord, (face_coords a).1] at e
        have : a = a' := Point.ext (funext fun i => by
          fin_cases i
          · exact congrFun e 0
          · exact congrFun e 1
          · exact (congrFun e 3).trans (congrFun e 2))
        rw [← this]
        exact (hadj a (congrFun e 3)).symm
      · refine congrArg (μ g) (face_injective (Point.ext (funext fun i => ?_)))
        have e := congrFun (congrArg coord (ha'.trans h'.symm)) (permB₂ i)
        rwa [map_coord, map_coord] at e
  choose q hq1 hq2 using hq
  -- Every point has a triangle under it.
  have hrep : ∀ p : Point (Fin 4) R 2, (∃ a, face a = foot p) ∨ ∃ a, (face a).map permB₂ = foot p := fun p => by
    rcases min_choice ((foot p).coord 2) ((foot p).coord 3) with h | h
    · obtain ⟨a, ha⟩ := exists_face ((foot p).map permB₂) (h.symm.trans (foot_bottom p))
      exact .inr ⟨a, by rw [ha]; exact Point.ext (funext fun i => congrArg (foot p).coord (by
        revert i; decide))⟩
    · exact .inl (exists_face _ (h.symm.trans (foot_bottom p)))
  have hne : ∀ p : Point (Fin 4) R 2, thick p ≠ 0 → (foot p).coord 0 ≠ 0 ∧ (foot p).coord 1 ≠ 0 := fun p hp => by
    have h0 := (foot p).nonneg 0
    have h1 := (foot p).nonneg 1
    rw [← thick_foot] at hp
    exact ⟨fun h => hp (by rw [h]; exact min_eq_left h1), fun h => hp (by rw [h]; exact min_eq_right h0)⟩
  -- What lies over a point where the tetrahedron has thickness.
  have hC : ∀ p : Point (Fin 4) R 2, thick p ≠ 0 → ∀ s a, μ s a = q p →
      (s = f ∧ face a = foot p) ∨ (s = g ∧ (face a).map permB₂ = foot p) := by
    intro p hp s a h
    obtain ⟨h0, h1⟩ := hne p hp
    rcases hrep p with ⟨b, hb⟩ | ⟨b, hb⟩
    · have e := congrArg coord hb
      rw [face_coord] at e
      have b0 : b.coord 0 ≠ 0 := fun h => h0 ((congrFun e 0).symm.trans h)
      have b1 : b.coord 1 ≠ 0 := fun h => h1 ((congrFun e 1).symm.trans h)
      have hh : μ f b = μ s a := (hq1 p b hb).symm.trans h.symm
      by_cases b2 : b.coord 2 = 0
      · have hb' : (face b).map permB₂ = foot p := by
          rw [← hb]
          refine Point.ext ?_
          rw [(face_coords b).1, face_coord, b2]
        rcases hμ.two (f, b) (g, b) (s, a) (hadj b b2) hh with h | h | h
        · exact absurd (congrArg Prod.fst h) hfg
        · obtain ⟨rfl, rfl⟩ := Prod.mk.inj h; exact .inl ⟨rfl, hb⟩
        · obtain ⟨rfl, rfl⟩ := Prod.mk.inj h; exact .inr ⟨rfl, hb'⟩
      · obtain ⟨rfl, rfl⟩ := hμ.one (fun i => by fin_cases i <;> assumption) hh
        exact .inl ⟨rfl, hb⟩
    · have e := congrArg coord hb
      rw [(face_coords b).1] at e
      have b0 : b.coord 0 ≠ 0 := fun h => h0 ((congrFun e 0).symm.trans h)
      have b1 : b.coord 1 ≠ 0 := fun h => h1 ((congrFun e 1).symm.trans h)
      have hh : μ g b = μ s a := (hq2 p b hb).symm.trans h.symm
      by_cases b2 : b.coord 2 = 0
      · have hb' : face b = foot p := by
          rw [← hb]
          refine Point.ext ?_
          rw [(face_coords b).1, face_coord, b2]
        rcases hμ.two (g, b) (f, b) (s, a) (hadj b b2).symm hh with h | h | h
        · exact absurd (congrArg Prod.fst h).symm hfg
        · obtain ⟨rfl, rfl⟩ := Prod.mk.inj h; exact .inr ⟨rfl, hb⟩
        · obtain ⟨rfl, rfl⟩ := Prod.mk.inj h; exact .inl ⟨rfl, hb'⟩
      · obtain ⟨rfl, rfl⟩ := hμ.one (fun i => by fin_cases i <;> assumption) hh
        exact .inr ⟨rfl, hb⟩
  have hqq' : ∀ p p' : Point (Fin 4) R 2, thick p ≠ 0 → q p = q p' → foot p = foot p' := fun p p' hp h => by
    rcases hrep p' with ⟨b, hb⟩ | ⟨b, hb⟩
    · rcases hC p hp f b ((hq1 p' b hb).symm.trans h.symm) with ⟨-, h'⟩ | ⟨h', -⟩
      · exact h'.symm.trans hb
      · exact absurd h' hfg
    · rcases hC p hp g b ((hq2 p' b hb).symm.trans h.symm) with ⟨h', -⟩ | ⟨-, h'⟩
      · exact absurd h'.symm hfg
      · exact h'.symm.trans hb
  have hqq : ∀ p p' : Point (Fin 4) R 2, q p = q p' → foot p = foot p' ∨ (thick p = 0 ∧ thick p' = 0) := fun p p' h => by
    by_cases hp : thick p = 0
    · by_cases hp' : thick p' = 0
      · exact .inr ⟨hp, hp'⟩
      · exact .inl (hqq' p' p hp' h.symm).symm
    · exact .inl (hqq' p p' hp h)
  have hthick : ∀ p p', q p = q p' → thick p = thick p' := fun p p' h => by
    rcases hqq p p' h with h | ⟨h, h'⟩
    · rw [← thick_foot, h, thick_foot]
    · rw [h, h']
  have hH : ∀ z, ∃ h, (∀ p, q p = z → h = thick p) ∧ ((∀ p, q p ≠ z) → h = 0) := fun z => by
    by_cases h : ∃ p, q p = z
    · obtain ⟨p, rfl⟩ := h
      exact ⟨thick p, fun p' h' => (hthick _ _ h').symm, fun h' => absurd rfl (h' p)⟩
    · exact ⟨0, fun p hp => absurd ⟨p, hp⟩ h, fun _ => rfl⟩
  choose H hH1 hH2 using hH
  have hother : ∀ s a, s ≠ f → s ≠ g → ∀ p, q p = μ s a → thick p = 0 := fun s a hf hg p hp => by
    by_contra h
    rcases hC p h s a hp.symm with h' | h'
    · exact hf h'.1
    · exact hg h'.1
  have hμ' : ∃ μ' : S → Point (Fin 3) R 2 → Z, (∀ a, μ' f a = q ((face a).map permT₁)) ∧
      (∀ a, μ' g a = q ((face a).map permT₀)) ∧ ∀ s a, s ≠ f → s ≠ g → μ' s a = μ s a :=
    ⟨fun s a => if s = f then q ((face a).map permT₁) else
      if s = g then q ((face a).map permT₀) else μ s a,
      fun a => if_pos rfl, fun a => (if_neg hfg.symm).trans (if_pos rfl),
      fun s a hf hg => (if_neg hf).trans (if_neg hg)⟩
  obtain ⟨μ', m1, m2, m3⟩ := hμ'
  refine ⟨q, H, μ', hq1, hq2, fun p => hH1 _ p rfl, hH2, fun s a hf hg => ?_, hqq, m1, m2, m3, ?_⟩
  · by_cases h : ∃ p, q p = μ s a
    · obtain ⟨p, hp⟩ := h
      rw [hH1 _ p hp]; exact hother s a hf hg p hp
    · exact hH2 _ fun p hp => h ⟨p, hp⟩
  -- The point of the top named by a point of the new triangles.
  let top : S × Point (Fin 3) R 2 → Point (Fin 4) R 2 → Prop := fun u p =>
    (u.1 = f ∧ (face u.2).map permT₁ = p) ∨ (u.1 = g ∧ (face u.2).map permT₀ = p)
  have minj : ∀ (σ : Equiv.Perm (Fin 4)) {a a' : Point (Fin 3) R 2},
      (face a).map σ = (face a').map σ → a = a' := fun σ a a' h =>
    face_injective (Point.ext (funext fun i => by
      have e := congrFun (congrArg coord h) (σ i)
      rwa [map_coord, map_coord] at e))
  have top_or : ∀ u : S × Point (Fin 3) R 2, (∃ p, top u p) ∨ (u.1 ≠ f ∧ u.1 ≠ g) := fun u => by
    by_cases hf : u.1 = f
    · exact .inl ⟨_, .inl ⟨hf, rfl⟩⟩
    · by_cases hg : u.1 = g
      · exact .inl ⟨_, .inr ⟨hg, rfl⟩⟩
      · exact .inr ⟨hf, hg⟩
  have top_eq : ∀ u p, top u p → μ' u.1 u.2 = q p := by
    rintro ⟨s, a⟩ p (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)
    · exact m1 a
    · exact m2 a
  have top_zero : ∀ u p, top u p → (u.1 = f ∧ p.coord 1 = 0) ∨ (u.1 = g ∧ p.coord 0 = 0) := by
    rintro ⟨s, a⟩ p (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)
    · exact .inl ⟨rfl, congrFun (face_coords a).2.1 1⟩
    · exact .inr ⟨rfl, congrFun (face_coords a).2.2 0⟩
  have top_min : ∀ u p, top u p → min (p.coord 2) (p.coord 3) = thick p := fun u p h => by
    have : min (p.coord 0) (p.coord 1) = 0 := by
      rcases top_zero u p h with ⟨-, h⟩ | ⟨-, h⟩
      · rw [h]; exact min_eq_right (p.nonneg 0)
      · rw [h]; exact min_eq_left (p.nonneg 1)
    rw [thick, this, zero_add]
  have top_inj : ∀ u v p, top u p → top v p → u.1 = v.1 → u = v := by
    rintro ⟨s, a⟩ ⟨s', a'⟩ p (⟨h1, h2⟩ | ⟨h1, h2⟩) (⟨h1', h2'⟩ | ⟨h1', h2'⟩) h
    · exact Prod.ext h (minj _ (h2.trans h2'.symm))
    · exact absurd (h1.symm.trans (h.trans h1')) hfg
    · exact absurd (h1'.symm.trans (h.symm.trans h1)) hfg
    · exact Prod.ext h (minj _ (h2.trans h2'.symm))
  -- Where the tetrahedron has thickness, the point of the top is determined.
  have top_uniq : ∀ u v p, top u p → thick p ≠ 0 → μ' u.1 u.2 = μ' v.1 v.2 → top v p := by
    intro u v p hu hp h
    rw [top_eq u p hu] at h
    rcases top_or v with ⟨p', hv⟩ | ⟨hf, hg⟩
    · rw [top_eq v p' hv] at h
      rwa [foot_ext (hqq' p p' hp h) (by rw [top_min u p hu, top_min v p' hv, hthick p p' h])]
    · rw [m3 _ _ hf hg] at h
      exact absurd (hother _ _ hf hg p h) hp
  have hone : ∀ s a p, (∀ i, a.coord i ≠ 0) → s ≠ f → s ≠ g → μ s a ≠ q p := by
    intro s a p ha hf hg h
    rcases hrep p with ⟨b, hb⟩ | ⟨b, hb⟩
    · exact hf (hμ.one ha (h.trans (hq1 p b hb))).1
    · exact hg (hμ.one ha (h.trans (hq2 p b hb))).1
  refine ⟨fun {s s' a a'} ha h => ?_, fun u v w huv huw => ?_, fun z => ?_⟩
  · rcases top_or (s, a) with ⟨p, hu⟩ | ⟨hf, hg⟩
    · have hp : thick p ≠ 0 ∧ (s = f → p.coord 0 ≠ 0) ∧ (s = g → p.coord 1 ≠ 0) := by
        have key : 0 < min (a.coord 0) (a.coord 1) := lt_min
          (lt_of_le_of_ne (a.nonneg 0) (ha 0).symm) (lt_of_le_of_ne (a.nonneg 1) (ha 1).symm)
        rw [← top_min _ _ hu]
        rcases hu with ⟨hs, rfl⟩ | ⟨hs, rfl⟩
        · rw [(face_coords a).2.1]
          exact ⟨key.ne', fun _ => ha 2, fun h => absurd (hs.symm.trans h) hfg⟩
        · rw [(face_coords a).2.2]
          exact ⟨key.ne', fun h => absurd (h.symm.trans hs) hfg, fun _ => ha 2⟩
      have hv := top_uniq (s, a) (s', a') p hu hp.1 h
      have hs : s = s' := by
        rcases top_zero _ _ hu with ⟨h1, h2⟩ | ⟨h1, h2⟩ <;>
          rcases top_zero _ _ hv with ⟨h1', h2'⟩ | ⟨h1', h2'⟩
        · exact h1.trans h1'.symm
        · exact absurd h2' (hp.2.1 h1)
        · exact absurd h2' (hp.2.2 h1)
        · exact h1.trans h1'.symm
      exact Prod.mk.inj (top_inj (s, a) (s', a') p hu hv hs)
    · rw [m3 s a hf hg] at h
      rcases top_or (s', a') with ⟨p, hv⟩ | ⟨hf', hg'⟩
      · exact absurd (h.trans (top_eq _ _ hv)) (hone s a p ha hf hg)
      · exact hμ.one ha (h.trans (m3 _ _ hf' hg'))
  · by_cases hD : ∃ p, top u p ∧ thick p ≠ 0
    · obtain ⟨p, hu, hp⟩ := hD
      have hv := top_uniq u v p hu hp huv
      have hw := top_uniq u w p hu hp huw
      rcases top_zero _ _ hu with ⟨h1, -⟩ | ⟨h1, -⟩ <;>
        rcases top_zero _ _ hv with ⟨h2, -⟩ | ⟨h2, -⟩ <;>
        rcases top_zero _ _ hw with ⟨h3, -⟩ | ⟨h3, -⟩
      · exact .inl (top_inj u v p hu hv (h1.trans h2.symm))
      · exact .inl (top_inj u v p hu hv (h1.trans h2.symm))
      · exact .inr (.inl (top_inj u w p hu hw (h1.trans h3.symm)))
      · exact .inr (.inr (top_inj v w p hv hw (h2.trans h3.symm)))
      · exact .inr (.inr (top_inj v w p hv hw (h2.trans h3.symm)))
      · exact .inr (.inl (top_inj u w p hu hw (h1.trans h3.symm)))
      · exact .inl (top_inj u v p hu hv (h1.trans h2.symm))
      · exact .inl (top_inj u v p hu hv (h1.trans h2.symm))
    · -- Where it has none, the new triangles have the points of the old ones.
      let link : S × Point (Fin 3) R 2 → S × Point (Fin 3) R 2 → Prop := fun u₀ u =>
        (u.1 ≠ f ∧ u.1 ≠ g ∧ u₀ = u) ∨ ∃ p, top u p ∧
          ((u₀.1 = f ∧ face u₀.2 = p) ∨ (u₀.1 = g ∧ (face u₀.2).map permB₂ = p))
      have hlink : ∀ u, (¬∃ p, top u p ∧ thick p ≠ 0) → ∃ u₀, link u₀ u ∧ μ' u.1 u.2 = μ u₀.1 u₀.2 := by
        intro u hu
        rcases top_or u with ⟨p, hp⟩ | ⟨hf, hg⟩
        · have ht : thick p = 0 := not_not.1 fun h => hu ⟨p, hp, h⟩
          have hfoot : foot p = p := foot_of_bottom ((top_min u p hp).trans ht)
          rcases hrep p with ⟨b, hb⟩ | ⟨b, hb⟩
          · exact ⟨(f, b), .inr ⟨p, hp, .inl ⟨rfl, hb.trans hfoot⟩⟩, (top_eq u p hp).trans (hq1 p b hb)⟩
          · exact ⟨(g, b), .inr ⟨p, hp, .inr ⟨rfl, hb.trans hfoot⟩⟩, (top_eq u p hp).trans (hq2 p b hb)⟩
        · exact ⟨u, .inl ⟨hf, hg, rfl⟩, m3 _ _ hf hg⟩
      have linj : ∀ u₀ u v, link u₀ u → link u₀ v → u = v := by
        rintro u₀ u v (⟨hf, hg, rfl⟩ | ⟨p, hu, h⟩) (⟨hf', hg', h1⟩ | ⟨p', hv, h'⟩)
        · exact h1
        · rcases h' with ⟨h', -⟩ | ⟨h', -⟩
          · exact absurd h' hf
          · exact absurd h' hg
        · rw [h1] at h
          rcases h with ⟨h, -⟩ | ⟨h, -⟩
          · exact absurd h hf'
          · exact absurd h hg'
        · have hpp : p = p' := by
            rcases h with ⟨h1, h2⟩ | ⟨h1, h2⟩ <;> rcases h' with ⟨h1', h2'⟩ | ⟨h1', h2'⟩
            · exact h2.symm.trans h2'
            · exact absurd (h1.symm.trans h1') hfg
            · exact absurd (h1'.symm.trans h1) hfg
            · exact h2.symm.trans h2'
          subst hpp
          have h23 : p.coord 3 = 0 ∨ p.coord 2 = 0 := by
            rcases h with ⟨-, rfl⟩ | ⟨-, rfl⟩
            · exact .inl rfl
            · exact .inr (congrFun (face_coords _).1 2)
          have h01 : ¬(p.coord 1 = 0 ∧ p.coord 0 = 0) := fun ⟨h1, h0⟩ => by
            have hs := p.sum_eq
            rw [Fin.sum_univ_four, h1, h0] at hs
            rcases h23 with h | h
            · exact (p.coord_lt_one 2).ne (by rw [← hs, h]; ring)
            · exact (p.coord_lt_one 3).ne (by rw [← hs, h]; ring)
          refine top_inj u v p hu hv ?_
          rcases top_zero _ _ hu with ⟨h1, h2⟩ | ⟨h1, h2⟩ <;>
            rcases top_zero _ _ hv with ⟨h1', h2'⟩ | ⟨h1', h2'⟩
          · exact h1.trans h1'.symm
          · exact absurd ⟨h2, h2'⟩ h01
          · exact absurd ⟨h2', h2⟩ h01
          · exact h1.trans h1'.symm
      have hD' : ∀ v, μ' u.1 u.2 = μ' v.1 v.2 → ¬∃ p, top v p ∧ thick p ≠ 0 :=
        fun v h ⟨p, hv, hp⟩ => hD ⟨p, top_uniq v u p hv hp h.symm, hp⟩
      obtain ⟨u₀, lu, eu⟩ := hlink u hD
      obtain ⟨v₀, lv, ev⟩ := hlink v (hD' v huv)
      obtain ⟨w₀, lw, ew⟩ := hlink w (hD' w huw)
      rcases hμ.two u₀ v₀ w₀ (eu.symm.trans (huv.trans ev)) (eu.symm.trans (huw.trans ew)) with
        h | h | h
      · exact .inl (linj u₀ u v lu (h ▸ lv))
      · exact .inr (.inl (linj u₀ u w lu (h ▸ lw)))
      · exact .inr (.inr (linj v₀ v w lv (h ▸ lw)))
  · obtain ⟨s, a, rfl⟩ := hμ.surj z
    have hlid : ∀ p, ∃ s a, μ' s a = q p := fun p => by
      have e : q (lid p) = q p := by
        rcases hrep p with ⟨b, hb⟩ | ⟨b, hb⟩
        · exact (hq1 _ b (hb.trans (foot_lid p).symm)).trans (hq1 p b hb).symm
        · exact (hq2 _ b (hb.trans (foot_lid p).symm)).trans (hq2 p b hb).symm
      rcases exists_lid p with ⟨b, hb⟩ | ⟨b, hb⟩
      · exact ⟨f, b, by rw [m1, hb, e]⟩
      · exact ⟨g, b, by rw [m2, hb, e]⟩
    by_cases hf : s = f
    · subst hf
      obtain ⟨s', a', h⟩ := hlid (face a)
      exact ⟨s', a', h.trans (hq1 _ a (foot_of_bottom (min_eq_right (a.nonneg 2))).symm)⟩
    · by_cases hg : s = g
      · subst hg
        obtain ⟨s', a', h⟩ := hlid ((face a).map permB₂)
        exact ⟨s', a', h.trans (hq2 _ a (foot_of_bottom (min_eq_left (a.nonneg 2))).symm)⟩
      · exact ⟨s, a, m3 s a hf hg⟩

end QOU.Core.SimplexGluing
