import QOU.Core.FlipDrawing
import QOU.Core.LayeredGluing.Surface
import QOU.Core.Pillowcase

/-!
# The surfaces between the layers, drawn by straight triangles on the pillowcase

In the basis `a = (1, 0)`, `b = (0, 1)` the tetrahedron `c` of a layer lies over the square with the corners `(c, 0)` and `(c + 1, 1)`. The two squares
together contain every orbit of the group of the pillowcase, so the four triangles below the layer are a triangulation of the pillowcase
without its corners.

* `tile c`: the place of a point of the tetrahedron `c` in its square. It depends only on `foot`.
* `letterMap L`, `letterEquiv L`: the change of the basis at a letter `L`. The letter `false` has the new basis `(a - b, b)` and the letter `true` has `(a, b - a)`.
* `wordEquiv w m`: the product of the changes of the basis for the first `m` letters. It acts on the pillowcase, by `word_rel`.
* `pillow_letter`: a triangle above a layer has the same place as the triangle below the next one, drawn in the new basis.
* `upper_drawn`: the triangles above a layer are determined by those below it.
* `draw`: the triangles below a layer. `draw_not_corner`, `exists_draw`, `draw_rel`, `rel_of_draw`: they do not meet the corners, they cover every
  other orbit, and two points are over the same orbit exactly when they are glued by `base`.
-/

set_option autoImplicit false

namespace QOU.Core.LayeredGluing

open QOU.Core.SimplexGluing QOU.Core.SimplexGluing.Point

variable {R : Type*} [CommRing R]

/-- The square under a tetrahedron. -/
def tile (c : Fin 2) (p : Fin 4 → R) : R × R := (![0, 1] c + p 1 + p 3, p 1 + p 2)

/-- The change of the basis at a letter. -/
def letterMap (L : Bool) (x : R × R) : R × R := bif L then (x.1 - x.2, x.2) else (x.1, x.2 - x.1)

/-- The triangles below a layer. -/
def draw (s : Fin 4) (a : Fin 3 → R) : R × R :=
  ![(a 1, a 1 + a 2), (a 1 + a 2, a 1), (1 + a 1, a 1 + a 2), (1 + a 1 + a 2, a 1)] s

/-- The change of the basis at a letter, with its inverse. -/
def letterEquiv (L : Bool) : R × R ≃ R × R where
  toFun := letterMap L
  invFun x := bif L then (x.1 + x.2, x.2) else (x.1, x.2 + x.1)
  left_inv x := by cases L <;> simp [letterMap]
  right_inv x := by cases L <;> simp [letterMap]

/-- **The linear map of the first `m` letters** of a word: the product of the maps `letterMap (w 0)`, …, `letterMap (w (m - 1))` in this order,
so the last one acts first. -/
def wordEquiv (w : ℕ → Bool) : ℕ → (R × R ≃ R × R)
  | 0 => Equiv.refl _
  | m + 1 => (letterEquiv (w m)).trans (wordEquiv w m)

/-- The orbits of the group of the pillowcase go to orbits, and integral points to integral points. -/
theorem letter_rel (L : Bool) : (∀ {x y : R × R}, PillowRel x y → PillowRel (letterEquiv L x) (letterEquiv L y)) ∧
    (∀ {x y : R × R}, PillowRel x y → PillowRel ((letterEquiv L).symm x) ((letterEquiv L).symm y)) ∧
    (∀ m n : ℤ, ∃ m' n' : ℤ, letterEquiv L ((m : R), (n : R)) = ((m' : R), (n' : R))) ∧
    ∀ m n : ℤ, ∃ m' n' : ℤ, (letterEquiv L).symm ((m : R), (n : R)) = ((m' : R), (n' : R)) := by
  cases L
  · refine ⟨fun {x y} h => ?_, fun {x y} h => ?_, fun m n => ⟨m, n - m, ?_⟩, fun m n => ⟨m, n + m, ?_⟩⟩
    · have := PillowRel.linear 1 0 (-1) 1 h
      push_cast at this
      change PillowRel (x.1, x.2 - x.1) (y.1, y.2 - y.1)
      simpa only [one_mul, zero_mul, add_zero, neg_mul, neg_add_eq_sub] using this
    · have := PillowRel.linear 1 0 1 1 h
      push_cast at this
      change PillowRel (x.1, x.2 + x.1) (y.1, y.2 + y.1)
      convert this using 2 <;> ring
    · exact Prod.ext rfl (Int.cast_sub _ _).symm
    · exact Prod.ext rfl (Int.cast_add _ _).symm
  · refine ⟨fun {x y} h => ?_, fun {x y} h => ?_, fun m n => ⟨m - n, n, ?_⟩, fun m n => ⟨m + n, n, ?_⟩⟩
    · have := PillowRel.linear 1 (-1) 0 1 h
      push_cast at this
      change PillowRel (x.1 - x.2, x.2) (y.1 - y.2, y.2)
      simpa only [one_mul, zero_mul, zero_add, neg_mul, ← sub_eq_add_neg] using this
    · have := PillowRel.linear 1 1 0 1 h
      push_cast at this
      change PillowRel (x.1 + x.2, x.2) (y.1 + y.2, y.2)
      simpa only [one_mul, zero_mul, zero_add] using this
    · exact Prod.ext (Int.cast_sub _ _).symm rfl
    · exact Prod.ext (Int.cast_add _ _).symm rfl

