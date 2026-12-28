import Mathlib.Tactic
import Mathlib.Logic.Relation

/-!
# Straight contacts force the FCC lattice

Suppose that every contact of a packing is matched by the opposite one: if `v` touches `u`, then
the reversal of `v` through `u` is also in the packing. (So contacts run on in straight lines.)
If all points are joined by chains of contacts and four of them touch each other, every point is
on the FCC lattice, and the FCC lattice is such a packing (`straight_contacts_fcc`).

Points have coordinates in an ordered commutative ring `R`. Touching means squared distance 2.
The proof has three steps.

1. The four touching points force half of all FCC points (`Forced`, `based`).
2. A contact that leaves one of these and is not an FCC contact is blocked within two steps along
   its line (`big_bound`, `at_origin`).
3. A contact that leaves any other FCC point off the lattice is blocked at once (`other_bound`,
   `at_other`).

This is the geometry behind named choice N48. That contacts of nucleons are matched in this way
is a premise, not a result. No measured value enters.
-/

namespace QOU.Nuclear.StraightContactsFCC

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

def sq (v : (R × R × R)) : R := v.1 ^ 2 + v.2.1 ^ 2 + v.2.2 ^ 2

/-- The FCC lattice: integer points with even coordinate sum. -/
def fcc : Set (R × R × R) := {v | ∃ x y z : ℤ, Even (x + y + z) ∧ v = ((x : R), (y : R), (z : R))}

structure Packing (S : Set (R × R × R)) : Prop where
  apart : ∀ u ∈ S, ∀ v ∈ S, u ≠ v → 2 ≤ sq (u - v)
  straight : ∀ u ∈ S, ∀ v ∈ S, sq (u - v) = 2 → u + (u - v) ∈ S

/-- The FCC points forced by one tetrahedron: three of the four halves of each line. -/
def Forced (x y z : ℤ) : Prop :=
  (x % 2 = 0 ∧ y % 2 = 0 ∧ z % 2 = 0 ∧ (x + y + z) % 4 = 0) ∨
    ((x % 2 = 1 ∨ y % 2 = 1 ∨ z % 2 = 1) ∧ (x + y + z) % 4 = 2)

structure Based (S : Set (R × R × R)) : Prop extends Packing S where
  base : ∀ x y z : ℤ, Forced x y z → ((x, y, z) : (R × R × R)) ∈ S

variable {S : Set (R × R × R)}

/-! ### From one tetrahedron to all forced points -/

/-- The tetrahedron at `(x, y, z)`, pointing up. -/
def Tet (S : Set (R × R × R)) (x y z : ℤ) : Prop :=
  ((x, y, z) : (R × R × R)) ∈ S ∧ ((x + 1, y + 1, z) : (R × R × R)) ∈ S ∧ ((x + 1, y, z + 1) : (R × R × R)) ∈ S ∧
    ((x, y + 1, z + 1) : (R × R × R)) ∈ S

omit [IsStrictOrderedRing R] in
theorem go (h : Packing S) {u v w : (R × R × R)} (hu : u ∈ S) (hv : v ∈ S)
    (d : (u.1 - v.1) ^ 2 + (u.2.1 - v.2.1) ^ 2 + (u.2.2 - v.2.2) ^ 2 = 2)
    (e1 : w.1 = 2 * u.1 - v.1) (e2 : w.2.1 = 2 * u.2.1 - v.2.1)
    (e3 : w.2.2 = 2 * u.2.2 - v.2.2) : w ∈ S := by
  have := h.straight u hu v hv (by simpa [sq] using d)
  convert this using 1
  ext <;> simp [e1, e2, e3] <;> ring

