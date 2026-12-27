import QOU.Core.FigureEightTable
import QOU.Core.SimplexGluing

/-!
# The gluing of two octahedra for the Borromean rings

Two octahedra are cut along the axis `w 0` into four tetrahedra each. The tetrahedron `cell o b c` belongs to the octahedron `o` (`false` at the
origin, `true` at infinity). Its vertices are the two ends of the axis, the vertex `w 1` with the sign `b` and the vertex `w 2` with the
sign `c`; the vertex number `0` is the end with the sign `o + b + c`. With these numbers all 32 pairings of faces
exchange the vertices `0` and `1` and keep `2` and `3` (`octGluing`).

An octant of the 3-sphere has three signs `ε`. In the octahedron `o` the sign of the axis `w j` is `ε (j + 1)` for `o = false` and `ε (j + 2)` for
`o = true`, so the octahedra are glued with a rotation of the faces. `spot o ε` is the tetrahedron and `spotPoint` is the point with the
coordinates `c j` on the axes and `2 g` at the centre. Two such points are glued if `g = 0` and only the octahedron changes
(`rel_top`), or if `c j = 0` and only the sign of the axis `w j` changes (`rel_flip`).
-/

set_option autoImplicit false

namespace QOU.Core.BorromeanComplement

open QOU.Core.IdealGluingCombinatorics QOU.Core.SimplexGluing

/-- **The gluing of the eight tetrahedra.** -/
def octGluing : Gluing 8 where
  partner := ![![(5, 1), (4, 0), (2, 2), (1, 3)], ![(6, 1), (7, 0), (3, 2), (0, 3)], ![(4, 1), (5, 0), (0, 2), (3, 3)],
    ![(7, 1), (6, 0), (1, 2), (2, 3)], ![(0, 1), (2, 0), (6, 2), (5, 3)], ![(2, 1), (0, 0), (7, 2), (4, 3)],
    ![(3, 1), (1, 0), (4, 2), (7, 3)], ![(1, 1), (3, 0), (5, 2), (6, 3)]]
  perm := fun _ _ => ![1, 0, 2, 3]

theorem octGluing_wellFormed : octGluing.WellFormed := by decide

/-- The number of a tetrahedron. -/
def cell (o b c : Bool) : Fin 8 := bif o then (bif b then (bif c then 7 else 6) else (bif c then 5 else 4)) else
  (bif b then (bif c then 3 else 2) else (bif c then 1 else 0))

/-- The sign of the axis `w j` of the octahedron `o` in the octant `ε`. -/
def axisSign (o : Bool) (ε : Fin 3 → Bool) (j : Fin 3) : Bool := bif o then ε (j + 2) else ε (j + 1)

/-- The tetrahedron of the octahedron `o` in the octant `ε`. -/
def spot (o : Bool) (ε : Fin 3 → Bool) : Fin 8 := cell o (axisSign o ε 1) (axisSign o ε 2)

/-- Is the end of the axis `w 0` in the octant `ε` the vertex `1` (and not `0`)? -/
def second (o : Bool) (ε : Fin 3 → Bool) : Bool := xor (axisSign o ε 0) (xor o (xor (axisSign o ε 1) (axisSign o ε 2)))

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Coordinates of a point of the bipyramid off the vertices of the equator. -/
structure IsCoord (g : R) (c : Fin 3 → R) : Prop where
  g_nonneg : 0 ≤ g
  nonneg : ∀ i, 0 ≤ c i
  sum : 2 * g + (c 0 + c 1 + c 2) = 1
  ne_one : ∀ i, c i ≠ 1

/-- The four coordinates in a tetrahedron. -/
def coords (s : Bool) (g : R) (c : Fin 3 → R) : Fin 4 → R := ![bif s then g else c 0 + g, bif s then c 0 + g else g, c 1, c 2]