@[inherit_doc letter_rel]
theorem word_rel (w : ℕ → Bool) (m : ℕ) : (∀ {x y : R × R}, PillowRel x y → PillowRel (wordEquiv w m x) (wordEquiv w m y)) ∧
    (∀ {x y : R × R}, PillowRel x y → PillowRel ((wordEquiv w m).symm x) ((wordEquiv w m).symm y)) ∧
    (∀ i j : ℤ, ∃ i' j' : ℤ, wordEquiv w m ((i : R), (j : R)) = ((i' : R), (j' : R))) ∧
    ∀ i j : ℤ, ∃ i' j' : ℤ, (wordEquiv w m).symm ((i : R), (j : R)) = ((i' : R), (j' : R)) := by
  induction m with
  | zero => exact ⟨fun h => h, fun h => h, fun i j => ⟨i, j, rfl⟩, fun i j => ⟨i, j, rfl⟩⟩
  | succ m ih =>
    obtain ⟨h1, h2, h3, h4⟩ := ih
    obtain ⟨l1, l2, l3, l4⟩ := letter_rel (R := R) (w m)
    refine ⟨fun h => h1 (l1 h), fun h => l2 (h2 h), fun i j => ?_, fun i j => ?_⟩
    · obtain ⟨i', j', e⟩ := l3 i j
      obtain ⟨i'', j'', e'⟩ := h3 i' j'
      exact ⟨i'', j'', (congrArg (wordEquiv w m) e).trans e'⟩
    · obtain ⟨i', j', e⟩ := h4 i j
      obtain ⟨i'', j'', e'⟩ := l4 i' j'
      exact ⟨i'', j'', (congrArg (letterEquiv (w m)).symm e).trans e'⟩

variable [LinearOrder R] [IsStrictOrderedRing R]