omit [IsStrictOrderedRing R] in
/-- Reverse through a corner, then through the matching corner: a step of two contacts. -/
theorem tet_steps (h : Packing S) {x y z : ℤ} (t : Tet S x y z) :
    (Tet S (x + 2) (y + 2) z ∧ Tet S (x + 2) y (z + 2) ∧ Tet S x (y + 2) (z + 2)) ∧
    (Tet S (x - 2) (y - 2) z ∧ Tet S (x - 2) y (z - 2) ∧ Tet S x (y - 2) (z - 2)) := by
  obtain ⟨t0, ta, tb, tc⟩ := t
  have a2 : ((x + 2, y + 2, z) : (R × R × R)) ∈ S := go h ta t0 (by norm_num) (by simp; ring) (by simp; ring) (by simp; ring)
  have b2 : ((x + 2, y, z + 2) : (R × R × R)) ∈ S := go h tb t0 (by norm_num) (by simp; ring) (by simp; ring) (by simp; ring)
  have c2 : ((x, y + 2, z + 2) : (R × R × R)) ∈ S := go h tc t0 (by norm_num) (by simp; ring) (by simp; ring) (by simp; ring)
  have ab : ((x + 1, y + 2, z - 1) : (R × R × R)) ∈ S := go h ta tb (by norm_num) (by simp; ring) (by simp; ring) (by simp; ring)
  have ac : ((x + 2, y + 1, z - 1) : (R × R × R)) ∈ S := go h ta tc (by norm_num) (by simp; ring) (by simp; ring) (by simp; ring)
  have ba : ((x + 1, y - 1, z + 2) : (R × R × R)) ∈ S := go h tb ta (by norm_num) (by simp; ring) (by simp; ring) (by simp; ring)
  have bc : ((x + 2, y - 1, z + 1) : (R × R × R)) ∈ S := go h tb tc (by norm_num) (by simp; ring) (by simp; ring) (by simp; ring)
  have ca : ((x - 1, y + 1, z + 2) : (R × R × R)) ∈ S := go h tc ta (by norm_num) (by simp; ring) (by simp; ring) (by simp; ring)
  have cb : ((x - 1, y + 2, z + 1) : (R × R × R)) ∈ S := go h tc tb (by norm_num) (by simp; ring) (by simp; ring) (by simp; ring)
  have ma : ((x - 1, y - 1, z) : (R × R × R)) ∈ S := go h t0 ta (by norm_num) (by simp; ring) (by simp; ring) (by simp; ring)
  have mb : ((x - 1, y, z - 1) : (R × R × R)) ∈ S := go h t0 tb (by norm_num) (by simp; ring) (by simp; ring) (by simp; ring)
  have mc : ((x, y - 1, z - 1) : (R × R × R)) ∈ S := go h t0 tc (by norm_num) (by simp; ring) (by simp; ring) (by simp; ring)
  simp only [Tet]
  push_cast
  refine ⟨⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_, ?_⟩⟩,
    ⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_, ?_⟩⟩
  · exact a2
  · exact go h a2 ta (by norm_num) (by simp; ring) (by simp; ring) (by simp; ring)
  · exact go h a2 ab (by norm_num) (by simp; ring) (by simp; ring) (by simp; ring)
  · exact go h a2 ac (by norm_num) (by simp; ring) (by simp; ring) (by simp; ring)
  · exact b2
  · exact go h b2 ba (by norm_num) (by simp; ring) (by simp; ring) (by simp; ring)
  · exact go h b2 tb (by norm_num) (by simp; ring) (by simp; ring) (by simp; ring)
  · exact go h b2 bc (by norm_num) (by simp; ring) (by simp; ring) (by simp; ring)
  · exact c2
  · exact go h c2 ca (by norm_num) (by simp; ring) (by simp; ring) (by simp; ring)
  · exact go h c2 cb (by norm_num) (by simp; ring) (by simp; ring) (by simp; ring)
  · exact go h c2 tc (by norm_num) (by simp; ring) (by simp; ring) (by simp; ring)
  · exact go h ma t0 (by norm_num) (by simp; ring) (by simp; ring) (by simp; ring)
  · convert ma using 2 <;> ring_nf
  · exact go h ma mb (by norm_num) (by simp; ring) (by simp; ring) (by simp; ring)
  · exact go h ma mc (by norm_num) (by simp; ring) (by simp; ring) (by simp; ring)
  · exact go h mb t0 (by norm_num) (by simp; ring) (by simp; ring) (by simp; ring)
  · exact go h mb ma (by norm_num) (by simp; ring) (by simp; ring) (by simp; ring)
  · convert mb using 2 <;> ring_nf
  · exact go h mb mc (by norm_num) (by simp; ring) (by simp; ring) (by simp; ring)
  · exact go h mc t0 (by norm_num) (by simp; ring) (by simp; ring) (by simp; ring)
  · exact go h mc ma (by norm_num) (by simp; ring) (by simp; ring) (by simp; ring)
  · exact go h mc mb (by norm_num) (by simp; ring) (by simp; ring) (by simp; ring)
  · convert mc using 2 <;> ring_nf

theorem tet_all (h : Packing S) (t : Tet S 0 0 0) (l m n : ℤ) :
    Tet S (2 * l + 2 * m) (2 * l + 2 * n) (2 * m + 2 * n) := by
  induction l using Int.induction_on with
  | zero =>
    induction m using Int.induction_on with
    | zero =>
      induction n using Int.induction_on with
      | zero => simpa using t
      | succ i ih => convert (tet_steps h ih).1.2.2 using 1 <;> ring
      | pred i ih => convert (tet_steps h ih).2.2.2 using 1 <;> ring
    | succ i ih => convert (tet_steps h ih).1.2.1 using 1 <;> ring
    | pred i ih => convert (tet_steps h ih).2.2.1 using 1 <;> ring
  | succ i ih => convert (tet_steps h ih).1.1 using 1 <;> ring
  | pred i ih => convert (tet_steps h ih).2.1 using 1 <;> ring

theorem based (h : Packing S) (t : Tet S 0 0 0) : Based S where
  toPacking := h
  base := by
    have T : ∀ x y z : ℤ, x % 2 = 0 → y % 2 = 0 → z % 2 = 0 → (x + y + z) % 4 = 0 →
        Tet S x y z := by
      intro x y z hx hy hz hs
      convert tet_all h t ((x + y - z) / 4) ((x + z - y) / 4) ((y + z - x) / 4) using 1 <;> omega
    rintro x y z (⟨hx, hy, hz, hs⟩ | ⟨o, hs⟩)
    · exact (T x y z hx hy hz hs).1
    · by_cases hz : z % 2 = 0
      · have := (T (x - 1) (y - 1) z (by omega) (by omega) hz (by omega)).2.1
        push_cast at this; simpa using this
      by_cases hy : y % 2 = 0
      · have := (T (x - 1) y (z - 1) (by omega) hy (by omega) (by omega)).2.2.1
        push_cast at this; simpa using this
      · have := (T x (y - 1) (z - 1) (by omega) (by omega) (by omega) (by omega)).2.2.2
        push_cast at this; simpa using this

