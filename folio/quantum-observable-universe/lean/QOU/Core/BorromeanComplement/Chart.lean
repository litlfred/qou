import QOU.Core.BorromeanComplement.Gluing
import QOU.Core.BorromeanComplement.Cube
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Algebra.Ring.Invertible

/-!
# The points of the octants and the points of the octahedra

A point `p` of the cube off the arcs, with signs `ε`, has a point `spotAt o ε p` in the octahedron `o`, where `o = false` for
`high p ≤ low p` and `o = true` for `low p ≤ high p` (`Good`). Its coordinates are `center p` and `axes p`.

* `rel_spotAt`: these points are glued if `p` is the same and the signs differ only where a side of `p` is zero.
* `rel_iff`: there are no other pairs of glued points.
-/

set_option autoImplicit false

namespace QOU.Core.BorromeanComplement

open QOU.Core.IdealGluingCombinatorics QOU.Core.SimplexGluing

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

section sixth

variable [Invertible (6 : K)]

/-- Half of the coordinate at the centre of the octahedron. -/
def center (p : Fin 3 → K) : K := ⅟(6 : K) * (3 * |low p - high p|)

/-- The coordinates on the axes of the octahedron. -/
def axes (p : Fin 3 → K) (i : Fin 3) : K := arc p i + ⅟(6 : K) * (4 * mid p)

omit [IsStrictOrderedRing K] in
theorem two_mul_center (p : Fin 3 → K) : 2 * center p = |low p - high p| := by
  rw [center]; linear_combination |low p - high p| * invOf_mul_self (6 : K)

omit [IsStrictOrderedRing K] in
theorem three_mul_axes (p : Fin 3 → K) (i : Fin 3) : 3 * axes p i = 3 * arc p i + 2 * mid p := by
  rw [axes]; linear_combination 2 * mid p * invOf_mul_self (6 : K)

/-- The octahedron `o` contains the point `p`. -/
def Good (o : Bool) (p : Fin 3 → K) : Prop := bif o then low p ≤ high p else high p ≤ low p

theorem isCoord {p : Fin 3 → K} (hp : InCube p) (ha : ∀ i, arc p i ≠ 1) : IsCoord (center p) (axes p) := by
  have hm := mid_nonneg hp
  have h0 : ∀ i, 0 ≤ axes p i := fun i => by linarith [three_mul_axes p i, arc_nonneg hp i]
  have hg : 0 ≤ center p := by linarith [two_mul_center p, abs_nonneg (low p - high p)]
  have hs : 2 * center p + (axes p 0 + axes p 1 + axes p 2) = 1 := by
    have h1 := low_add_high p
    have h2 : |low p - high p| + 2 * mid p = low p + high p := by
      rw [mid]
      rcases le_total (low p) (high p) with h | h
      · rw [min_eq_left h, abs_of_nonpos (by linarith)]; ring
      · rw [min_eq_right h, abs_of_nonneg (by linarith)]; ring
    linarith [two_mul_center p, three_mul_axes p 0, three_mul_axes p 1, three_mul_axes p 2]
  refine ⟨hg, h0, hs, fun i hi => ha i ?_⟩
  have a0 := h0 0; have a1 := h0 1; have a2 := h0 2
  have b0 := arc_nonneg hp 0; have b1 := arc_nonneg hp 1; have b2 := arc_nonneg hp 2
  have hm0 : mid p = 0 := by
    refine le_antisymm ?_ hm
    have e0 := three_mul_axes p 0; have e1 := three_mul_axes p 1; have e2 := three_mul_axes p 2
    fin_cases i
    · have hi : axes p 0 = 1 := hi
      linarith
    · have hi : axes p 1 = 1 := hi
      linarith
    · have hi : axes p 2 = 1 := hi
      linarith
  linarith [three_mul_axes p i]

