/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Algebra.Order.Ring.Int

/-!
# The two six-site shapes built on a tetrahedron, compared by their own binding

Take the face-centred cubic tetrahedron `(0,0,0), (0,1,1), (1,0,1), (1,1,0)` and add two sites.

* `new_pair_is_triangle`: if the two new sites have three bonds in all, and at least two each,
  then they are bonded to each other and both to one and the same corner. This is the
  tetrahedron with a triangle hung on one corner.
* `halo_lt_bitetra`: with the port cap `3 / 5` at a site with five bonds, and any weights for
  bonds, faces, tetrahedra and hinges that do not depend on the kind of nucleon, this shape binds
  strictly less than two tetrahedra glued along an edge.

The capped weights are roots of `3 / 5`: a square root `s` on a bond with one five-bonded end, a
cube root `c` on such a face, a fourth root `r` on such a tetrahedron. Only their defining
equations are used.
-/

set_option autoImplicit false

namespace QOU.Nuclear.LithiumSixGeometryEnergy

/-- Integer coordinates of a site. -/
abbrev Site : Type := ℤ × ℤ × ℤ

/-- Two sites are bonded when their squared distance is `2`. -/
def Bonded (p q : Site) : Prop :=
  (p.1 - q.1) ^ 2 + (p.2.1 - q.2.1) ^ 2 + (p.2.2 - q.2.2) ^ 2 = 2

instance (p q : Site) : Decidable (Bonded p q) := by unfold Bonded; infer_instance

/-- The corners of the tetrahedron. -/
def corners : List Site := [(0, 0, 0), (0, 1, 1), (1, 0, 1), (1, 1, 0)]

/-- The number of corners bonded to a site. -/
def cornerBonds (p : Site) : ℕ := (corners.filter fun q => decide (Bonded p q)).length

/-- `1` if the two sites are bonded, otherwise `0`. -/
def link (p q : Site) : ℕ := if Bonded p q then 1 else 0

/-- The sites with every coordinate between `-1` and `2`. -/
def box : List Site :=
  ([-1, 0, 1, 2] : List ℤ).flatMap fun x => ([-1, 0, 1, 2] : List ℤ).flatMap fun y =>
    ([-1, 0, 1, 2] : List ℤ).map fun z => (x, y, z)

theorem coord_le_one {a b c : ℤ} (h : a ^ 2 + b ^ 2 + c ^ 2 = 2) : -1 ≤ a ∧ a ≤ 1 := by
  constructor <;> nlinarith [sq_nonneg b, sq_nonneg c]

/-- A site bonded to a corner lies in the box. -/
theorem mem_box_of_bonded {p q : Site} (hq : q ∈ corners) (h : Bonded p q) : p ∈ box := by
  obtain ⟨x, y, z⟩ := p
  obtain ⟨a, b, c⟩ := q
  unfold Bonded at h
  simp only at h
  have hx := coord_le_one h
  have hy := coord_le_one (a := y - b) (b := x - a) (c := z - c) (by linarith)
  have hz := coord_le_one (a := z - c) (b := x - a) (c := y - b) (by linarith)
  have hr : (0 ≤ a ∧ a ≤ 1) ∧ (0 ≤ b ∧ b ≤ 1) ∧ (0 ≤ c ∧ c ≤ 1) := by
    simp only [corners, List.mem_cons, Prod.mk.injEq, List.not_mem_nil, or_false] at hq
    omega
  simp only [box, List.mem_flatMap, List.mem_map, List.mem_cons, List.not_mem_nil, or_false,
    Prod.mk.injEq]
  exact ⟨x, by omega, y, by omega, z, by omega, rfl, rfl, rfl⟩

theorem box_check : ∀ u ∈ box, cornerBonds u = 1 → ∀ v ∈ box, cornerBonds v = 1 →
    Bonded u v → ∃ t ∈ corners, Bonded u t ∧ Bonded v t := by
  decide +kernel

theorem mem_box_of_cornerBonds {p : Site} (h : cornerBonds p = 1) : p ∈ box := by
  have hne : corners.filter (fun q => decide (Bonded p q)) ≠ [] := by
    intro e
    simp [cornerBonds, e] at h
  obtain ⟨q, hq⟩ := List.exists_mem_of_ne_nil _ hne
  rw [List.mem_filter] at hq
  exact mem_box_of_bonded hq.1 (by simpa using hq.2)

/-- **Two new sites with three new bonds, at least two each, form a triangle on one corner.** -/
theorem new_pair_is_triangle {u v : Site}
    (h3 : cornerBonds u + cornerBonds v + link u v = 3)
    (hu : 2 ≤ cornerBonds u + link u v) (hv : 2 ≤ cornerBonds v + link u v) :
    Bonded u v ∧ cornerBonds u = 1 ∧ cornerBonds v = 1 ∧
      ∃ t ∈ corners, Bonded u t ∧ Bonded v t := by
  by_cases hb : Bonded u v
  · have hl : link u v = 1 := by simp [link, hb]
    rw [hl] at h3 hu hv
    have h1 : cornerBonds u = 1 := by omega
    have h2 : cornerBonds v = 1 := by omega
    exact ⟨hb, h1, h2, box_check u (mem_box_of_cornerBonds h1) h1 v (mem_box_of_cornerBonds h2) h2 hb⟩
  · have hl : link u v = 0 := by simp [link, hb]
    rw [hl] at h3 hu hv
    omega