/-! ### Symmetries of the forced points -/

theorem Based.turn (h : Based S) : Based {v : (R × R × R) | ((v.2.2, v.1, v.2.1) : (R × R × R)) ∈ S} where
  apart := by
    intro u hu v hv ne
    have := h.apart _ hu _ hv (fun e => ne (by
      simp only [Prod.mk.injEq] at e; ext <;> simp [e]))
    simp only [sq, Prod.fst_sub, Prod.snd_sub] at this ⊢; linarith
  straight := by
    intro u hu v hv d
    have := h.straight _ hu _ hv (by
      simp only [sq, Prod.fst_sub, Prod.snd_sub] at d ⊢; linarith)
    simpa using this
  base := fun x y z f => h.base z x y (by unfold Forced at *; omega)

theorem Based.neg (h : Based S) : Based {v : (R × R × R) | -v ∈ S} where
  apart := by
    intro u hu v hv ne
    have := h.apart _ hu _ hv (fun e => ne (neg_injective e))
    simp only [sq, Prod.fst_sub, Prod.snd_sub, Prod.fst_neg, Prod.snd_neg] at this ⊢; linarith
  straight := by
    intro u hu v hv d
    have := h.straight _ hu _ hv (by
      simp only [sq, Prod.fst_sub, Prod.snd_sub, Prod.fst_neg, Prod.snd_neg] at d ⊢; linarith)
    show -(u + (u - v)) ∈ S
    convert this using 1
    abel
  base := fun x y z f => by
    have := h.base (-x) (-y) (-z) (by unfold Forced at *; omega)
    push_cast at this; exact this

omit [IsStrictOrderedRing R] in
theorem Based.shift (h : Based S) (i j k : ℤ) (hi : i % 2 = 0) (hj : j % 2 = 0) (hk : k % 2 = 0)
    (hs : (i + j + k) % 4 = 0) : Based {v : (R × R × R) | v + ((i, j, k) : (R × R × R)) ∈ S} where
  apart := by
    intro u hu v hv ne
    have := h.apart _ hu _ hv (fun e => ne (add_right_cancel e))
    simpa using this
  straight := by
    intro u hu v hv d
    have := h.straight _ hu _ hv (by simpa using d)
    show u + (u - v) + _ ∈ S
    convert this using 1
    ext <;> simp <;> ring
  base := fun x y z f => by
    have := h.base (x + i) (y + j) (z + k) (by unfold Forced at *; omega)
    push_cast at this; exact this

/-- The half turn that moves the corner `(1, 1, 0)` to the origin. -/
theorem Based.corner (h : Based S) : Based {v : (R × R × R) | ((1 - v.1, 1 - v.2.1, v.2.2) : (R × R × R)) ∈ S} where
  apart := by
    intro u hu v hv ne
    have := h.apart _ hu _ hv (fun e => ne (by
      simp only [Prod.mk.injEq, sub_right_inj] at e; ext <;> simp [e]))
    simp only [sq, Prod.fst_sub, Prod.snd_sub] at this ⊢; linarith
  straight := by
    intro u hu v hv d
    have := h.straight _ hu _ hv (by
      simp only [sq, Prod.fst_sub, Prod.snd_sub] at d ⊢; linarith)
    show ((1 - (u + (u - v)).1, 1 - (u + (u - v)).2.1, (u + (u - v)).2.2) : (R × R × R)) ∈ S
    convert this using 1
    ext <;> simp <;> ring
  base := fun x y z f => by
    have := h.base (1 - x) (1 - y) z (by unfold Forced at *; omega)
    push_cast at this; exact this

/-! ### A contact at a forced point -/

omit [IsStrictOrderedRing R] in
theorem not_close (h : Based S) {s : (R × R × R)} (hs : s ∈ S) (x y z : ℤ) (f : Forced x y z) :
    (s.1 = x ∧ s.2.1 = y ∧ s.2.2 = z) ∨ 2 ≤ (s.1 - x) ^ 2 + (s.2.1 - y) ^ 2 + (s.2.2 - z) ^ 2 := by
  by_cases e : s = ((x, y, z) : (R × R × R))
  · left; rw [e]; simp
  · right; simpa [sq] using h.apart s hs _ (h.base x y z f) e

theorem side_bound {x p r : R} (d : x ^ 2 + p ^ 2 + r ^ 2 = 2) (xl : 4 ≤ 5 * x)
    (p2 : 2 * p < -1) (b : x + r ≤ 1) (c : -1 ≤ p + r) (f : 4 * (x - p) ≤ 7)
    (g : 3 * x - p ≤ 4) : False := by
  have r2 : (2 * r) ^ 2 ≤ 1 ^ 2 := sq_le_sq' (by linarith) (by linarith)
  have p3 : (-(4 * p)) ^ 2 ≤ (7 - 4 * x) ^ 2 :=
    pow_le_pow_left₀ (by linarith) (by linarith) 2
  have m : 0 ≤ (5 * x - 4) * (7 - 6 * x) :=
    mul_nonneg (by linarith) (by linarith)
  linarith