/-- Where a side is zero, an axis coordinate is zero. -/
theorem axes_of_side {p : Fin 3 → K} (hp : InCube p) {i : Fin 3} (h : side p i = 0) :
    (Good false p ∧ axes p (i + 2) = 0) ∨ (Good true p ∧ axes p (i + 1) = 0) := by
  rcases mul_eq_zero.1 h with h | h
  · have hh : high p = 0 := by rw [high]; fin_cases i <;> first | (rw [show p 2 = 0 from h]; ring) | (rw [show p 0 = 0 from h]; ring) | (rw [show p 1 = 0 from h]; ring)
    refine Or.inl ⟨show high p ≤ low p from hh ▸ low_nonneg hp, ?_⟩
    rw [axes, mid, hh, min_eq_right (low_nonneg hp), arc, h]; ring
  · have hl : low p = 0 := by rw [low]; fin_cases i <;> first | (rw [show 1 - p 0 = 0 from h]; ring) | (rw [show 1 - p 1 = 0 from h]; ring) | (rw [show 1 - p 2 = 0 from h]; ring)
    refine Or.inr ⟨show low p ≤ high p from hl ▸ high_nonneg hp, ?_⟩
    have e : i + 1 + 2 = i := by fin_cases i <;> rfl
    rw [axes, mid, hl, min_eq_left (high_nonneg hp), arc, e, h]; ring

/-- Off the arcs, a side is zero where an axis coordinate is zero. -/
theorem side_of_axes {p : Fin 3 → K} (hp : InCube p) (ha : ∀ i, arc p i ≠ 1) {o : Bool} (ho : Good o p) {j : Fin 3}
    (h : axes p j = 0) : side p (signIndex o j) = 0 := by
  have hm := mid_nonneg hp
  have a0 := arc_nonneg hp j
  have e := three_mul_axes p j
  rw [h] at e
  have m0 : mid p = 0 := by linarith
  have a1 : p j * (1 - p (j + 2)) = 0 := by have : arc p j = 0 := by linarith
                                            exact this
  have e1 : j + 1 + 2 = j := by fin_cases j <;> rfl
  have e2 : j + 2 + 2 = j + 1 := by fin_cases j <;> rfl
  cases o
  · -- the octahedron at the origin
    have hh : p j * p (j + 1) * p (j + 2) = 0 := by
      have h1 : high p = 0 := by rw [mid, min_eq_right ho] at m0; exact m0
      rw [high] at h1; rw [← h1]
      fin_cases j
      · rfl
      · show p 1 * p 2 * p 0 = _; ring
      · show p 2 * p 0 * p 1 = _; ring
    show side p (j + 1) = 0
    rw [side, e1]
    rcases mul_eq_zero.1 a1 with h1 | h1
    · rw [h1, zero_mul]
    · have h2 : p (j + 2) = 1 := by linarith
      rw [h2, mul_one] at hh
      rcases mul_eq_zero.1 hh with h3 | h3
      · rw [h3, zero_mul]
      · exact absurd ((arc_eq_one hp (j + 2)).2 ⟨h2, by rw [e2]; exact h3⟩) (ha _)
  · -- the octahedron at infinity
    have hh : (1 - p j) * (1 - p (j + 1)) * (1 - p (j + 2)) = 0 := by
      have h1 : low p = 0 := by rw [mid, min_eq_left ho] at m0; exact m0
      rw [low] at h1; rw [← h1]
      fin_cases j
      · rfl
      · show (1 - p 1) * (1 - p 2) * (1 - p 0) = _; ring
      · show (1 - p 2) * (1 - p 0) * (1 - p 1) = _; ring
    show side p (j + 2) = 0
    rw [side, e2]
    rcases mul_eq_zero.1 a1 with h1 | h1
    · rw [h1, sub_zero, one_mul] at hh
      rcases mul_eq_zero.1 hh with h3 | h3
      · exact absurd ((arc_eq_one hp (j + 1)).2 ⟨by linarith, by rw [e1]; exact h1⟩) (ha _)
      · rw [h3, mul_zero]
    · rw [h1, mul_zero]