/-- **The point of a tetrahedron** with given coordinates. -/
def spotPoint (s : Bool) {g : R} {c : Fin 3 → R} (h : IsCoord g c) : Point (Fin 4) R 2 where
  coord := coords s g c
  nonneg i := by
    have h0 := h.g_nonneg
    have h1 := add_nonneg (h.nonneg 0) h0
    fin_cases i <;> cases s <;> first | exact h0 | exact h1 | exact h.nonneg _
  sum_eq := by
    rw [Fin.sum_univ_four, ← h.sum]
    cases s
    · show c 0 + g + g + c 1 + c 2 = _; ring
    · show g + (c 0 + g) + c 1 + c 2 = _; ring
  card := by
    by_contra hc
    -- otherwise only one coordinate is not zero, and it is one
    have h1 : (Finset.univ.filter fun i => coords s g c i ≠ 0).card ≤ 1 := by omega
    rw [Finset.card_le_one] at h1
    have h2 : ∀ i j, i ≠ j → coords s g c i = 0 ∨ coords s g c j = 0 := by
      intro i j hij
      by_contra hn
      push_neg at hn
      exact hij (h1 i (by simp [hn.1]) j (by simp [hn.2]))
    have g0 := h.g_nonneg
    have c0 := h.nonneg 0; have c1 := h.nonneg 1; have c2 := h.nonneg 2
    have hs := h.sum
    have a01 : c 0 + g = 0 ∨ g = 0 := by
      cases s
      · exact h2 0 1 (by decide)
      · exact (h2 0 1 (by decide)).symm
    have hg : g = 0 := by rcases a01 with e | e <;> linarith
    subst hg
    have a02 : c 0 = 0 ∨ c 1 = 0 := by
      cases s
      · have := h2 0 2 (by decide); simpa [coords] using this
      · have := h2 1 2 (by decide); simpa [coords] using this
    have a03 : c 0 = 0 ∨ c 2 = 0 := by
      cases s
      · have := h2 0 3 (by decide); simpa [coords] using this
      · have := h2 1 3 (by decide); simpa [coords] using this
    have a23 : c 1 = 0 ∨ c 2 = 0 := h2 2 3 (by decide)
    rcases a02 with e | e
    · rcases a23 with e' | e'
      · exact h.ne_one 2 (by rw [e, e'] at hs; linarith)
      · exact h.ne_one 1 (by rw [e, e'] at hs; linarith)
    · rcases a03 with e' | e'
      · exact h.ne_one 2 (by rw [e, e'] at hs; linarith)
      · exact h.ne_one 0 (by rw [e, e'] at hs; linarith)

omit [IsStrictOrderedRing R] in
/-- One step of the gluing: a face exchanges the vertices `0` and `1`. -/
theorem step_of_partner {t t' : Fin 8} {k : Fin 4} (ht : (octGluing.partner t k).1 = t') {p q : Point (Fin 4) R 2}
    (hk : p.coord k = 0) (hq : ∀ i, q.coord i = p.coord (Equiv.swap 0 1 i)) :
    Glue.Rel (Glue.ofGluing octGluing) (t, p) (t', q) := by
  have e : q = p.map (Equiv.swap 0 1) := by
    ext i
    rw [hq]
    show _ = p.coord ((Equiv.swap (0 : Fin 4) 1).symm i)
    rw [Equiv.symm_swap]
  rw [e]
  refine Relation.EqvGen.rel _ _ (Glue.Step.mk ⟨ht, fun v => ?_⟩ hk)
  exact (by decide : ∀ v : Fin 4, (![1, 0, 2, 3] : Fin 4 → Fin 4) v = Equiv.swap 0 1 v) v

omit [LinearOrder R] [IsStrictOrderedRing R] in
theorem coords_swap (s : Bool) (g : R) (c : Fin 3 → R) (i : Fin 4) :
    coords (!s) g c i = coords s g c (Equiv.swap 0 1 i) := by
  fin_cases i <;> cases s <;> rfl

/-- **The two octahedra meet** where the coordinate `g` of the centre is zero. -/
theorem rel_top (ε : Fin 3 → Bool) {g : R} {c : Fin 3 → R} (h : IsCoord g c) (hg : g = 0) :
    Glue.Rel (Glue.ofGluing octGluing) (spot false ε, spotPoint (second false ε) h)
      (spot true ε, spotPoint (second true ε) h) := by
  have key : ∀ e0 e1 e2 : Bool, let ε : Fin 3 → Bool := ![e0, e1, e2]
      second true ε = !second false ε ∧
        (octGluing.partner (spot false ε) (bif second false ε then 0 else 1)).1 = spot true ε := by decide
  have hε : ε = ![ε 0, ε 1, ε 2] := by funext i; fin_cases i <;> rfl
  obtain ⟨k1, k2⟩ := key (ε 0) (ε 1) (ε 2)
  rw [← hε] at k1 k2
  refine step_of_partner k2 ?_ fun i => ?_
  · show coords _ g c _ = 0
    cases second false ε <;> exact hg
  · show coords (second true ε) g c i = _
    rw [k1]; exact coords_swap _ g c i

/-- The index of the sign of the axis `w j` of the octahedron `o`. -/
def signIndex (o : Bool) (j : Fin 3) : Fin 3 := bif o then j + 2 else j + 1

/-- **Crossing a plane of an octahedron** changes one sign. -/
theorem rel_flip (o : Bool) {ε ε' : Fin 3 → Bool} (j : Fin 3) (hε : ∀ i, i ≠ signIndex o j → ε i = ε' i) {g : R} {c : Fin 3 → R}
    (h : IsCoord g c) (hj : c j = 0) :
    Glue.Rel (Glue.ofGluing octGluing) (spot o ε, spotPoint (second o ε) h) (spot o ε', spotPoint (second o ε') h) := by
  by_cases hs : ε (signIndex o j) = ε' (signIndex o j)
  · have : ε = ε' := funext fun i => by
      by_cases hi : i = signIndex o j
      · rw [hi, hs]
      · exact hε i hi
    rw [this]; exact Glue.Rel.refl _
  have hs' : ε' (signIndex o j) = !ε (signIndex o j) := by
    revert hs; cases ε (signIndex o j) <;> cases ε' (signIndex o j) <;> decide
  have he : ε' = fun i => if i = signIndex o j then !ε i else ε i := funext fun i => by
    by_cases hi : i = signIndex o j
    · rw [if_pos hi, hi, hs']
    · rw [if_neg hi, hε i hi]
  have key : ∀ (o : Bool) (j : Fin 3) (e0 e1 e2 : Bool), let ε : Fin 3 → Bool := ![e0, e1, e2]
      let ε' : Fin 3 → Bool := fun i => if i = signIndex o j then !ε i else ε i
      second o ε' = !second o ε ∧ (j = 0 → spot o ε = spot o ε') ∧
        (j ≠ 0 → (octGluing.partner (spot o ε) (j.castSucc + 1)).1 = spot o ε') := by decide
  have hε' : ε = ![ε 0, ε 1, ε 2] := by funext i; fin_cases i <;> rfl
  obtain ⟨k1, k2, k3⟩ := key o j (ε 0) (ε 1) (ε 2)
  rw [← hε', ← he] at k1 k2 k3
  by_cases h0 : j = 0
  · subst h0
    rw [← k2 rfl]
    have : spotPoint (second o ε') h = spotPoint (second o ε) h := by
      ext i
      show coords (second o ε') g c i = coords (second o ε) g c i
      rw [k1]
      fin_cases i <;> cases second o ε <;> simp [coords, hj]
    rw [this]; exact Glue.Rel.refl _
  · refine step_of_partner (k3 h0) ?_ fun i => ?_
    · fin_cases j
      · exact absurd rfl h0
      · exact hj
      · exact hj
    · show coords (second o ε') g c i = _
      rw [k1]; exact coords_swap _ g c i

end QOU.Core.BorromeanComplement