theorem big_bound {x y z : R} (d : x ^ 2 + y ^ 2 + z ^ 2 = 2) (yx : -x ≤ y)
    (zx : -x ≤ z) (hy : y ≤ x) (hz : z ≤ x) (a : x + y ≤ 1) (b : x + z ≤ 1) (c : -1 ≤ y + z)
    (e : 4 * (x - z) ≤ 7) (f : 4 * (x - y) ≤ 7) (g : 3 * x - y ≤ 4) (k : 3 * x - z ≤ 4) :
    False := by
  have xl : 4 ≤ 5 * x := by
    by_contra q
    have q := not_le.1 q
    have h1 := sq_le_sq' yx hy
    have h2 := sq_le_sq' zx hz
    have h3 : (5 * x) ^ 2 ≤ 4 ^ 2 := sq_le_sq' (by linarith) q.le
    linarith
  rcases lt_or_ge (2 * y) (-1) with p | p
  · exact side_bound d xl p b c f g
  rcases lt_or_ge (2 * z) (-1) with r | r
  · exact side_bound (by linarith) xl r a (by linarith) e k
  have y2 : (2 * y) ^ 2 ≤ 1 ^ 2 := sq_le_sq' (by linarith) (by linarith)
  have z2 : (2 * z) ^ 2 ≤ 1 ^ 2 := sq_le_sq' (by linarith) (by linarith)
  have x2 : 6 ≤ 5 * x := by
    by_contra q
    have q := not_le.1 q
    have h3 : (5 * x) ^ 2 ≤ 6 ^ 2 := sq_le_sq' (by linarith) q.le
    linarith
  have y3 : (5 * y) ^ 2 ≤ 2 ^ 2 := sq_le_sq' (by linarith) (by linarith)
  have z3 : (5 * z) ^ 2 ≤ 2 ^ 2 := sq_le_sq' (by linarith) (by linarith)
  have x3 : (4 * x) ^ 2 ≤ 5 ^ 2 := sq_le_sq' (by linarith) (by linarith)
  linarith

theorem big (h : Based S) {s : (R × R × R)} (hs : s ∈ S) (d : sq s = 2)
    (hy : |s.2.1| ≤ s.1) (hz : |s.2.2| ≤ s.1) : s ∈ fcc := by
  by_contra nf
  have no : ∀ x y z : ℤ, Even (x + y + z) → ¬ (s.1 = x ∧ s.2.1 = y ∧ s.2.2 = z) :=
    fun x y z e q => nf ⟨x, y, z, e, by ext <;> simp [q]⟩
  have s2 : s + s ∈ S := by
    have := h.straight s hs _ (h.base 0 0 0 (by unfold Forced; omega)) (by simpa [sq] using d)
    convert this using 1; ext <;> simp
  have A := (not_close h hs 1 1 0 (by unfold Forced; omega)).resolve_left (no _ _ _ (by decide))
  have B := (not_close h hs 1 0 1 (by unfold Forced; omega)).resolve_left (no _ _ _ (by decide))
  have C := (not_close h hs 0 (-1) (-1) (by unfold Forced; omega)).resolve_left (no _ _ _ (by decide))
  have E := (not_close h s2 2 0 (-2) (by unfold Forced; omega)).resolve_left (fun q => by
    simp at q; exact no 1 0 (-1) (by decide) (by push_cast; refine ⟨?_, ?_, ?_⟩ <;> linarith))
  have F := (not_close h s2 2 (-2) 0 (by unfold Forced; omega)).resolve_left (fun q => by
    simp at q; exact no 1 (-1) 0 (by decide) (by push_cast; refine ⟨?_, ?_, ?_⟩ <;> linarith))
  have G := (not_close h s2 3 (-1) 0 (by unfold Forced; omega))
  have H := (not_close h s2 3 0 (-1) (by unfold Forced; omega))
  obtain ⟨x, y, z⟩ := s
  simp only [sq, Prod.fst_add, Prod.snd_add] at *
  push_cast at *
  have G' : 3 * x - y ≤ 4 := by
    rcases G with g | g
    · linarith
    · linarith
  have H' : 3 * x - z ≤ 4 := by
    rcases H with g | g
    · linarith
    · linarith
  have a : x + y ≤ 1 := by linarith
  have b : x + z ≤ 1 := by linarith
  have c : -1 ≤ y + z := by linarith
  have e : 4 * (x - z) ≤ 7 := by linarith
  have f : 4 * (x - y) ≤ 7 := by linarith
  have hy' := abs_le.1 hy
  have hz' := abs_le.1 hz
  exact big_bound (x := x) d hy'.1 hz'.1 hy'.2 hz'.2 a b c e f G' H'

omit [LinearOrder R] [IsStrictOrderedRing R] in
theorem neg_fcc {s : (R × R × R)} (h : -s ∈ fcc) : s ∈ fcc := by
  obtain ⟨x, y, z, e, q⟩ := h
  refine ⟨-x, -y, -z, by rw [Int.even_iff] at *; omega, ?_⟩
  rw [← neg_neg s, q]; ext <;> simp

omit [LinearOrder R] [IsStrictOrderedRing R] in
theorem turn_fcc {s : (R × R × R)} (h : ((s.2.1, s.2.2, s.1) : (R × R × R)) ∈ fcc) : s ∈ fcc := by
  obtain ⟨x, y, z, e, q⟩ := h
  simp only [Prod.mk.injEq] at q
  exact ⟨z, x, y, by convert e using 1; ring, by ext <;> simp [q]⟩

