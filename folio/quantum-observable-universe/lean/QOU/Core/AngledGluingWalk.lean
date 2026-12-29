import QOU.Core.AngledGluing

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Normal curves as walks on the sides of the vertex links

The vertex links of an angled gluing are triangulated surfaces. The triangle `(i, v)` truncates the
vertex `v` of the tetrahedron `i`; its side `(i, v, k)` lies in the face `k`, opposite the corner at
the edge `{v, k}`. So `(i, v, k)` names a side and also the opposite corner.

* `rot` goes to the next side of the triangle, `cross` to the same side in the triangle on the
  other side of it.
* A normal curve that has entered a triangle through the side `d` leaves it through `rot d`, and
  then cuts off a corner on its left, or through `rot (rot d)`, with a corner on its right. `step`
  gives the side through which it enters the next triangle.

`exists_curve` and `exists_walk` translate between closed normal curves and closed walks.

-- Ref: [futer-gueritaud-angled] D. Futer, F. Guéritaud, From angled triangulations to hyperbolic
--   structures, Definitions 2.2 and 2.3.
-/

set_option autoImplicit false

namespace QOU.Core.AngledGluing

open QOU.Core.IdealGluingCombinatorics

variable {n : ℕ}

/-- A side `(i, v, k)` of a vertex link, or the corner opposite it; meant for `v ≠ k`. -/
abbrev Side (n : ℕ) := Fin n × Fin 4 × Fin 4

/-- The next side in the link of `v`. -/
def rotFace (v k : Fin 4) : Fin 4 :=
  ![![0, 3, 1, 2], ![2, 1, 3, 0], ![3, 0, 2, 1], ![1, 2, 0, 3]] v k

/-- The next side of the same triangle. -/
def rot (d : Side n) : Side n := (d.1, d.2.1, rotFace d.2.1 d.2.2)

/-- The same side, seen from the triangle across it. -/
def cross (G : Gluing n) (d : Side n) : Side n :=
  ((G.partner d.1 d.2.2).1, G.perm d.1 d.2.2 d.2.1, G.perm d.1 d.2.2 d.2.2)

/-- The edge pair of the corner opposite a side. -/
def sideKey (d : Side n) : Fin n × Fin 3 := (d.1, edgeLabel d.2.1 d.2.2)

/-- The side through which a segment leaves: `true` for a corner on its left. -/
def exitSide (b : Bool) (d : Side n) : Side n := if b then rot d else rot (rot d)

/-- The side through which the next segment enters. -/
def step (G : Gluing n) (b : Bool) (d : Side n) : Side n := cross G (exitSide b d)

/-- The walk from `d` that makes the moves `a (b 0), a (b 1), …`. -/
def walk {D : Type*} (a : Bool → D → D) (d : D) (b : ℕ → Bool) : ℕ → D
  | 0 => d
  | j + 1 => a (b j) (walk a d b j)

/-- The sign of a turn. -/
def sgn (b : Bool) : ℤ := if b then 1 else -1

theorem rotFace_ne : ∀ v k, v ≠ k → v ≠ rotFace v k ∧ k ≠ rotFace v k := by decide

theorem rotFace_rotFace_rotFace : ∀ v k, rotFace v (rotFace v (rotFace v k)) = k := by decide

theorem rot_rot_rot (d : Side n) : rot (rot (rot d)) = d := by
  simp only [rot, rotFace_rotFace_rotFace]

theorem cross_ne {G : Gluing n} (h : G.WellFormed) {d : Side n} (hd : d.2.1 ≠ d.2.2) :
    (cross G d).2.1 ≠ (cross G d).2.2 := fun e =>
  hd (Function.LeftInverse.injective (h.2.2.2.1 d.1 d.2.2) e)

theorem rot_ne {d : Side n} (hd : d.2.1 ≠ d.2.2) : (rot d).2.1 ≠ (rot d).2.2 :=
  (rotFace_ne _ _ hd).1