theorem tile_foot (c : Fin 2) {p p' : Point (Fin 4) R 2} (h : foot p = foot p') : tile c p.coord = tile c p'.coord := by
  have key : ∀ p : Point (Fin 4) R 2, tile c p.coord = tile c (foot p).coord := fun p => by
    refine Prod.ext ?_ ?_
    · change _ + p.coord 1 + p.coord 3 = _ + (p.coord 1 + min (p.coord 2) (p.coord 3)) + (p.coord 3 - min (p.coord 2) (p.coord 3))
      ring
    · change p.coord 1 + p.coord 2 = (p.coord 1 + min (p.coord 2) (p.coord 3)) + (p.coord 2 - min (p.coord 2) (p.coord 3))
      ring
  rw [key p, key p', h]

theorem draw_eq (s : Fin 4) (a : Point (Fin 3) R 2) : draw s a.coord = tile (half s) ((face a).map (lowP s)).coord := by
  refine Prod.ext ?_ ?_ <;> fin_cases s
  · change a.coord 1 = 0 + a.coord 1 + 0; ring
  · change a.coord 1 + a.coord 2 = 0 + a.coord 1 + a.coord 2; ring
  · change 1 + a.coord 1 = 1 + a.coord 1 + 0; ring
  · rfl
  · rfl
  · change a.coord 1 = a.coord 1 + 0; ring
  · rfl
  · change a.coord 1 = a.coord 1 + 0; ring

/-- **A triangle above a layer is the triangle below the next one**, drawn in the new basis. -/
theorem pillow_letter (L : Bool) (s : Fin 4) (a : Point (Fin 3) R 2) :
    PillowRel (letterMap L (draw (slot L s) (a.map (name L s)).coord)) (tile (half s) ((face a).map (upP s)).coord) := by
  have hs : a.coord 0 + a.coord 1 + a.coord 2 = 1 := by rw [← Fin.sum_univ_three]; exact a.sum_eq
  have four : ∀ s : Fin 4, s = 0 ∨ s = 1 ∨ s = 2 ∨ s = 3 := by decide
  cases L <;> rcases four s with rfl | rfl | rfl | rfl
  · refine ⟨0, 0, .inl ⟨?_, ?_⟩⟩
    · change 0 + 0 + a.coord 1 = a.coord 1 + 2 * ((0 : ℤ) : R); push_cast; ring
    · change 0 + a.coord 0 = a.coord 1 + a.coord 0 - a.coord 1 + 2 * ((0 : ℤ) : R); push_cast; ring
  · refine ⟨1, 0, .inr ⟨?_, ?_⟩⟩
    · change 0 + a.coord 2 + a.coord 1 = -(1 + a.coord 0) + 2 * ((1 : ℤ) : R); push_cast; linear_combination hs
    · change a.coord 2 + a.coord 0 = -(a.coord 0 + a.coord 1 - (1 + a.coord 0)) + 2 * ((0 : ℤ) : R); push_cast; linear_combination hs
  · refine ⟨1, 0, .inr ⟨?_, ?_⟩⟩
    · change 1 + 0 + a.coord 1 = -(a.coord 2 + a.coord 0) + 2 * ((1 : ℤ) : R); push_cast; linear_combination hs
    · change 0 + a.coord 0 = -(a.coord 2 - (a.coord 2 + a.coord 0)) + 2 * ((0 : ℤ) : R); push_cast; ring
  · refine ⟨0, 1, .inl ⟨?_, ?_⟩⟩
    · change 1 + a.coord 2 + a.coord 1 = 1 + a.coord 2 + a.coord 1 + 2 * ((0 : ℤ) : R); push_cast; ring
    · change a.coord 2 + a.coord 0 = a.coord 2 - (1 + a.coord 2 + a.coord 1) + 2 * ((1 : ℤ) : R); push_cast; linear_combination hs
  · refine ⟨0, 0, .inl ⟨?_, ?_⟩⟩
    · change 0 + 0 + a.coord 1 = a.coord 0 + a.coord 1 - a.coord 0 + 2 * ((0 : ℤ) : R); push_cast; ring
    · change 0 + a.coord 0 = a.coord 0 + 2 * ((0 : ℤ) : R); push_cast; ring
  · refine ⟨0, 0, .inl ⟨?_, ?_⟩⟩
    · change 0 + a.coord 2 + a.coord 1 = 1 + a.coord 2 - (a.coord 2 + a.coord 0) + 2 * ((0 : ℤ) : R); push_cast; linear_combination hs
    · change a.coord 2 + a.coord 0 = a.coord 2 + a.coord 0 + 2 * ((0 : ℤ) : R); push_cast; ring
  · refine ⟨0, 0, .inl ⟨?_, ?_⟩⟩
    · change 1 + 0 + a.coord 1 = 1 + a.coord 0 + a.coord 1 - a.coord 0 + 2 * ((0 : ℤ) : R); push_cast; ring
    · change 0 + a.coord 0 = a.coord 0 + 2 * ((0 : ℤ) : R); push_cast; ring
  · refine ⟨1, 0, .inl ⟨?_, ?_⟩⟩
    · change 1 + a.coord 2 + a.coord 1 = a.coord 2 - (a.coord 2 + a.coord 0) + 2 * ((1 : ℤ) : R); push_cast; linear_combination hs
    · change a.coord 2 + a.coord 0 = a.coord 2 + a.coord 0 + 2 * ((0 : ℤ) : R); push_cast; ring

/-- **The triangles above a layer are given by the triangles below it**, if the maps of the tetrahedra depend only on the foot of a point. -/
theorem upper_drawn {X Z : Type*} {v : Fin 2 → Point (Fin 4) R 2 → X} (hv : ∀ c p p', foot p = foot p' → v c p = v c p') (k : X → Z) (F : R × R → Z)
    (h : ∀ s a, k (lower v s a) = F (draw s a.coord)) (s : Fin 4) (a : Point (Fin 3) R 2) :
    k (upper v s a) = F (tile (half s) ((face a).map (upP s)).coord) := by
  have ft : ∀ p : Point (Fin 4) R 2, foot (foot p) = foot p := fun p => foot_of_bottom (foot_bottom p)
  have h1 := (flipMaps_layer v).1.drawn (hv 0) k (σ := fun p => F (tile 0 p.coord)) (fun p => congrArg F (tile_foot 0 (ft p)))
    (fun a => (h 0 a).trans (congrArg F (draw_eq 0 a))) fun a => (h 1 a).trans (congrArg F (draw_eq 1 a))
  have h2 := (flipMaps_layer v).2.drawn (hv 1) k (σ := fun p => F (tile 1 p.coord)) (fun p => congrArg F (tile_foot 1 (ft p)))
    (fun a => (h 2 a).trans (congrArg F (draw_eq 2 a))) fun a => (h 3 a).trans (congrArg F (draw_eq 3 a))
  have four : ∀ s : Fin 4, s = 0 ∨ s = 1 ∨ s = 2 ∨ s = 3 := by decide
  rcases four s with rfl | rfl | rfl | rfl
  · exact h1.1 a
  · exact h1.2 a
  · exact h2.1 a
  · exact h2.2 a

/-- The bounds for a point of a triangle. -/
theorem draw_bounds (s : Fin 4) (a : Point (Fin 3) R 2) : 0 ≤ (draw s a.coord).1 ∧ (draw s a.coord).1 ≤ 2 ∧ 0 ≤ (draw s a.coord).2 ∧
    (draw s a.coord).2 ≤ 1 ∧ ((draw s a.coord).2 = 0 ∨ (draw s a.coord).2 = 1 →
      (0 < (draw s a.coord).1 ∧ (draw s a.coord).1 < 1) ∨ (1 < (draw s a.coord).1 ∧ (draw s a.coord).1 < 2)) := by
  have hs : a.coord 0 + a.coord 1 + a.coord 2 = 1 := by rw [← Fin.sum_univ_three]; exact a.sum_eq
  have h0 := a.nonneg 0
  have h1 := a.nonneg 1
  have h2 := a.nonneg 2
  have l0 := a.coord_lt_one 0
  have l1 := a.coord_lt_one 1
  have l2 := a.coord_lt_one 2
  have four : ∀ s : Fin 4, s = 0 ∨ s = 1 ∨ s = 2 ∨ s = 3 := by decide
  rcases four s with rfl | rfl | rfl | rfl
  · change 0 ≤ a.coord 1 ∧ a.coord 1 ≤ 2 ∧ 0 ≤ a.coord 1 + a.coord 2 ∧ a.coord 1 + a.coord 2 ≤ 1 ∧
      (a.coord 1 + a.coord 2 = 0 ∨ a.coord 1 + a.coord 2 = 1 → (0 < a.coord 1 ∧ a.coord 1 < 1) ∨ _)
    refine ⟨h1, by linarith, by linarith, by linarith, fun h => .inl ⟨?_, l1⟩⟩
    rcases h with h | h <;> linarith
  · change 0 ≤ a.coord 1 + a.coord 2 ∧ a.coord 1 + a.coord 2 ≤ 2 ∧ 0 ≤ a.coord 1 ∧ a.coord 1 ≤ 1 ∧
      (a.coord 1 = 0 ∨ a.coord 1 = 1 → (0 < a.coord 1 + a.coord 2 ∧ a.coord 1 + a.coord 2 < 1) ∨ _)
    refine ⟨by linarith, by linarith, by linarith, by linarith, fun h => .inl ?_⟩
    rcases h with h | h <;> constructor <;> linarith
  · change 0 ≤ 1 + a.coord 1 ∧ 1 + a.coord 1 ≤ 2 ∧ 0 ≤ a.coord 1 + a.coord 2 ∧ a.coord 1 + a.coord 2 ≤ 1 ∧
      (a.coord 1 + a.coord 2 = 0 ∨ a.coord 1 + a.coord 2 = 1 → _ ∨ (1 < 1 + a.coord 1 ∧ 1 + a.coord 1 < 2))
    refine ⟨by linarith, by linarith, by linarith, by linarith, fun h => .inr ?_⟩
    rcases h with h | h <;> constructor <;> linarith
  · change 0 ≤ 1 + a.coord 1 + a.coord 2 ∧ 1 + a.coord 1 + a.coord 2 ≤ 2 ∧ 0 ≤ a.coord 1 ∧ a.coord 1 ≤ 1 ∧
      (a.coord 1 = 0 ∨ a.coord 1 = 1 → _ ∨ (1 < 1 + a.coord 1 + a.coord 2 ∧ 1 + a.coord 1 + a.coord 2 < 2))
    refine ⟨by linarith, by linarith, by linarith, by linarith, fun h => .inr ?_⟩
    rcases h with h | h <;> constructor <;> linarith

/-- The triangles do not meet the corners. -/
theorem draw_not_corner (s : Fin 4) (a : Point (Fin 3) R 2) : ¬∃ m n : ℤ, draw s a.coord = ((m : R), (n : R)) := by
  rintro ⟨m, n, h⟩
  obtain ⟨-, -, h2, h3, h4⟩ := draw_bounds s a
  rw [h] at h2 h3 h4
  dsimp only at h2 h3 h4
  have n0 : 0 ≤ n := by exact_mod_cast h2
  have n1 : n ≤ 1 := by exact_mod_cast h3
  rcases h4 (by obtain rfl | rfl : n = 0 ∨ n = 1 := by omega
                · exact .inl Int.cast_zero
                · exact .inr Int.cast_one) with ⟨h5, h6⟩ | ⟨h5, h6⟩
  · have : 0 < m := by exact_mod_cast h5
    have : m < 1 := by exact_mod_cast h6
    omega
  · have : 1 < m := by exact_mod_cast h5
    have : m < 2 := by exact_mod_cast h6
    omega

/-- **The triangles cover the two squares**, without the corners. -/
theorem exists_draw_eq {x : R × R} (hx : ¬∃ m n : ℤ, x = ((m : R), (n : R))) (h0 : 0 ≤ x.1) (h1 : x.1 ≤ 2) (h2 : 0 ≤ x.2)
    (h3 : x.2 ≤ 1) : ∃ s, ∃ a : Point (Fin 3) R 2, draw s a.coord = x := by
  obtain ⟨x, y⟩ := x
  dsimp only at h0 h1 h2 h3
  -- One square.
  have key : ∀ c : ℤ, (c : R) ≤ x → x ≤ c + 1 → ∃ (t : Bool) (a : Point (Fin 3) R 2),
      x = c + (bif t then a.coord 1 + a.coord 2 else a.coord 1) ∧ y = bif t then a.coord 1 else a.coord 1 + a.coord 2 := by
    intro c c0 c1
    have hc : ∀ m n : ℤ, x = m → y = n → False := fun m n h h' => hx ⟨m, n, Prod.ext h h'⟩
    have ne0 : x = c → y ≠ 0 := fun h h' => hc c 0 h (by rw [h', Int.cast_zero])
    have ne1 : x = c + 1 → y ≠ 1 := fun h h' => hc (c + 1) 1 (by rw [h]; push_cast; rfl) (by rw [h', Int.cast_one])
    have ne2 : x = c → y ≠ 1 := fun h h' => hc c 1 h (by rw [h', Int.cast_one])
    have ne3 : x = c + 1 → y ≠ 0 := fun h h' => hc (c + 1) 0 (by rw [h]; push_cast; rfl) (by rw [h', Int.cast_zero])
    have lt : ∀ {p q : R}, p ≤ q → (p = q → False) → p < q := fun h h' => lt_of_le_of_ne h h'
    rcases le_total (x - c) y with h | h
    · refine ⟨false, ofLt ![1 - y, x - c, y - (x - c)] (fun i => ?_) (by rw [Fin.sum_univ_three]; change 1 - y + (x - c) + (y - (x - c)) = 1; ring)
        (fun i => ?_), ?_, ?_⟩
      · fin_cases i
        · exact sub_nonneg.2 h3
        · exact sub_nonneg.2 c0
        · exact sub_nonneg.2 h
      · fin_cases i
        · exact lt (by change 1 - y ≤ 1; linarith) fun e => by
            change 1 - y = 1 at e
            exact ne0 (by linarith) (by linarith)
        · exact lt (by change x - c ≤ 1; linarith) fun e => by
            change x - c = 1 at e
            exact ne1 (by linarith) (by linarith)
        · exact lt (by change y - (x - c) ≤ 1; linarith) fun e => by
            change y - (x - c) = 1 at e
            exact ne2 (by linarith) (by linarith)
      · change x = c + (x - c); ring
      · change y = x - c + (y - (x - c)); ring
    · refine ⟨true, ofLt ![1 - (x - c), y, x - c - y] (fun i => ?_) (by rw [Fin.sum_univ_three]; change 1 - (x - c) + y + (x - c - y) = 1; ring)
        (fun i => ?_), ?_, ?_⟩
      · fin_cases i
        · change 0 ≤ 1 - (x - c); linarith
        · exact h2
        · exact sub_nonneg.2 h
      · fin_cases i
        · exact lt (by change 1 - (x - c) ≤ 1; linarith) fun e => by
            change 1 - (x - c) = 1 at e
            exact ne0 (by linarith) (by linarith)
        · exact lt (by change y ≤ 1; linarith) fun e => by
            change y = 1 at e
            exact ne1 (by linarith) (by linarith)
        · exact lt (by change x - c - y ≤ 1; linarith) fun e => by
            change x - c - y = 1 at e
            exact ne3 (by linarith) (by linarith)
      · change x = c + (y + (x - c - y)); ring
      · rfl
  rcases le_total x 1 with h | h
  · obtain ⟨t, a, e1, e2⟩ := key 0 (by push_cast; exact h0) (by push_cast; linarith)
    rw [Int.cast_zero, zero_add] at e1
    cases t
    · exact ⟨0, a, Prod.ext e1.symm e2.symm⟩
    · exact ⟨1, a, Prod.ext e1.symm e2.symm⟩
  · obtain ⟨t, a, e1, e2⟩ := key 1 (by push_cast; exact h) (by push_cast; linarith)
    rw [Int.cast_one] at e1
    cases t
    · exact ⟨2, a, Prod.ext e1.symm e2.symm⟩
    · exact ⟨3, a, Prod.ext ((add_assoc _ _ _).trans e1.symm) e2.symm⟩