theorem big' (h : Based S) {s : (R × R × R)} (hs : s ∈ S) (d : sq s = 2)
    (hy : |s.2.1| ≤ |s.1|) (hz : |s.2.2| ≤ |s.1|) : s ∈ fcc := by
  rcases le_total 0 s.1 with p | p
  · rw [abs_of_nonneg p] at hy hz; exact big h hs d hy hz
  · rw [abs_of_nonpos p] at hy hz
    exact neg_fcc (big h.neg (s := -s) (by simpa using hs) (by simpa [sq] using d)
      (by simpa using hy) (by simpa using hz))

theorem at_origin (h : Based S) {s : (R × R × R)} (hs : s ∈ S) (d : sq s = 2) : s ∈ fcc := by
  have d1 : sq ((s.2.1, s.2.2, s.1) : (R × R × R)) = 2 := by simp only [sq] at *; linarith
  have d2 : sq ((s.2.2, s.1, s.2.1) : (R × R × R)) = 2 := by simp only [sq] at *; linarith
  rcases le_total |s.2.1| |s.1| with a | a <;> rcases le_total |s.2.2| |s.1| with b | b <;>
    rcases le_total |s.2.2| |s.2.1| with c | c <;>
  first
  | exact big' h hs d (by assumption) (by assumption)
  | exact turn_fcc (big' h.turn (s := (s.2.1, s.2.2, s.1)) hs d1 (by assumption) (by assumption))
  | exact turn_fcc (turn_fcc (big' h.turn.turn (s := (s.2.2, s.1, s.2.1)) hs d2
      (by assumption) (by assumption)))
  | exact big' h hs d (by linarith) (by linarith)

/-! ### A contact at one of the other FCC points -/

theorem other_bound {x y z : R} (d : x ^ 2 + y ^ 2 + z ^ 2 = 2) (xy : y ≤ x) (yz : z ≤ y)
    (w : 0 ≤ x + y + z) (a : x - z ≤ 1) (e : 2 * x + y + z ≤ 3) : x = 1 ∧ y = 1 ∧ z = 0 := by
  obtain ⟨t, ht⟩ : ∃ t, t = y - z := ⟨_, rfl⟩
  obtain ⟨u, hu⟩ : ∃ u, u = x - z := ⟨_, rfl⟩
  obtain rfl : y = z + t := by linarith
  obtain rfl : x = z + u := by linarith
  have t0 : 0 ≤ t := by linarith
  have tu : t ≤ u := by linarith
  have u1 : u ≤ 1 := by linarith
  have t1 : 1 ≤ t := by
    by_contra q; push_neg at q
    nlinarith [mul_nonneg (show 0 ≤ 3 - t - 2 * u - 4 * z by linarith)
      (show 0 ≤ 3 * z + t + u by linarith), mul_nonneg t0 (sub_nonneg.2 tu),
      mul_nonneg t0 (sub_nonneg.2 u1), mul_nonneg (le_trans t0 tu) (sub_nonneg.2 u1),
      mul_nonneg t0 (sub_nonneg.2 q.le)]
  obtain rfl : t = 1 := by linarith
  obtain rfl : u = 1 := by linarith
  have z0 : z * (3 * z + 4) = 0 := by linarith
  have z1 : z = 0 := by
    rcases mul_eq_zero.1 z0 with q | q
    · exact q
    · linarith
  subst z1; norm_num

theorem other_pos {x y z : R} (d : x ^ 2 + y ^ 2 + z ^ 2 = 2) (w : 0 ≤ x + y + z)
    (c1 : x - y ≤ 1) (c2 : y - x ≤ 1) (c3 : x - z ≤ 1) (c4 : z - x ≤ 1) (c5 : y - z ≤ 1)
    (c6 : z - y ≤ 1) (e3 : 2 * x + y + z ≤ 3) (e2 : x + 2 * y + z ≤ 3) (e1 : x + y + 2 * z ≤ 3) :
    (x = 1 ∧ y = 1 ∧ z = 0) ∨ (x = 1 ∧ y = 0 ∧ z = 1) ∨ (x = 0 ∧ y = 1 ∧ z = 1) := by
  rcases le_total x y with p | p
  · rcases le_total y z with q | q
    · obtain ⟨p, q, r⟩ := other_bound (x := z) (y := y) (z := x)
        (by linarith) (by linarith) (by linarith) (by linarith) (by linarith) (by linarith)
      exact Or.inr (Or.inr ⟨r, q, p⟩)
    rcases le_total x z with r | r
    · obtain ⟨p, q, r⟩ := other_bound (x := y) (y := z) (z := x)
        (by linarith) (by linarith) (by linarith) (by linarith) (by linarith) (by linarith)
      exact Or.inr (Or.inr ⟨r, p, q⟩)
    · obtain ⟨p, q, r⟩ := other_bound (x := y) (y := x) (z := z)
        (by linarith) (by linarith) (by linarith) (by linarith) (by linarith) (by linarith)
      exact Or.inl ⟨q, p, r⟩
  · rcases le_total x z with q | q
    · obtain ⟨p, q, r⟩ := other_bound (x := z) (y := x) (z := y)
        (by linarith) (by linarith) (by linarith) (by linarith) (by linarith) (by linarith)
      exact Or.inr (Or.inl ⟨q, r, p⟩)
    rcases le_total y z with r | r
    · obtain ⟨p, q, r⟩ := other_bound (x := x) (y := z) (z := y)
        (by linarith) (by linarith) (by linarith) (by linarith) (by linarith) (by linarith)
      exact Or.inr (Or.inl ⟨p, r, q⟩)
    · obtain ⟨p, q, r⟩ := other_bound (x := x) (y := y) (z := z)
        (by linarith) (by linarith) (by linarith) (by linarith) (by linarith) (by linarith)
      exact Or.inl ⟨p, q, r⟩

theorem at_other (h : Based S) {s : (R × R × R)} (hs : s ∈ S)
    (d : s.1 ^ 2 + s.2.1 ^ 2 + (s.2.2 - 2) ^ 2 = 2) : s ∈ fcc := by
  by_contra nf
  have no : ∀ i j k : ℤ, Forced i j (k + 2) →
      2 ≤ (s.1 - i) ^ 2 + (s.2.1 - j) ^ 2 + (s.2.2 - 2 - k) ^ 2 := by
    intro i j k f
    have := (not_close h hs i j (k + 2) f).resolve_left (fun q => nf
      ⟨i, j, k + 2, by unfold Forced at f; rw [Int.even_iff]; omega, by ext <;> simp [q]⟩)
    push_cast at this; convert this using 3; ring
  have a1 := no 1 (-1) 0 (by unfold Forced; omega)
  have a2 := no (-1) 1 0 (by unfold Forced; omega)
  have a3 := no 1 0 (-1) (by unfold Forced; omega)
  have a4 := no (-1) 0 1 (by unfold Forced; omega)
  have a5 := no 0 1 (-1) (by unfold Forced; omega)
  have a6 := no 0 (-1) 1 (by unfold Forced; omega)
  have b1 := no 1 1 2 (by unfold Forced; omega)
  have b2 := no 1 2 1 (by unfold Forced; omega)
  have b3 := no 2 1 1 (by unfold Forced; omega)
  have b4 := no (-1) (-1) (-2) (by unfold Forced; omega)
  have b5 := no (-1) (-2) (-1) (by unfold Forced; omega)
  have b6 := no (-2) (-1) (-1) (by unfold Forced; omega)
  obtain ⟨x, y, z'⟩ := s
  simp only at *
  obtain ⟨z, hz0⟩ : ∃ z, z = z' - 2 := ⟨_, rfl⟩
  rw [← hz0] at a1 a2 a3 a4 a5 a6 b1 b2 b3 b4 b5 b6 d
  push_cast at a1 a2 a3 a4 a5 a6 b1 b2 b3 b4 b5 b6
  have c1 : x - y ≤ 1 := by linarith
  have c2 : y - x ≤ 1 := by linarith
  have c3 : x - z ≤ 1 := by linarith
  have c4 : z - x ≤ 1 := by linarith
  have c5 : y - z ≤ 1 := by linarith
  have c6 : z - y ≤ 1 := by linarith
  have e1 : x + y + 2 * z ≤ 3 := by linarith
  have e2 : x + 2 * y + z ≤ 3 := by linarith
  have e3 : 2 * x + y + z ≤ 3 := by linarith
  have e4 : -3 ≤ x + y + 2 * z := by linarith
  have e5 : -3 ≤ x + 2 * y + z := by linarith
  have e6 : -3 ≤ 2 * x + y + z := by linarith
  have fin : ∀ i j k : ℤ, Even (i + j + k) → x = i → y = j → z = k → False := by
    intro i j k e p q r
    refine nf ⟨i, j, k + 2, by rw [← add_assoc]; exact e.add even_two, ?_⟩
    simp only [Prod.mk.injEq]; exact ⟨p, q, by push_cast; linarith [hz0]⟩
  rcases le_total 0 (x + y + z) with w | w
  · rcases other_pos d w c1 c2 c3 c4 c5 c6 e3 e2 e1 with ⟨p, q, r⟩ | ⟨p, q, r⟩ | ⟨p, q, r⟩
    · exact fin 1 1 0 (by decide) (by simp [p]) (by simp [q]) (by simp [r])
    · exact fin 1 0 1 (by decide) (by simp [p]) (by simp [q]) (by simp [r])
    · exact fin 0 1 1 (by decide) (by simp [p]) (by simp [q]) (by simp [r])
  · rcases other_pos (x := -x) (y := -y) (z := -z) (by linarith) (by linarith) (by linarith)
      (by linarith) (by linarith) (by linarith) (by linarith) (by linarith) (by linarith)
      (by linarith) (by linarith) with ⟨p, q, r⟩ | ⟨p, q, r⟩ | ⟨p, q, r⟩
    · exact fin (-1) (-1) 0 (by decide) (by push_cast; linarith) (by push_cast; linarith)
        (by push_cast; linarith)
    · exact fin (-1) 0 (-1) (by decide) (by push_cast; linarith) (by push_cast; linarith)
        (by push_cast; linarith)
    · exact fin 0 (-1) (-1) (by decide) (by push_cast; linarith) (by push_cast; linarith)
        (by push_cast; linarith)

/-! ### Any contact -/

omit [LinearOrder R] [IsStrictOrderedRing R] in
theorem shift_fcc {s : (R × R × R)} (i j k : ℤ) (e : Even (i + j + k))
    (h : s - ((i, j, k) : (R × R × R)) ∈ fcc) : s ∈ fcc := by
  obtain ⟨x, y, z, e', q⟩ := h
  refine ⟨x + i, y + j, z + k, by convert e'.add e using 1; ring, ?_⟩
  rw [← sub_add_cancel s ((i, j, k) : (R × R × R)), q]; ext <;> simp

theorem corner_fcc {s : (R × R × R)} (h : ((1 - s.1, 1 - s.2.1, s.2.2) : (R × R × R)) ∈ fcc) : s ∈ fcc := by
  obtain ⟨x, y, z, e, q⟩ := h
  simp only [Prod.mk.injEq] at q
  exact ⟨1 - x, 1 - y, z, by rw [Int.even_iff] at *; omega, by
    ext <;> simp <;> linarith [q.1, q.2.1, q.2.2]⟩

theorem step_even (h : Based S) {s : (R × R × R)} (hs : s ∈ S) (x y z : ℤ) (hx : x % 2 = 0)
    (hy : y % 2 = 0) (hz : z % 2 = 0)
    (d : (s.1 - x) ^ 2 + (s.2.1 - y) ^ 2 + (s.2.2 - z) ^ 2 = 2) : s ∈ fcc := by
  by_cases q : (x + y + z) % 4 = 0
  · exact shift_fcc x y z (by rw [Int.even_iff]; omega)
      (at_origin (h.shift x y z hx hy hz q) (s := s - ((x, y, z) : (R × R × R))) (by simpa using hs)
        (by simpa [sq] using d))
  · have q' : (x + y + (z - 2)) % 4 = 0 := by omega
    refine shift_fcc x y (z - 2) (by rw [Int.even_iff]; omega)
      (at_other (h.shift x y (z - 2) hx hy (by omega) q') (s := s - ((x, y, ((z - 2 : ℤ) : R)) : (R × R × R)))
        (by simpa using hs) ?_)
    simp only [Prod.fst_sub, Prod.snd_sub]; push_cast; rw [← d]; ring

theorem step (h : Based S) {s : (R × R × R)} (hs : s ∈ S) (x y z : ℤ) (e : Even (x + y + z))
    (d : (s.1 - x) ^ 2 + (s.2.1 - y) ^ 2 + (s.2.2 - z) ^ 2 = 2) : s ∈ fcc := by
  have odd3 : ∀ {T : Set (R × R × R)}, Based T → ∀ {t : (R × R × R)}, t ∈ T → ∀ x y z : ℤ, x % 2 = 1 → y % 2 = 1 →
      z % 2 = 0 → (t.1 - x) ^ 2 + (t.2.1 - y) ^ 2 + (t.2.2 - z) ^ 2 = 2 → t ∈ fcc := by
    intro T h t ht x y z hx hy hz d
    refine corner_fcc (step_even h.corner (s := (1 - t.1, 1 - t.2.1, t.2.2)) (by simpa using ht)
      (1 - x) (1 - y) z (by omega) (by omega) hz ?_)
    push_cast; rw [← d]; ring
  rw [Int.even_iff] at e
  by_cases hz : z % 2 = 0
  · by_cases hx : x % 2 = 0
    · exact step_even h hs x y z hx (by omega) hz d
    · exact odd3 h hs x y z (by omega) (by omega) hz d
  by_cases hx : x % 2 = 0
  · exact turn_fcc (odd3 h.turn (t := (s.2.1, s.2.2, s.1)) hs y z x (by omega) (by omega) hx
      (by simp only; linarith))
  · exact turn_fcc (turn_fcc (odd3 h.turn.turn (t := (s.2.2, s.1, s.2.1)) hs z x y (by omega)
      (by omega) (by omega) (by simp only; linarith)))

/-- Two points of the packing touch. -/
def Touch (S : Set (R × R × R)) (u v : (R × R × R)) : Prop := v ∈ S ∧ sq (v - u) = 2

/-- **Straight contacts force FCC.** Points at least touching distance apart, every contact
matched by the opposite one, all joined by chains of contacts, one tetrahedron: then every point
is on the FCC lattice. -/
theorem on_fcc (h : Packing S) (t : Tet S 0 0 0)
    (joined : ∀ s ∈ S, Relation.ReflTransGen (Touch S) (0, 0, 0) s) : S ⊆ fcc := by
  intro s hs
  have B := based h t
  induction joined s hs with
  | refl => exact ⟨0, 0, 0, by decide, by simp⟩
  | tail _ c ih =>
    rename_i u v hu
    have us : u ∈ fcc := by
      rcases Relation.ReflTransGen.cases_tail hu with q | ⟨_, _, q⟩
      · exact ⟨0, 0, 0, by decide, by rw [q]; simp⟩
      · exact ih q.1
    obtain ⟨x, y, z, e, rfl⟩ := us
    exact step B c.1 x y z e (by simpa [sq] using c.2)

/-! ### The lattice itself -/

/-- The FCC lattice has every property assumed in `on_fcc`. -/
theorem fcc_packing : Packing (fcc : Set (R × R × R)) where
  apart := by
    rintro _ ⟨x, y, z, e, rfl⟩ _ ⟨x', y', z', e', rfl⟩ ne
    have key : (2 : ℤ) ≤ (x - x') ^ 2 + (y - y') ^ 2 + (z - z') ^ 2 := by
      have a := sq_nonneg (x - x')
      have b := sq_nonneg (y - y')
      have c := sq_nonneg (z - z')
      have ev : Even ((x - x') ^ 2 + (y - y') ^ 2 + (z - z') ^ 2) := by
        have : Even ((x - x') + (y - y') + (z - z')) := by
          rw [Int.even_iff] at *; omega
        simp only [Int.even_add, Int.even_pow, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true,
          and_true] at this ⊢
        exact this
      by_contra lt
      rw [Int.even_iff] at ev
      have a0 : (x - x') ^ 2 = 0 := by omega
      have b0 : (y - y') ^ 2 = 0 := by omega
      have c0 : (z - z') ^ 2 = 0 := by omega
      rw [sq_eq_zero_iff, sub_eq_zero] at a0 b0 c0
      exact ne (by rw [a0, b0, c0])
    simp only [sq, Prod.fst_sub, Prod.snd_sub]
    exact_mod_cast key
  straight := by
    rintro _ ⟨x, y, z, e, rfl⟩ _ ⟨x', y', z', e', rfl⟩ _
    exact ⟨2 * x - x', 2 * y - y', 2 * z - z', by rw [Int.even_iff] at *; omega,
      by ext <;> simp <;> ring⟩

omit [LinearOrder R] [IsStrictOrderedRing R] in
theorem fcc_tet : Tet (fcc : Set (R × R × R)) 0 0 0 :=
  ⟨⟨0, 0, 0, by decide, by simp⟩, ⟨1, 1, 0, by decide, by simp⟩, ⟨1, 0, 1, by decide, by simp⟩,
    ⟨0, 1, 1, by decide, by simp⟩⟩

theorem fcc_joined : ∀ s ∈ (fcc : Set (R × R × R)),
    Relation.ReflTransGen (Touch fcc) (0, 0, 0) s := by
  let J : ℤ → ℤ → ℤ → Prop := fun x y z => Even (x + y + z) →
    Relation.ReflTransGen (Touch (fcc : Set (R × R × R))) (0, 0, 0) ((x, y, z) : R × R × R)
  have st : ∀ x y z a b c : ℤ, a ^ 2 + b ^ 2 + c ^ 2 = 2 → Even (a + b + c) →
      J x y z → J (x + a) (y + b) (z + c) := by
    intro x y z a b c d e h e'
    refine (h (by rw [Int.even_iff] at *; omega)).tail ⟨⟨_, _, _, e', rfl⟩, ?_⟩
    simp only [sq, Prod.fst_sub, Prod.snd_sub]
    push_cast
    have : (a : R) ^ 2 + b ^ 2 + c ^ 2 = 2 := by exact_mod_cast d
    linear_combination this
  have gen : ∀ l m n : ℤ, J (l + m) (l + n) (m + n) := by
    intro l m n
    induction l using Int.induction_on with
    | zero =>
      induction m using Int.induction_on with
      | zero =>
        induction n using Int.induction_on with
        | zero => intro _; simpa using Relation.ReflTransGen.refl
        | succ i ih => convert st _ _ _ 0 1 1 (by decide) (by decide) ih using 1 <;> ring
        | pred i ih => convert st _ _ _ 0 (-1) (-1) (by decide) (by decide) ih using 1 <;> ring
      | succ i ih => convert st _ _ _ 1 0 1 (by decide) (by decide) ih using 1 <;> ring
      | pred i ih => convert st _ _ _ (-1) 0 (-1) (by decide) (by decide) ih using 1 <;> ring
    | succ i ih => convert st _ _ _ 1 1 0 (by decide) (by decide) ih using 1 <;> ring
    | pred i ih => convert st _ _ _ (-1) (-1) 0 (by decide) (by decide) ih using 1 <;> ring
  rintro _ ⟨x, y, z, e, rfl⟩
  have := gen ((x + y - z) / 2) ((x + z - y) / 2) ((y + z - x) / 2)
  rw [Int.even_iff] at e
  rw [show (x + y - z) / 2 + (x + z - y) / 2 = x by omega,
    show (x + y - z) / 2 + (y + z - x) / 2 = y by omega,
    show (x + z - y) / 2 + (y + z - x) / 2 = z by omega] at this
  exact this (Int.even_iff.2 e)

/-- **Straight contacts and FCC.** (1) A packing in which every contact is matched by the opposite
one, joined by contacts and containing a tetrahedron, lies on the FCC lattice. (2) The FCC
lattice is such a packing. -/
theorem straight_contacts_fcc :
    (∀ S : Set (R × R × R), Packing S → Tet S 0 0 0 →
      (∀ s ∈ S, Relation.ReflTransGen (Touch S) (0, 0, 0) s) → S ⊆ fcc) ∧
    (Packing (fcc : Set (R × R × R)) ∧ Tet (fcc : Set (R × R × R)) 0 0 0 ∧
      ∀ s ∈ (fcc : Set (R × R × R)), Relation.ReflTransGen (Touch fcc) (0, 0, 0) s) :=
  ⟨fun _ h t j => on_fcc h t j, fcc_packing, fcc_tet, fcc_joined⟩

end QOU.Nuclear.StraightContactsFCC