theorem exitSide_ne (b : Bool) {d : Side n} (hd : d.2.1 ≠ d.2.2) :
    (exitSide b d).2.1 ≠ (exitSide b d).2.2 := by
  cases b
  · exact rot_ne (rot_ne hd)
  · exact rot_ne hd

theorem step_ne {G : Gluing n} (h : G.WellFormed) (b : Bool) {d : Side n} (hd : d.2.1 ≠ d.2.2) :
    (step G b d).2.1 ≠ (step G b d).2.2 := cross_ne h (exitSide_ne b hd)

theorem walk_ne {G : Gluing n} (h : G.WellFormed) {d : Side n} (hd : d.2.1 ≠ d.2.2)
    (b : ℕ → Bool) (j : ℕ) : (walk (step G) d b j).2.1 ≠ (walk (step G) d b j).2.2 := by
  induction j with
  | zero => exact hd
  | succ j ih => exact step_ne h _ ih

theorem cross_cross {G : Gluing n} (h : G.WellFormed) (d : Side n) : cross G (cross G d) = d := by
  have o := h.2.2.1 d.1 d.2.2
  have q := h.2.2.2.1 d.1 d.2.2
  have r := h.2.1 d.1 d.2.2
  rw [← o] at q r
  simp only [cross, q, r]

theorem exitSide_ne_self : ∀ (b : Bool) (v k : Fin 4), v ≠ k →
    k ≠ (if b then rotFace v k else rotFace v (rotFace v k)) := by decide

/-- The segment that enters through the side `d` and turns by `b`. -/
def segOf (b : Bool) (d : Side n) (hd : d.2.1 ≠ d.2.2) : Seg n where
  tet := d.1
  v := d.2.1
  enter := d.2.2
  exit := (exitSide b d).2.2
  enter_ne := hd.symm
  exit_ne := by
    have := exitSide_ne b hd
    cases b <;> exact this.symm
  ne := by
    have := exitSide_ne_self b _ _ hd
    cases b <;> exact this

private theorem segOf_aux : ∀ (b : Bool) (v k : Fin 4), v ≠ k →
    let l := if b then rotFace v k else rotFace v (rotFace v k)
    let w := if b then rotFace v (rotFace v k) else rotFace v k
    (if inversions ![v, k, l, 2 - v - k - l] % 2 = 1 then (1 : ℤ) else -1) = sgn b ∧
      edgeLabel k l = edgeLabel v w := by decide

theorem segOf_turn (b : Bool) (d : Side n) (hd : d.2.1 ≠ d.2.2) :
    (segOf b d hd).turn = sgn b := by
  have := (segOf_aux b _ _ hd).1
  cases b <;> exact this

theorem segOf_corner (b : Bool) (d : Side n) (hd : d.2.1 ≠ d.2.2) :
    (segOf b d hd).corner = sideKey (exitSide (!b) d) := by
  have := (segOf_aux b _ _ hd).2
  cases b <;> exact Prod.ext rfl this

theorem segOf_leading (b : Bool) (d : Side n) (hd : d.2.1 ≠ d.2.2) :
    (segOf b d hd).leading = sideKey d := rfl

theorem segOf_trailing (b : Bool) (d : Side n) (hd : d.2.1 ≠ d.2.2) :
    (segOf b d hd).trailing = sideKey (exitSide b d) := by
  cases b <;> rfl

/-- The side through which a segment enters. -/
def Seg.side (s : Seg n) : Side n := (s.tet, s.v, s.enter)

private theorem exists_turn_aux : ∀ v k l : Fin 4, k ≠ v → l ≠ v → k ≠ l →
    ∃ b : Bool, l = if b then rotFace v k else rotFace v (rotFace v k) := by decide

/-- Every segment is given by its side of entry and its turn. -/
theorem exists_eq_segOf (s : Seg n) : ∃ b, s = segOf b s.side s.enter_ne.symm := by
  obtain ⟨i, v, k, l, hk, hl, hkl⟩ := s
  obtain ⟨b, hb⟩ := exists_turn_aux v k l hk hl hkl
  refine ⟨b, ?_⟩
  subst hb
  cases b <;> rfl