/-- **The point of the octahedron `o`** at a point of an octant. -/
def spotAt (o : Bool) (ε : Fin 3 → Bool) {p : Fin 3 → K} (h : IsCoord (center p) (axes p)) : Fin 8 × Point (Fin 4) K 2 :=
  (spot o ε, spotPoint (second o ε) h)

/-- The signs agree where the sides are not zero. -/
def Agree (p : Fin 3 → K) (ε ε' : Fin 3 → Bool) : Prop := ∀ i, side p i ≠ 0 → ε i = ε' i

theorem center_of_good {p : Fin 3 → K} (h : Good false p) (h' : Good true p) : center p = 0 := by
  rw [center, le_antisymm h' h, sub_self, abs_zero, mul_zero, mul_zero]

/-- **Points of an octant are glued as in the 3-sphere.** -/
theorem rel_spotAt {p : Fin 3 → K} (hp : InCube p) (h : IsCoord (center p) (axes p)) {o o' : Bool} (ho : Good o p) (ho' : Good o' p)
    {ε ε' : Fin 3 → Bool} (hε : Agree p ε ε') : Glue.Rel (Glue.ofGluing octGluing) (spotAt o ε h) (spotAt o' ε' h) := by
  -- the octahedron does not matter
  have top : ∀ (o o' : Bool), Good o p → Good o' p → ∀ ε, Glue.Rel (Glue.ofGluing octGluing) (spotAt o ε h) (spotAt o' ε h) := by
    intro o o' ho ho' ε
    cases o <;> cases o'
    · exact Glue.Rel.refl _
    · exact rel_top ε h (center_of_good ho ho')
    · exact (rel_top ε h (center_of_good ho' ho)).symm
    · exact Glue.Rel.refl _
  -- one sign
  have one : ∀ i, ∀ ε ε' : Fin 3 → Bool, Agree p ε ε' → (∀ k, k ≠ i → ε k = ε' k) →
      Glue.Rel (Glue.ofGluing octGluing) (spotAt o ε h) (spotAt o ε' h) := by
    intro i ε ε' ha hk
    by_cases hi : side p i = 0
    · rcases axes_of_side hp hi with ⟨g, hj⟩ | ⟨g, hj⟩
      · have e : signIndex false (i + 2) = i := by fin_cases i <;> rfl
        exact ((top _ _ ho g ε).trans (rel_flip false (i + 2) (by rw [e]; exact hk) h hj)).trans (top _ _ g ho ε')
      · have e : signIndex true (i + 1) = i := by fin_cases i <;> rfl
        exact ((top _ _ ho g ε).trans (rel_flip true (i + 1) (by rw [e]; exact hk) h hj)).trans (top _ _ g ho ε')
    · have : ε = ε' := funext fun k => by
        by_cases hk' : k = i
        · rw [hk']; exact ha i hi
        · exact hk k hk'
      rw [this]; exact Glue.Rel.refl _
  have h1 := one 0 ε ![ε' 0, ε 1, ε 2] (fun i hi => by fin_cases i <;> first | rfl | exact hε _ hi)
    (fun k hk => by fin_cases k <;> first | rfl | exact absurd rfl hk)
  have h2 := one 1 ![ε' 0, ε 1, ε 2] ![ε' 0, ε' 1, ε 2] (fun i hi => by fin_cases i <;> first | rfl | exact hε _ hi)
    (fun k hk => by fin_cases k <;> first | rfl | exact absurd rfl hk)
  have h3 := one 2 ![ε' 0, ε' 1, ε 2] ε' (fun i hi => by fin_cases i <;> first | rfl | exact hε _ hi)
    (fun k hk => by fin_cases k <;> first | rfl | exact absurd rfl hk)
  exact ((h1.trans h2).trans h3).trans (top _ _ ho ho' ε')

/-- The signs from the tetrahedron and the end of the axis. -/
theorem eq_of_spot {o o' : Bool} {ε ε' : Fin 3 → Bool} (h : spot o ε = spot o' ε') :
    o = o' ∧ ∀ i, i ≠ signIndex o 0 → ε i = ε' i := by
  have key : ∀ o o' a b c a' b' c' : Bool, spot o ![a, b, c] = spot o' ![a', b', c'] →
      o = o' ∧ ∀ i, i ≠ signIndex o 0 → (![a, b, c] : Fin 3 → Bool) i = (![a', b', c'] : Fin 3 → Bool) i := by decide
  have e : ∀ ε : Fin 3 → Bool, ε = ![ε 0, ε 1, ε 2] := fun ε => by funext i; fin_cases i <;> rfl
  rw [e ε, e ε'] at h ⊢
  exact key _ _ _ _ _ _ _ _ h

theorem second_congr {o : Bool} {ε ε' : Fin 3 → Bool} (h : ∀ i, i ≠ signIndex o 0 → ε i = ε' i) (h' : second o ε = second o ε') :
    ε = ε' := by
  have key : ∀ o a b c a' b' c' : Bool, (∀ i, i ≠ signIndex o 0 → (![a, b, c] : Fin 3 → Bool) i = (![a', b', c'] : Fin 3 → Bool) i) →
      second o ![a, b, c] = second o ![a', b', c'] → (![a, b, c] : Fin 3 → Bool) = ![a', b', c'] := by decide
  have e : ∀ ε : Fin 3 → Bool, ε = ![ε 0, ε 1, ε 2] := fun ε => by funext i; fin_cases i <;> rfl
  rw [e ε, e ε'] at h h' ⊢
  exact key _ _ _ _ _ _ _ h h'

/-- **The point of the octant from the point of the octahedron.** -/
theorem eq_of_spotAt {p q : Fin 3 → K} (hp : InCube p) (hq : InCube q) (ha : ∀ i, arc p i ≠ 1)
    (h : IsCoord (center p) (axes p)) (h' : IsCoord (center q) (axes q)) {o o' : Bool} (ho : Good o p) (ho' : Good o' q)
    {ε ε' : Fin 3 → Bool} (e : spotAt o ε h = spotAt o' ε' h') : p = q ∧ Agree p ε ε' := by
  obtain ⟨rfl, h1⟩ := eq_of_spot (congrArg Prod.fst e)
  have hc : ∀ i, coords (second o ε) (center p) (axes p) i = coords (second o ε') (center q) (axes q) i :=
    fun i => congrFun (congrArg (fun y => (y.2 : Point (Fin 4) K 2).coord) e) i
  have c1 : axes p 1 = axes q 1 := hc 2
  have c2 : axes p 2 = axes q 2 := hc 3
  have p0 := h.nonneg 0
  have q0 := h'.nonneg 0
  have hsp := h.sum
  have hsq := h'.sum
  have c0 : axes p 0 = axes q 0 ∧ (axes p 0 ≠ 0 → second o ε = second o ε') := by
    have d0 := hc 0
    have d1 := hc 1
    cases e1 : second o ε <;> cases e2 : second o ε' <;> rw [e1, e2] at d0 d1
    · have d0 : axes p 0 + center p = axes q 0 + center q := d0
      have d1 : center p = center q := d1
      exact ⟨by linarith, fun _ => rfl⟩
    · have d0 : axes p 0 + center p = center q := d0
      have d1 : center p = axes q 0 + center q := d1
      exact ⟨by linarith, fun hn => absurd (by linarith) hn⟩
    · have d0 : center p = axes q 0 + center q := d0
      have d1 : axes p 0 + center p = center q := d1
      exact ⟨by linarith, fun hn => absurd (by linarith) hn⟩
    · have d0 : center p = center q := d0
      have d1 : axes p 0 + center p = axes q 0 + center q := d1
      exact ⟨by linarith, fun _ => rfl⟩
  have hg : center p = center q := by linarith [c0.1]
  have hax : ∀ i, axes p i = axes q i := fun i => by
    fin_cases i
    exacts [c0.1, c1, c2]
  refine ⟨eq_of_collapse hp hq ?_ (fun i => ?_) ha, fun i hi => ?_⟩
  · have hg' : |low p - high p| = |low q - high q| := by
      rw [← two_mul_center, ← two_mul_center, hg]
    cases o
    · have a : high p ≤ low p := ho
      have b : high q ≤ low q := ho'
      rwa [abs_of_nonneg (by linarith), abs_of_nonneg (by linarith)] at hg'
    · have a : low p ≤ high p := ho
      have b : low q ≤ high q := ho'
      rw [abs_of_nonpos (by linarith), abs_of_nonpos (by linarith)] at hg'
      linarith
  · have := hax i
    linear_combination 3 * this - three_mul_axes p i + three_mul_axes q i
  · by_cases hi' : i = signIndex o 0
    · have hn : axes p 0 ≠ 0 := fun h0 => hi (hi' ▸ side_of_axes hp ha ho h0)
      rw [second_congr h1 (c0.2 hn)]
    · exact h1 i hi'

/-- **One step of the gluing stays at the same point of the 3-sphere.** -/
theorem exists_spotAt_of_step {p : Fin 3 → K} (hp : InCube p) (ha : ∀ i, arc p i ≠ 1) (h : IsCoord (center p) (axes p)) {o : Bool}
    (ho : Good o p) {ε : Fin 3 → Bool} {y : Fin 8 × Point (Fin 4) K 2}
    (hy : Glue.Step (Glue.ofGluing octGluing) (spotAt o ε h) y) :
    ∃ (o' : Bool) (ε' : Fin 3 → Bool), Good o' p ∧ Agree p ε ε' ∧ y = spotAt o' ε' h := by
  generalize hx : spotAt o ε h = x at hy
  obtain @⟨t, t', k, σ, x, ⟨ht, hσ⟩, hk⟩ := hy
  obtain ⟨rfl, rfl⟩ := Prod.mk.inj hx
  have hσ' : σ = Equiv.swap 0 1 := Equiv.ext fun v => by
    rw [← hσ v]
    exact (by decide : ∀ v : Fin 4, (![1, 0, 2, 3] : Fin 4 → Fin 4) v = Equiv.swap 0 1 v) v
  have hk : coords (second o ε) (center p) (axes p) k = 0 := hk
  -- the new point
  have new : ∀ (o' : Bool) (ε' : Fin 3 → Bool), (octGluing.partner (spot o ε) k).1 = spot o' ε' →
      (∀ i, coords (second o ε) (center p) (axes p) (Equiv.swap 0 1 i) = coords (second o' ε') (center p) (axes p) i) →
      ((t', (spotPoint (second o ε) h).map σ) : Fin 8 × Point (Fin 4) K 2) = spotAt o' ε' h := by
    intro o' ε' h1 h2
    refine Prod.ext (ht.symm.trans h1) ?_
    ext i
    rw [hσ']
    show coords (second o ε) (center p) (axes p) ((Equiv.swap (0 : Fin 4) 1).symm i) = _
    rw [Equiv.symm_swap]
    exact h2 i
  -- the combinatorics of the faces
  have key : ∀ (o a b c : Bool), let ε : Fin 3 → Bool := ![a, b, c]
      let fl : Fin 3 → Fin 3 → Bool := fun j i => if i = signIndex o j then !ε i else ε i
      (∀ j : Fin 3, j ≠ 0 → second o (fl j) = !second o ε ∧ (octGluing.partner (spot o ε) (j.castSucc + 1)).1 = spot o (fl j)) ∧
      (second (!o) ε = !second o ε ∧ (octGluing.partner (spot o ε) (bif second o ε then 0 else 1)).1 = spot (!o) ε) ∧
      ((octGluing.partner (spot o ε) (bif second o ε then 1 else 0)).1 = spot (!o) (fl 0)) := by decide
  have hε : ε = ![ε 0, ε 1, ε 2] := by funext i; fin_cases i <;> rfl
  obtain ⟨k1, ⟨k2, k3⟩, k4⟩ := key o (ε 0) (ε 1) (ε 2)
  rw [← hε] at k1 k2 k3 k4
  let fl : Fin 3 → Fin 3 → Bool := fun j i => if i = signIndex o j then !ε i else ε i
  have hfl : ∀ j, axes p j = 0 → Agree p ε (fl j) := fun j hj i hi => by
    have : i ≠ signIndex o j := fun e => hi (e ▸ side_of_axes hp ha ho hj)
    exact (if_neg this).symm
  have side : ∀ j : Fin 3, j ≠ 0 → k = j.castSucc + 1 → axes p j = 0 →
      ∃ (o' : Bool) (ε' : Fin 3 → Bool), Good o' p ∧ Agree p ε ε' ∧
        ((t', (spotPoint (second o ε) h).map σ) : Fin 8 × Point (Fin 4) K 2) = spotAt o' ε' h := by
    intro j hj hkj h0
    refine ⟨o, fl j, ho, hfl j h0, new _ _ (hkj ▸ (k1 j hj).2) fun i => ?_⟩
    rw [(k1 j hj).1, coords_swap]
  -- the other octahedron
  have opp : center p = 0 → Good (!o) p := fun e => by
    have : low p = high p := by
      exact sub_eq_zero.1 (abs_eq_zero.1 (by rw [← two_mul_center, e, mul_zero]))
    cases o
    · exact this.le
    · exact this.ge
  have g0 := h.g_nonneg
  have a0 := h.nonneg 0
  have face0 : k = (bif second o ε then 0 else 1) → center p = 0 →
      ∃ (o' : Bool) (ε' : Fin 3 → Bool), Good o' p ∧ Agree p ε ε' ∧
        ((t', (spotPoint (second o ε) h).map σ) : Fin 8 × Point (Fin 4) K 2) = spotAt o' ε' h := by
    intro hk' h0
    refine ⟨!o, ε, opp h0, fun _ _ => rfl, new _ _ (hk' ▸ k3) fun i => ?_⟩
    rw [k2, coords_swap]
  have face1 : k = (bif second o ε then 1 else 0) → center p = 0 → axes p 0 = 0 →
      ∃ (o' : Bool) (ε' : Fin 3 → Bool), Good o' p ∧ Agree p ε ε' ∧
        ((t', (spotPoint (second o ε) h).map σ) : Fin 8 × Point (Fin 4) K 2) = spotAt o' ε' h := by
    intro hk' h0 h1
    refine ⟨!o, fl 0, opp h0, hfl 0 h1, new _ _ (hk' ▸ k4) fun i => ?_⟩
    rw [← coords_swap]
    have : ∀ s, coords s (center p) (axes p) i = coords false (center p) (axes p) i := fun s => by
      rw [coords, coords, h0, h1]
      cases s <;> fin_cases i <;> simp
    rw [this, this (second _ _)]
  fin_cases k
  · rcases Bool.eq_false_or_eq_true (second o ε) with e | e
    · have hk : center p = 0 := by rw [e] at hk; exact hk
      exact face0 (by rw [e]; rfl) hk
    · have hk : axes p 0 + center p = 0 := by rw [e] at hk; exact hk
      exact face1 (by rw [e]; rfl) (by linarith) (by linarith)
  · rcases Bool.eq_false_or_eq_true (second o ε) with e | e
    · have hk : axes p 0 + center p = 0 := by rw [e] at hk; exact hk
      exact face1 (by rw [e]; rfl) (by linarith) (by linarith)
    · have hk : center p = 0 := by rw [e] at hk; exact hk
      exact face0 (by rw [e]; rfl) hk
  · exact side 1 (by decide) rfl hk
  · exact side 2 (by decide) rfl hk

omit [IsStrictOrderedRing K] [Invertible (6 : K)] in
/-- The steps of the gluing go both ways. -/
theorem step_symm {x y : Fin 8 × Point (Fin 4) K 2} (h : Glue.Step (Glue.ofGluing octGluing) x y) :
    Glue.Step (Glue.ofGluing octGluing) y x := by
  obtain @⟨t, t', k, σ, x, ⟨ht, hσ⟩, hk⟩ := h
  obtain ⟨-, h1, h2, h3, -⟩ := octGluing_wellFormed
  have e : (x.map σ).map σ.symm = x := by
    ext i
    show x.coord (σ.symm (σ.symm.symm i)) = x.coord i
    rw [Equiv.symm_symm, Equiv.symm_apply_apply]
  have := Glue.Step.mk (G := Glue.ofGluing octGluing) (t := t') (t' := t) (k := σ k) (σ := σ.symm) (p := x.map σ)
    ⟨by rw [← ht, ← hσ, h2]; exact congrArg Prod.fst (h1 t k), fun v => by
      obtain ⟨w, rfl⟩ := σ.surjective v
      rw [Equiv.symm_apply_apply, ← ht, ← hσ k, ← hσ w, h2]
      exact h3 t k w⟩ (by rw [Point.map_coord]; exact hk)
  rwa [e] at this

/-- **Only equal points of the 3-sphere are glued.** -/
theorem agree_of_rel {p q : Fin 3 → K} (hp : InCube p) (hq : InCube q) (ha : ∀ i, arc p i ≠ 1)
    (h : IsCoord (center p) (axes p)) (h' : IsCoord (center q) (axes q)) {o o' : Bool} (ho : Good o p) (ho' : Good o' q)
    {ε ε' : Fin 3 → Bool} (e : Glue.Rel (Glue.ofGluing octGluing) (spotAt o ε h) (spotAt o' ε' h')) : p = q ∧ Agree p ε ε' := by
  have key : ∀ {x y : Fin 8 × Point (Fin 4) K 2}, Glue.Rel (Glue.ofGluing octGluing) x y →
      (∀ o ε, Good o p → x = spotAt o ε h → ∃ o' ε', Good o' p ∧ Agree p ε ε' ∧ y = spotAt o' ε' h) ∧
      (∀ o ε, Good o p → y = spotAt o ε h → ∃ o' ε', Good o' p ∧ Agree p ε ε' ∧ x = spotAt o' ε' h) := by
    intro x y hxy
    induction hxy with
    | rel x y hs =>
      exact ⟨fun o ε hg hx => exists_spotAt_of_step hp ha h hg (hx ▸ hs),
        fun o ε hg hy => exists_spotAt_of_step hp ha h hg (hy ▸ step_symm hs)⟩
    | refl x => exact ⟨fun o ε hg hx => ⟨o, ε, hg, fun _ _ => rfl, hx⟩, fun o ε hg hx => ⟨o, ε, hg, fun _ _ => rfl, hx⟩⟩
    | symm x y _ ih => exact ⟨ih.2, ih.1⟩
    | trans x y z _ _ ih1 ih2 =>
      constructor
      · intro o ε hg hx
        obtain ⟨o1, ε1, g1, a1, e1⟩ := ih1.1 o ε hg hx
        obtain ⟨o2, ε2, g2, a2, e2⟩ := ih2.1 o1 ε1 g1 e1
        exact ⟨o2, ε2, g2, fun i hi => (a1 i hi).trans (a2 i hi), e2⟩
      · intro o ε hg hx
        obtain ⟨o1, ε1, g1, a1, e1⟩ := ih2.2 o ε hg hx
        obtain ⟨o2, ε2, g2, a2, e2⟩ := ih1.2 o1 ε1 g1 e1
        exact ⟨o2, ε2, g2, fun i hi => (a1 i hi).trans (a2 i hi), e2⟩
  obtain ⟨o1, ε1, g1, a1, e1⟩ := (key e).1 o ε ho rfl
  obtain ⟨rfl, a2⟩ := eq_of_spotAt hp hq ha h h' g1 ho' e1.symm
  exact ⟨rfl, fun i hi => (a1 i hi).trans (a2 i hi)⟩

end sixth

/-- **Every point of a tetrahedron** is given by an octahedron, signs and coordinates. -/
theorem exists_coord (x : Point (Fin 4) K 2) (s : Bool) (hs : bif s then x.coord 0 ≤ x.coord 1 else x.coord 1 ≤ x.coord 0) :
    ∃ h : IsCoord (bif s then x.coord 0 else x.coord 1) ![bif s then x.coord 1 - x.coord 0 else x.coord 0 - x.coord 1, x.coord 2, x.coord 3],
      x = spotPoint s h := by
  have hsum := x.sum_eq
  rw [Fin.sum_univ_four] at hsum
  have n0 := x.nonneg 0; have n1 := x.nonneg 1; have n2 := x.nonneg 2; have n3 := x.nonneg 3
  -- no coordinate is one
  have hone : ∀ i, x.coord i ≠ 1 := by
    intro i hi
    have hc := x.card
    have : (Finset.univ.filter fun j => x.coord j ≠ 0) ⊆ {i} := by
      intro j hj
      rw [Finset.mem_filter] at hj
      rw [Finset.mem_singleton]
      by_contra hij
      refine hj.2 ?_
      fin_cases i <;> fin_cases j <;> first | exact absurd rfl hij | skip
      all_goals simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Fin.isValue] at hi ⊢; linarith
    have := Finset.card_le_card this
    rw [Finset.card_singleton] at this
    omega
  have h : IsCoord (bif s then x.coord 0 else x.coord 1) ![bif s then x.coord 1 - x.coord 0 else x.coord 0 - x.coord 1, x.coord 2, x.coord 3] := by
    cases s
    · have hs : x.coord 1 ≤ x.coord 0 := hs
      refine ⟨n1, fun i => ?_, ?_, fun i => ?_⟩
      · fin_cases i
        exacts [sub_nonneg.2 hs, n2, n3]
      · show 2 * x.coord 1 + (x.coord 0 - x.coord 1 + x.coord 2 + x.coord 3) = 1; linarith
      · fin_cases i
        exacts [fun e => hone 0 (by have e : x.coord 0 - x.coord 1 = 1 := e; linarith), hone 2, hone 3]
    · have hs : x.coord 0 ≤ x.coord 1 := hs
      refine ⟨n0, fun i => ?_, ?_, fun i => ?_⟩
      · fin_cases i
        exacts [sub_nonneg.2 hs, n2, n3]
      · show 2 * x.coord 0 + (x.coord 1 - x.coord 0 + x.coord 2 + x.coord 3) = 1; linarith
      · fin_cases i
        exacts [fun e => hone 1 (by have e : x.coord 1 - x.coord 0 = 1 := e; linarith), hone 2, hone 3]
  refine ⟨h, ?_⟩
  ext i
  show _ = coords s _ _ i
  fin_cases i <;> cases s <;> simp [coords]

/-- Every tetrahedron and every end of its axis has its signs. -/
theorem exists_signs (t : Fin 8) (s : Bool) : ∃ (o : Bool) (ε : Fin 3 → Bool), spot o ε = t ∧ second o ε = s := by
  have : ∀ (t : Fin 8) (s : Bool), ∃ o a b c : Bool, spot o ![a, b, c] = t ∧ second o ![a, b, c] = s := by decide
  obtain ⟨o, a, b, c, h⟩ := this t s
  exact ⟨o, _, h⟩

end QOU.Core.BorromeanComplement