section Binding

variable {R : Type*} [CommRing R]

/-- Capped binding of the tetrahedron with a triangle on one corner. That corner has five bonds.
Five bonds, four faces and the tetrahedron contain it; four bonds and one face do not. -/
def haloBinding (b f t s c r : R) : R := b * (5 * s + 4) + f * (4 * c + 1) + t * r

/-- Capped binding of two tetrahedra glued along an edge. The shared edge joins two five-bonded
sites and has weight `s ^ 2`; eight bonds meet one such site and two meet none. Four faces contain
the shared edge and four contain one end of it. Each tetrahedron contains both ends. The pair of
tetrahedra is a hinge on the shared edge. -/
def bitetraBinding (b f t h s c r : R) : R :=
  b * (s ^ 2 + 8 * s + 2) + f * (4 * c ^ 2 + 4 * c) + t * (2 * r ^ 2) + h * s ^ 2

variable [LinearOrder R] [IsStrictOrderedRing R]

/-- A positive `n`-th root of `3 / 5` is larger than `1 / 2`, and its square than `1 / 4`. -/
theorem half_lt_root {x : R} {n : ℕ} (hn : n ≠ 0) (hx : 0 < x) (h : 5 * x ^ n = 3) :
    1 < 2 * x := by
  by_contra hc
  have h1 : 2 * x ≤ 1 := not_lt.mp hc
  have h2 : x ^ n ≤ x := by
    obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn
    have : x ^ m ≤ 1 := pow_le_one₀ hx.le (by linarith)
    calc x ^ (m + 1) = x ^ m * x := pow_succ x m
      _ ≤ 1 * x := mul_le_mul_of_nonneg_right this hx.le
      _ = x := one_mul x
  linarith

/-- **The glued tetrahedra bind more**, for every non-negative choice of the four weights with a
positive bond weight. -/
theorem halo_lt_bitetra {b f t h s c r : R} (hb : 0 < b) (hf : 0 ≤ f) (ht : 0 ≤ t) (hh : 0 ≤ h)
    (hs : 0 < s) (hc : 0 < c) (hr : 0 < r)
    (es : 5 * s ^ 2 = 3) (ec : 5 * c ^ 3 = 3) (er : 5 * r ^ 4 = 3) :
    haloBinding b f t s c r < bitetraBinding b f t h s c r := by
  have s1 := half_lt_root two_ne_zero hs es
  have c1 := half_lt_root three_ne_zero hc ec
  have r1 := half_lt_root four_ne_zero hr er
  have hbb : 0 < b * (s ^ 2 + 3 * s - 2) := mul_pos hb (by linarith)
  have hff : 0 ≤ f * (4 * c ^ 2 - 1) := mul_nonneg hf (by nlinarith)
  have htt : 0 ≤ t * (2 * r ^ 2 - r) := mul_nonneg ht (by nlinarith)
  have hhh : 0 ≤ h * s ^ 2 := mul_nonneg hh (sq_nonneg s)
  have e : bitetraBinding b f t h s c r - haloBinding b f t s c r =
      b * (s ^ 2 + 3 * s - 2) + f * (4 * c ^ 2 - 1) + t * (2 * r ^ 2 - r) + h * s ^ 2 := by
    unfold bitetraBinding haloBinding; ring
  linarith

/-- **Which shape three new bonds give, and how its binding compares.** -/
theorem halo_shape_and_binding :
    (∀ u v : Site, cornerBonds u + cornerBonds v + link u v = 3 → 2 ≤ cornerBonds u + link u v →
      2 ≤ cornerBonds v + link u v → Bonded u v ∧ cornerBonds u = 1 ∧ cornerBonds v = 1 ∧
        ∃ t ∈ corners, Bonded u t ∧ Bonded v t) ∧
    ∀ b f t h s c r : R, 0 < b → 0 ≤ f → 0 ≤ t → 0 ≤ h → 0 < s → 0 < c → 0 < r →
      5 * s ^ 2 = 3 → 5 * c ^ 3 = 3 → 5 * r ^ 4 = 3 →
        haloBinding b f t s c r < bitetraBinding b f t h s c r :=
  ⟨fun _ _ h3 hu hv => new_pair_is_triangle h3 hu hv,
    fun _ _ _ _ _ _ _ hb hf ht hh hs hc hr es ec er => halo_lt_bitetra hb hf ht hh hs hc hr es ec er⟩

end Binding

end QOU.Nuclear.LithiumSixGeometryEnergy