theorem follows_segOf {G : Gluing n} {b b' : Bool} {d d' : Side n} (hd : d.2.1 ≠ d.2.2)
    (hd' : d'.2.1 ≠ d'.2.2) : (segOf b d hd).Follows G (segOf b' d' hd') ↔ d' = step G b d := by
  obtain ⟨i, v, k⟩ := d
  obtain ⟨i', v', k'⟩ := d'
  cases b <;> simp only [Seg.Follows, segOf, step, cross, exitSide, rot, Prod.mk.injEq] <;>
    exact ⟨fun ⟨a, b, c⟩ => ⟨a, c, b⟩, fun ⟨a, b, c⟩ => ⟨a, c, b⟩⟩

theorem walk_mod {G : Gluing n} {d : Side n} {b : ℕ → Bool} {N : ℕ} (hN : 0 < N)
    (hc : walk (step G) d b N = d) (j : ℕ) :
    walk (step G) d b ((j + 1) % N) = step G (b (j % N)) (walk (step G) d b (j % N)) := by
  rcases Nat.lt_or_ge (j % N + 1) N with hj | hj
  · rw [← Nat.mod_add_mod, Nat.mod_eq_of_lt hj]
    rfl
  · have hm := Nat.mod_lt j hN
    have e : j % N + 1 = N := by omega
    have e2 : (j + 1) % N = 0 := by rw [← Nat.mod_add_mod, e, Nat.mod_self]
    rw [e2]
    change d = walk (step G) d b (j % N + 1)
    rw [e, hc]

/-- **A closed walk is a closed normal curve.** -/
theorem exists_curve {G : Gluing n} (h : G.WellFormed) {d : Side n} (hd : d.2.1 ≠ d.2.2)
    {b : ℕ → Bool} {N : ℕ} (hN : 0 < N) (hc : walk (step G) d b N = d) :
    ∃ s : ℕ → Seg n, IsClosedCurve G s N ∧
      ∀ j < N, s j = segOf (b j) (walk (step G) d b j) (walk_ne h hd b j) := by
  refine ⟨fun j => segOf (b (j % N)) (walk (step G) d b (j % N)) (walk_ne h hd b _),
    ⟨fun j => ?_, ?_⟩, ?_⟩
  · exact (follows_segOf _ _).2 (walk_mod hN hc j)
  · simp only [Nat.mod_self, Nat.zero_mod]
  · intro j hj
    simp only [Nat.mod_eq_of_lt hj]

/-- **A closed normal curve is a closed walk.** -/
theorem exists_walk {G : Gluing n} (h : G.WellFormed) {s : ℕ → Seg n} {N : ℕ}
    (hs : IsClosedCurve G s N) : ∃ (d : Side n) (hd : d.2.1 ≠ d.2.2) (b : ℕ → Bool),
      walk (step G) d b N = d ∧
        ∀ j, s j = segOf (b j) (walk (step G) d b j) (walk_ne h hd b j) := by
  refine ⟨(s 0).side, (s 0).enter_ne.symm, fun j => decide ((s j).turn = 1), ?_⟩
  have t : ∀ j, s j = segOf (decide ((s j).turn = 1)) (s j).side (s j).enter_ne.symm := fun j => by
    obtain ⟨b, hb⟩ := exists_eq_segOf (s j)
    have : decide ((s j).turn = 1) = b := by
      rw [hb, segOf_turn]
      cases b <;> decide
    rw [this]
    exact hb
  have w : ∀ j, walk (step G) (s 0).side (fun j => decide ((s j).turn = 1)) j = (s j).side := by
    intro j
    induction j with
    | zero => rfl
    | succ j ih =>
      have f := hs.follows j
      rw [t j, t (j + 1), follows_segOf] at f
      rw [walk, ih, f]
  refine ⟨by rw [w, hs.closed], fun j => ?_⟩
  simp only [w]
  exact t j

end QOU.Core.AngledGluing