/-- **The triangles cover every orbit** except the corners. -/
theorem exists_draw [FloorRing R] {x : R × R} (hx : ¬∃ m n : ℤ, x = ((m : R), (n : R))) :
    ∃ s, ∃ a : Point (Fin 3) R 2, PillowRel (draw s a.coord) x := by
  obtain ⟨y, h, h1, h2, h3⟩ := PillowRel.exists_mem_triangle x
  have hc : ∀ z : R × R, PillowRel x z → ¬∃ m n : ℤ, z = ((m : R), (n : R)) := by
    rintro z hz ⟨m, n, rfl⟩
    exact hx (Pillowcase.isCorner_mk.1 ⟨m, n, Pillowcase.mk_eq_iff.2 hz⟩)
  rcases le_total y.2 1 with h4 | h4
  · obtain ⟨s, a, e⟩ := exists_draw_eq (hc y h) h1 (by linarith) h2 h4
    exact ⟨s, a, e ▸ h.symm⟩
  · have h' : PillowRel y (2 - y.1, 2 - y.2) := ⟨1, 1, .inr ⟨by push_cast; ring, by push_cast; ring⟩⟩
    obtain ⟨s, a, e⟩ := exists_draw_eq (hc _ (h.trans h')) (by change 0 ≤ 2 - y.1; linarith) (by change 2 - y.1 ≤ 2; linarith)
      (by change 0 ≤ 2 - y.2; linarith) (by change 2 - y.2 ≤ 1; linarith)
    exact ⟨s, a, e ▸ (h.trans h').symm⟩

/-- Glued points are over the same orbit. -/
theorem draw_rel {s s' : Fin 4} {k : Fin 3} {σ : Equiv.Perm (Fin 3)} (h : base s k s' σ) {a : Point (Fin 3) R 2} (ha : a.coord k = 0) :
    PillowRel (draw s a.coord) (draw s' (a.map σ).coord) := by
  have hs : a.coord 0 + a.coord 1 + a.coord 2 = 1 := by rw [← Fin.sum_univ_three]; exact a.sum_eq
  -- It is enough to go from the triangles `0` and `1` to `2` and `3`, and along the edges of the slope `d`.
  have half1 : ∀ s : Fin 4, s = 0 ∨ s = 1 → ∀ (k : Fin 3) (a : Point (Fin 3) R 2), a.coord 0 + a.coord 1 + a.coord 2 = 1 → a.coord k = 0 →
      PillowRel (draw s a.coord) (draw (baseFun s k).1 (a.map (baseFun s k).2).coord) := by
    rintro s hs k a hsum ha
    rcases hs with rfl | rfl <;> rcases (by decide : ∀ k : Fin 3, k = 0 ∨ k = 1 ∨ k = 2) k with rfl | rfl | rfl
    · refine ⟨1, 1, .inr ⟨?_, ?_⟩⟩
      · change 1 + a.coord 2 = -a.coord 1 + 2 * ((1 : ℤ) : R); push_cast; linarith
      · change a.coord 2 + a.coord 1 = -(a.coord 1 + a.coord 2) + 2 * ((1 : ℤ) : R); push_cast; linarith
    · refine ⟨1, 0, .inl ⟨?_, ?_⟩⟩
      · change 1 + a.coord 2 + a.coord 0 = a.coord 1 + 2 * ((1 : ℤ) : R); push_cast; linarith
      · change a.coord 2 = a.coord 1 + a.coord 2 + 2 * ((0 : ℤ) : R); push_cast; linarith
    · refine ⟨0, 0, .inl ⟨?_, ?_⟩⟩
      · change a.coord 1 + a.coord 2 = a.coord 1 + 2 * ((0 : ℤ) : R); push_cast; linarith
      · change a.coord 1 = a.coord 1 + a.coord 2 + 2 * ((0 : ℤ) : R); push_cast; linarith
    · refine ⟨0, 0, .inl ⟨?_, ?_⟩⟩
      · change 1 + a.coord 0 = a.coord 1 + a.coord 2 + 2 * ((0 : ℤ) : R); push_cast; linarith
      · change a.coord 0 + a.coord 1 = a.coord 1 + 2 * ((0 : ℤ) : R); push_cast; linarith
    · refine ⟨1, 0, .inr ⟨?_, ?_⟩⟩
      · change 1 + a.coord 1 + a.coord 0 = -(a.coord 1 + a.coord 2) + 2 * ((1 : ℤ) : R); push_cast; linarith
      · change a.coord 1 = -a.coord 1 + 2 * ((0 : ℤ) : R); push_cast; linarith
    · refine ⟨0, 0, .inl ⟨?_, ?_⟩⟩
      · change a.coord 1 = a.coord 1 + a.coord 2 + 2 * ((0 : ℤ) : R); push_cast; linarith
      · change a.coord 1 + a.coord 2 = a.coord 1 + 2 * ((0 : ℤ) : R); push_cast; linarith
  obtain ⟨rfl, rfl⟩ := Prod.mk.inj h
  rcases (by decide : ∀ (s : Fin 4) (k : Fin 3), (s = 0 ∨ s = 1) ∨ ((baseFun s k).1 = 0 ∨ (baseFun s k).1 = 1) ∨ k = 2) s k with h1 | h1 | rfl
  · exact half1 s h1 k a hs ha
  · have hb : (a.map (baseFun s k).2).coord ((baseFun s k).2 k) = 0 := (map_coord _ _ _).trans ha
    have := half1 _ h1 _ _ (by rw [← Fin.sum_univ_three]; exact Point.sum_eq _) hb
    have e := (by decide : ∀ s k, baseFun (baseFun s k).1 ((baseFun s k).2 k) = (s, (baseFun s k).2⁻¹)) s k
    rw [e] at this
    have ea : (a.map (baseFun s k).2).map (baseFun s k).2⁻¹ = a :=
      Point.ext (funext fun i => congrArg a.coord ((baseFun s k).2.symm_apply_apply i))
    rw [ea] at this
    exact this.symm
  · rcases (by decide : ∀ s : Fin 4, s = 0 ∨ s = 1 ∨ s = 2 ∨ s = 3) s with rfl | rfl | rfl | rfl
    · exact half1 0 (.inl rfl) 2 a hs ha
    · exact half1 1 (.inr rfl) 2 a hs ha
    · refine ⟨0, 0, .inl ⟨?_, ?_⟩⟩
      · change 1 + a.coord 1 + a.coord 2 = 1 + a.coord 1 + 2 * ((0 : ℤ) : R); push_cast; linarith
      · change a.coord 1 = a.coord 1 + a.coord 2 + 2 * ((0 : ℤ) : R); push_cast; linarith
    · refine ⟨0, 0, .inl ⟨?_, ?_⟩⟩
      · change 1 + a.coord 1 = 1 + a.coord 1 + a.coord 2 + 2 * ((0 : ℤ) : R); push_cast; linarith
      · change a.coord 1 + a.coord 2 = a.coord 1 + 2 * ((0 : ℤ) : R); push_cast; linarith

/-- Two points of the triangles over the same orbit: they are equal, or on the two sides of the two squares, or on a side that is folded. -/
theorem draw_cases {s s' : Fin 4} {a a' : Point (Fin 3) R 2} (h : PillowRel (draw s a.coord) (draw s' a'.coord)) :
    (draw s' a'.coord).2 = (draw s a.coord).2 ∧ ((draw s' a'.coord).1 = (draw s a.coord).1 ∨
    ((draw s' a'.coord).1 = 0 ∧ (draw s a.coord).1 = 2) ∨ ((draw s' a'.coord).1 = 2 ∧ (draw s a.coord).1 = 0) ∨
    ((draw s' a'.coord).1 + (draw s a.coord).1 = 2 ∧ ((draw s a.coord).2 = 0 ∨ (draw s a.coord).2 = 1))) := by
  obtain ⟨x0, x1, y0, y1, hx⟩ := draw_bounds s a
  obtain ⟨x0', x1', y0', y1', hx'⟩ := draw_bounds s' a'
  have cast : ∀ {i j : ℤ}, (i : R) < j → i < j := fun h => Int.cast_lt.1 h
  obtain ⟨m, n, ⟨h1, h2⟩ | ⟨h1, h2⟩⟩ := h
  · have b1 : n < 1 := cast (by push_cast; linarith)
    have b2 : -1 < n := cast (by push_cast; linarith)
    have a1 : m < 2 := cast (by push_cast; linarith)
    have a2 : -2 < m := cast (by push_cast; linarith)
    obtain rfl : n = 0 := by omega
    push_cast at h2
    refine ⟨by linarith, ?_⟩
    obtain rfl | rfl | rfl : m = -1 ∨ m = 0 ∨ m = 1 := by omega
    · push_cast at h1
      exact .inr (.inl ⟨by linarith, by linarith⟩)
    · push_cast at h1
      exact .inl (by linarith)
    · push_cast at h1
      exact .inr (.inr (.inl ⟨by linarith, by linarith⟩))
  · have b1 : n < 2 := cast (by push_cast; linarith)
    have b2 : -1 < n := cast (by push_cast; linarith)
    have a1 : m < 3 := cast (by push_cast; linarith)
    have a2 : -1 < m := cast (by push_cast; linarith)
    have hy : (draw s a.coord).2 = (draw s' a'.coord).2 ∧ ((draw s a.coord).2 = 0 ∨ (draw s a.coord).2 = 1) := by
      obtain rfl | rfl : n = 0 ∨ n = 1 := by omega
      · push_cast at h2
        exact ⟨by linarith, .inl (by linarith)⟩
      · push_cast at h2
        exact ⟨by linarith, .inr (by linarith)⟩
    refine ⟨hy.1.symm, .inr (.inr (.inr ⟨?_, hy.2⟩))⟩
    have g := hx hy.2
    have g' := hx' (hy.1 ▸ hy.2)
    obtain rfl | rfl | rfl : m = 0 ∨ m = 1 ∨ m = 2 := by omega
    · push_cast at h1
      rcases g with ⟨g1, g2⟩ | ⟨g1, g2⟩ <;> linarith
    · push_cast at h1
      linarith
    · push_cast at h1
      rcases g with ⟨g1, g2⟩ | ⟨g1, g2⟩ <;> linarith

set_option maxHeartbeats 1000000 in
/-- **Two points of the triangles over the same orbit are glued.** -/
theorem rel_of_draw {s s' : Fin 4} {a a' : Point (Fin 3) R 2} (h : PillowRel (draw s a.coord) (draw s' a'.coord)) :
    Glue.Rel base (s, a) (s', a') := by
  -- The edge between two different triangles.
  have edge : ∀ k : Fin 3, (baseFun s k).1 = s' → a.coord k = 0 → (∀ i, a'.coord ((baseFun s k).2 i) = a.coord i) →
      Glue.Rel base (s, a) (s', a') := by
    rintro k rfl h0 hi
    have : a' = a.map (baseFun s k).2 := Point.ext (funext fun i => by
      rw [← (baseFun s k).2.apply_symm_apply i, hi, map_coord])
    rw [this]
    exact Relation.EqvGen.rel _ _ (.mk rfl h0)
  have same : ∀ {t : Fin 4}, (∀ i, a.coord i = a'.coord i) → Glue.Rel base (t, a) (t, a') := fun {t} hi => by
    rw [show a = a' from Point.ext (funext hi)]; exact Glue.Rel.refl _
  have hs : a.coord 0 + a.coord 1 + a.coord 2 = 1 := by rw [← Fin.sum_univ_three]; exact a.sum_eq
  have hs' : a'.coord 0 + a'.coord 1 + a'.coord 2 = 1 := by rw [← Fin.sum_univ_three]; exact a'.sum_eq
  have h0 := a.nonneg 0
  have h1 := a.nonneg 1
  have h2 := a.nonneg 2
  have h0' := a'.nonneg 0
  have h1' := a'.nonneg 1
  have h2' := a'.nonneg 2
  have l0 := a.coord_lt_one 0
  have l1 := a.coord_lt_one 1
  have l2 := a.coord_lt_one 2
  have l0' := a'.coord_lt_one 0
  have l1' := a'.coord_lt_one 1
  have l2' := a'.coord_lt_one 2
  have d0 : ∀ a : Fin 3 → R, draw 0 a = (a 1, a 1 + a 2) := fun _ => rfl
  have d1 : ∀ a : Fin 3 → R, draw 1 a = (a 1 + a 2, a 1) := fun _ => rfl
  have d2 : ∀ a : Fin 3 → R, draw 2 a = (1 + a 1, a 1 + a 2) := fun _ => rfl
  have d3 : ∀ a : Fin 3 → R, draw 3 a = (1 + a 1 + a 2, a 1) := fun _ => rfl
  have all : ∀ {P : Fin 3 → Prop}, P 0 → P 1 → P 2 → ∀ i, P i := fun {P} p0 p1 p2 i => by
    fin_cases i
    · exact p0
    · exact p1
    · exact p2
  have four : ∀ s : Fin 4, s = 0 ∨ s = 1 ∨ s = 2 ∨ s = 3 := by decide
  obtain ⟨hy, hx⟩ := draw_cases h
  rcases four s with rfl | rfl | rfl | rfl <;> rcases four s' with rfl | rfl | rfl | rfl <;> simp only [d0, d1, d2, d3] at hx hy <;>
    first
      | refine same (all ?_ ?_ ?_)
      | refine edge 0 rfl ?_ (all ?_ ?_ ?_)
      | refine edge 1 rfl ?_ (all ?_ ?_ ?_)
      | refine edge 2 rfl ?_ (all ?_ ?_ ?_)
  all_goals
    first
      | change a'.coord 0 = _
      | change a'.coord 1 = _
      | change a'.coord 2 = _
      | skip
    rcases hx with hx | ⟨hx, hz⟩ | ⟨hx, hz⟩ | ⟨hx, hz | hz⟩ <;> linarith

end QOU.Core.LayeredGluing
