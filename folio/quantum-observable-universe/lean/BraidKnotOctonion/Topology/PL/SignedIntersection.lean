/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Analysis.Convex.Combination
import Mathlib.Tactic.LinearCombination

set_option autoImplicit false

/-!
# Signed intersection of a segment with a triangle in `𝕜³`

The first layer of the linking number, over a linearly ordered commutative ring `𝕜`. No division is
used. For points of `𝕜³` (as `Fin 3 → 𝕜`) the orientation
`det4 a b c d` is the determinant of `b − a, c − a, d − a`. A segment `pq` **crosses** the
triangle `abc` when `p` and `q` lie on opposite sides of the plane `abc` and the three
orientations `det4 p q a b`, `det4 p q b c`, `det4 p q c a` agree in sign. The signed
intersection `iota p q a b c` is the sign of `det4 a b c q` on a crossing, and `0` otherwise.

A nonzero signed intersection gives a point of the plane that is a combination of `p, q` and of
`a, b, c` with nonnegative weights of the same positive total (`Crosses`, `iota_ne_zero_crosses`).
When positive scalars are invertible, as in an ordered field, this says that the segment meets the
triangle (`Crosses.meets`). Over a general ring it says more: over `ℤ` a segment has no points but
its two ends, so it can cross a triangle without meeting it.

## The two-triangle identity

For two triangles `T`, `D` in general position (no four of the six vertices coplanar),
the boundary of `T` meets `D` as often, with sign, as the boundary of `D` meets `T`:

    ι(∂T, D) = ι(∂D, T).

Geometrically, `T ∩ D` is empty or a segment whose two ends are crossings of an edge of one
triangle with the other. The proof here is algebraic: the six points have fifteen
orientations, and these obey the three-term Grassmann–Plücker relations (`plucker`, a ring
identity). The identity holds for every sign pattern obeying those relations
(`boundary_sign_identity`, checked by `decide` over all `2¹⁵` patterns), so it holds for
the actual points (`iotaBoundary_symm`).

This is the identity behind the invariance of the linking number under Δ-moves: a Δ-move
of one component across a triangle `T` changes its intersection with a cone surface over
the other component by `ι(∂T, cone)`, which equals `ι(∂ cone, T)`.

## Literature

The sign formula for a segment–triangle crossing is the standard orientation test of
computational geometry. The three-term Grassmann–Plücker relation is classical; see
A. Björner, M. Las Vergnas, B. Sturmfels, N. White, G. Ziegler, *Oriented Matroids*,
2nd ed., Cambridge Univ. Press 1999, §3.5.
-/

namespace QOU.MathlibExt.PL

variable {𝕜 : Type*} [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]

/-- The orientation of four points of `𝕜³`: the determinant of `b − a, c − a, d − a`. -/
def det4 (a b c d : Fin 3 → 𝕜) : 𝕜 :=
  (b 0 - a 0) * ((c 1 - a 1) * (d 2 - a 2) - (c 2 - a 2) * (d 1 - a 1)) -
  (b 1 - a 1) * ((c 0 - a 0) * (d 2 - a 2) - (c 2 - a 2) * (d 0 - a 0)) +
  (b 2 - a 2) * ((c 0 - a 0) * (d 1 - a 1) - (c 1 - a 1) * (d 0 - a 0))

/-- **Three-term Grassmann–Plücker relation** for orientations sharing two points. -/
theorem plucker (a b c d e f : Fin 3 → 𝕜) :
    det4 a b c d * det4 a b e f - det4 a b c e * det4 a b d f + det4 a b c f * det4 a b d e = 0 := by
  simp only [det4]; ring

/-- Whether a scalar is positive, as a `Bool`. -/
noncomputable def posB (x : 𝕜) : Bool := decide (0 < x)

/-- `+1` for `true`, `−1` for `false`. -/
def sI (b : Bool) : ℤ := if b then 1 else -1

lemma posB_neg {x : 𝕜} (h : x ≠ 0) : posB (-x) = !posB x := by
  unfold posB
  rcases lt_or_gt_of_ne h with h | h
  · simp [h.le, neg_pos.mpr h]
  · simp [h, not_lt.mpr (neg_nonpos.mpr h.le)]

lemma posB_mul {x y : 𝕜} (hx : x ≠ 0) (hy : y ≠ 0) : posB (x * y) = (posB x == posB y) := by
  unfold posB
  rcases lt_or_gt_of_ne hx with hx | hx <;> rcases lt_or_gt_of_ne hy with hy | hy
  · simp [mul_pos_of_neg_of_neg hx hy, not_lt.mpr hx.le, not_lt.mpr hy.le]
  · simp [not_lt.mpr (mul_nonpos_of_nonpos_of_nonneg hx.le hy.le), not_lt.mpr hx.le, hy]
  · simp [not_lt.mpr (mul_nonpos_of_nonneg_of_nonpos hx.le hy.le), hx, not_lt.mpr hy.le]
  · simp [mul_pos hx hy, hx, hy]

/-- Three nonzero scalars with `p₁ − p₂ + p₃ = 0`: `p₁`, `−p₂`, `p₃` are not all of one sign. -/
lemma gp_core {p₁ p₂ p₃ : 𝕜} (h : p₁ - p₂ + p₃ = 0) (h₁ : p₁ ≠ 0) (_h₂ : p₂ ≠ 0) (_h₃ : p₃ ≠ 0) :
    ¬ (posB p₁ = posB (-p₂) ∧ posB (-p₂) = posB p₃) := by
  unfold posB
  rintro ⟨e₁, e₂⟩
  rcases lt_or_gt_of_ne h₁ with h₁ | h₁
  · have : ¬ (0 < -p₂) := by simpa [not_lt.mpr h₁.le] using e₁.symm
    have : ¬ (0 < p₃) := by simpa [this] using e₂.symm
    linarith
  · have : 0 < -p₂ := by simpa [h₁] using e₁.symm
    have : 0 < p₃ := by simpa [this] using e₂.symm
    linarith

/-- The Grassmann–Plücker relation as a sign constraint. -/
lemma gp_real (a b c d e f : Fin 3 → 𝕜) (h₁ : det4 a b c d ≠ 0) (h₂ : det4 a b e f ≠ 0)
    (h₃ : det4 a b c e ≠ 0) (h₄ : det4 a b d f ≠ 0) (h₅ : det4 a b c f ≠ 0)
    (h₆ : det4 a b d e ≠ 0) :
    ¬ ((posB (det4 a b c d) == posB (det4 a b e f)) =
          (!(posB (det4 a b c e) == posB (det4 a b d f))) ∧
        (!(posB (det4 a b c e) == posB (det4 a b d f))) =
          (posB (det4 a b c f) == posB (det4 a b d e))) := by
  have := gp_core (plucker a b c d e f) (mul_ne_zero h₁ h₂) (mul_ne_zero h₃ h₄) (mul_ne_zero h₅ h₆)
  rwa [posB_neg (mul_ne_zero h₃ h₄), posB_mul h₁ h₂, posB_mul h₃ h₄, posB_mul h₅ h₆] at this

lemma det4_p0132 (x0 x1 x2 x3 : Fin 3 → 𝕜) :
    det4 x0 x1 x3 x2 = -det4 x0 x1 x2 x3 := by
  simp only [det4]; ring

lemma det4_p0213 (x0 x1 x2 x3 : Fin 3 → 𝕜) :
    det4 x0 x2 x1 x3 = -det4 x0 x1 x2 x3 := by
  simp only [det4]; ring

lemma det4_p0231 (x0 x1 x2 x3 : Fin 3 → 𝕜) :
    det4 x0 x2 x3 x1 = det4 x0 x1 x2 x3 := by
  simp only [det4]; ring

lemma det4_p0312 (x0 x1 x2 x3 : Fin 3 → 𝕜) :
    det4 x0 x3 x1 x2 = det4 x0 x1 x2 x3 := by
  simp only [det4]; ring

lemma det4_p0321 (x0 x1 x2 x3 : Fin 3 → 𝕜) :
    det4 x0 x3 x2 x1 = -det4 x0 x1 x2 x3 := by
  simp only [det4]; ring

lemma det4_p1023 (x0 x1 x2 x3 : Fin 3 → 𝕜) :
    det4 x1 x0 x2 x3 = -det4 x0 x1 x2 x3 := by
  simp only [det4]; ring

lemma det4_p1032 (x0 x1 x2 x3 : Fin 3 → 𝕜) :
    det4 x1 x0 x3 x2 = det4 x0 x1 x2 x3 := by
  simp only [det4]; ring

lemma det4_p1203 (x0 x1 x2 x3 : Fin 3 → 𝕜) :
    det4 x1 x2 x0 x3 = det4 x0 x1 x2 x3 := by
  simp only [det4]; ring

lemma det4_p1230 (x0 x1 x2 x3 : Fin 3 → 𝕜) :
    det4 x1 x2 x3 x0 = -det4 x0 x1 x2 x3 := by
  simp only [det4]; ring

lemma det4_p1302 (x0 x1 x2 x3 : Fin 3 → 𝕜) :
    det4 x1 x3 x0 x2 = -det4 x0 x1 x2 x3 := by
  simp only [det4]; ring

lemma det4_p1320 (x0 x1 x2 x3 : Fin 3 → 𝕜) :
    det4 x1 x3 x2 x0 = det4 x0 x1 x2 x3 := by
  simp only [det4]; ring

lemma det4_p2013 (x0 x1 x2 x3 : Fin 3 → 𝕜) :
    det4 x2 x0 x1 x3 = det4 x0 x1 x2 x3 := by
  simp only [det4]; ring

lemma det4_p2031 (x0 x1 x2 x3 : Fin 3 → 𝕜) :
    det4 x2 x0 x3 x1 = -det4 x0 x1 x2 x3 := by
  simp only [det4]; ring

lemma det4_p2103 (x0 x1 x2 x3 : Fin 3 → 𝕜) :
    det4 x2 x1 x0 x3 = -det4 x0 x1 x2 x3 := by
  simp only [det4]; ring

lemma det4_p2130 (x0 x1 x2 x3 : Fin 3 → 𝕜) :
    det4 x2 x1 x3 x0 = det4 x0 x1 x2 x3 := by
  simp only [det4]; ring

lemma det4_p2301 (x0 x1 x2 x3 : Fin 3 → 𝕜) :
    det4 x2 x3 x0 x1 = det4 x0 x1 x2 x3 := by
  simp only [det4]; ring

lemma det4_p2310 (x0 x1 x2 x3 : Fin 3 → 𝕜) :
    det4 x2 x3 x1 x0 = -det4 x0 x1 x2 x3 := by
  simp only [det4]; ring

lemma det4_p3012 (x0 x1 x2 x3 : Fin 3 → 𝕜) :
    det4 x3 x0 x1 x2 = -det4 x0 x1 x2 x3 := by
  simp only [det4]; ring

lemma det4_p3021 (x0 x1 x2 x3 : Fin 3 → 𝕜) :
    det4 x3 x0 x2 x1 = det4 x0 x1 x2 x3 := by
  simp only [det4]; ring

lemma det4_p3102 (x0 x1 x2 x3 : Fin 3 → 𝕜) :
    det4 x3 x1 x0 x2 = det4 x0 x1 x2 x3 := by
  simp only [det4]; ring

lemma det4_p3120 (x0 x1 x2 x3 : Fin 3 → 𝕜) :
    det4 x3 x1 x2 x0 = -det4 x0 x1 x2 x3 := by
  simp only [det4]; ring

lemma det4_p3201 (x0 x1 x2 x3 : Fin 3 → 𝕜) :
    det4 x3 x2 x0 x1 = -det4 x0 x1 x2 x3 := by
  simp only [det4]; ring

lemma det4_p3210 (x0 x1 x2 x3 : Fin 3 → 𝕜) :
    det4 x3 x2 x1 x0 = det4 x0 x1 x2 x3 := by
  simp only [det4]; ring

private instance boolForall (p : Bool → Prop) [DecidablePred p] : Decidable (∀ b, p b) :=
  decidable_of_iff (p false ∧ p true) ⟨fun h b => by cases b <;> simp_all, fun h => ⟨h _, h _⟩⟩

set_option maxRecDepth 100000 in
set_option synthInstance.maxHeartbeats 0 in
set_option synthInstance.maxSize 100000 in
set_option maxHeartbeats 0 in
/-- **The two-triangle identity on sign patterns.** For every assignment of signs to the
fifteen orientations of six points that obeys the three-term Grassmann–Plücker relations,
the signed count of edges of the first triangle crossing the second equals the signed count
of edges of the second crossing the first. -/
theorem boundary_sign_identity : ∀ x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 : Bool,
    ¬ ((x0 == x5) = (!(x1 == x4)) ∧ (!(x1 == x4)) = (x2 == x3)) →
    ¬ (((!x0) == x8) = (!((!x1) == x7)) ∧ (!((!x1) == x7)) = ((!x2) == x6)) →
    ¬ ((x0 == x9) = (!((!x3) == (!x7))) ∧ (!((!x3) == (!x7))) = ((!x4) == (!x6))) →
    ¬ ((x1 == (!x9)) = (!(x3 == (!x8))) ∧ (!(x3 == (!x8))) = ((!x5) == x6)) →
    ¬ ((x2 == x9) = (!(x4 == x8)) ∧ (!(x4 == x8)) = (x5 == x7)) →
    ¬ ((x0 == x12) = (!(x1 == x11)) ∧ (!(x1 == x11)) = (x2 == x10)) →
    ¬ (((!x0) == x13) = (!(x3 == (!x11))) ∧ (!(x3 == (!x11))) = (x4 == (!x10))) →
    ¬ (((!x1) == (!x13)) = (!((!x3) == (!x12))) ∧ (!((!x3) == (!x12))) = (x5 == x10)) →
    ¬ (((!x2) == x13) = (!((!x4) == x12)) ∧ (!((!x4) == x12)) = ((!x5) == x11)) →
    ¬ ((x0 == x14) = (!(x6 == x11)) ∧ (!(x6 == x11)) = (x7 == x10)) →
    ¬ ((x1 == (!x14)) = (!((!x6) == x12)) ∧ (!((!x6) == x12)) = (x8 == (!x10))) →
    ¬ ((x2 == x14) = (!((!x7) == (!x12))) ∧ (!((!x7) == (!x12))) = ((!x8) == (!x11))) →
    ¬ ((x3 == x14) = (!(x6 == x13)) ∧ (!(x6 == x13)) = (x9 == x10)) →
    ¬ ((x4 == (!x14)) = (!(x7 == (!x13))) ∧ (!(x7 == (!x13))) = ((!x9) == x11)) →
    ¬ ((x5 == x14) = (!(x8 == x13)) ∧ (!(x8 == x13)) = (x9 == x12)) →
    ((if (!x9) ≠ (!x13) ∧ x3 = x5 ∧ x5 = (!x4) then sI (!x13) else 0) +
      (if (!x13) ≠ (!x14) ∧ x10 = x12 ∧ x12 = (!x11) then sI (!x14) else 0) +
      (if (!x14) ≠ (!x9) ∧ (!x6) = (!x8) ∧ (!x8) = x7 then sI (!x9) else 0)) =
    ((if x0 ≠ x1 ∧ x3 = x10 ∧ x10 = (!x6) then sI x1 else 0) +
      (if x1 ≠ x2 ∧ x5 = x12 ∧ x12 = (!x8) then sI x2 else 0) +
      (if x2 ≠ x0 ∧ (!x4) = (!x11) ∧ (!x11) = x7 then sI x0 else 0)) := by
  decide

/-- The signed intersection of the segment `pq` with the triangle `abc`. -/
noncomputable def iota (p q a b c : Fin 3 → 𝕜) : ℤ :=
  if posB (det4 a b c p) ≠ posB (det4 a b c q) ∧ posB (det4 p q a b) = posB (det4 p q b c) ∧
      posB (det4 p q b c) = posB (det4 p q c a) then sI (posB (det4 a b c q)) else 0

lemma posB_ne {x y : 𝕜} (h : posB x ≠ posB y) : (0 < x ∧ y ≤ 0) ∨ (x ≤ 0 ∧ 0 < y) := by
  unfold posB at h
  by_cases hx : 0 < x <;> by_cases hy : 0 < y <;> simp_all [not_lt]

lemma posB_eq3 {x y z : 𝕜} (h₁ : posB x = posB y) (h₂ : posB y = posB z) :
    (0 < x ∧ 0 < y ∧ 0 < z) ∨ (x ≤ 0 ∧ y ≤ 0 ∧ z ≤ 0) := by
  unfold posB at h₁ h₂
  by_cases hx : 0 < x <;> by_cases hy : 0 < y <;> by_cases hz : 0 < z <;> simp_all [not_lt]

/-- **The segment `pq` crosses the triangle `abc`**: a combination of `p, q` and a combination of
`a, b, c`, with nonnegative weights of the same positive total, agree. This is a common point of the
two with the denominators cleared. -/
def Crosses (p q a b c : Fin 3 → 𝕜) : Prop :=
  ∃ s t u v w : 𝕜, 0 ≤ s ∧ 0 ≤ t ∧ 0 ≤ u ∧ 0 ≤ v ∧ 0 ≤ w ∧ 0 < s + t ∧ u + v + w = s + t ∧
    s • p + t • q = u • a + v • b + w • c

/-- **A nonzero signed intersection is a crossing.** -/
theorem iota_ne_zero_crosses {p q a b c : Fin 3 → 𝕜} (h : iota p q a b c ≠ 0) :
    Crosses p q a b c := by
  unfold iota at h
  split_ifs at h with hc
  swap
  · exact absurd rfl h
  obtain ⟨hs, ht₁, ht₂⟩ := hc
  have hS : det4 p q b c + det4 p q c a + det4 p q a b = det4 a b c q - det4 a b c p := by
    simp only [det4]; ring
  have hv : det4 a b c q • p - det4 a b c p • q =
      det4 p q b c • a + det4 p q c a • b + det4 p q a b • c := by
    ext i
    fin_cases i <;> simp [det4] <;> ring
  generalize det4 a b c p = s₁ at *
  generalize det4 a b c q = s₂ at *
  generalize det4 p q b c = d₁ at *
  generalize det4 p q c a = d₂ at *
  generalize det4 p q a b = d₃ at *
  rcases posB_ne hs with ⟨h1, h2⟩ | ⟨h1, h2⟩ <;>
    rcases posB_eq3 ht₁ ht₂ with ⟨e1, e2, e3⟩ | ⟨e1, e2, e3⟩
  · exfalso; linarith
  · refine ⟨-s₂, s₁, -d₁, -d₂, -d₃, by linarith, h1.le, by linarith, by linarith, by linarith,
      by linarith, by linarith, ?_⟩
    have := congrArg (- ·) hv
    simp only [neg_sub, neg_add_rev] at this
    simp only [neg_smul]
    rw [neg_add_eq_sub, this]; abel
  · refine ⟨s₂, -s₁, d₁, d₂, d₃, h2.le, by linarith, e2.le, e3.le, e1.le, by linarith,
      by linarith, ?_⟩
    rw [neg_smul, ← sub_eq_add_neg, hv]
  · exfalso; linarith

/-- When positive scalars are invertible, a combination of three points with nonnegative weights of
total `1` lies in their convex hull. -/
lemma mem_hull_of_weights (hu : ∀ x : 𝕜, 0 < x → IsUnit x) {a b c : Fin 3 → 𝕜} {u v w : 𝕜}
    (h1 : 0 ≤ u) (h2 : 0 ≤ v) (h3 : 0 ≤ w) (h : u + v + w = 1) :
    u • a + v • b + w • c ∈ convexHull 𝕜 {a, b, c} := by
  have ha : a ∈ convexHull 𝕜 {a, b, c} := subset_convexHull 𝕜 _ (by simp)
  have hb : b ∈ convexHull 𝕜 {a, b, c} := subset_convexHull 𝕜 _ (by simp)
  have hc : c ∈ convexHull 𝕜 {a, b, c} := subset_convexHull 𝕜 _ (by simp)
  have hC := convex_convexHull 𝕜 ({a, b, c} : Set (Fin 3 → 𝕜))
  rcases (add_nonneg h1 h2).eq_or_lt with h0 | h0
  · obtain rfl : u = 0 := by linarith
    obtain rfl : v = 0 := by linarith
    obtain rfl : w = 1 := by linarith
    simpa using hc
  · obtain ⟨r, hr⟩ := (hu _ h0).exists_left_inv
    have r0 : 0 ≤ r := (pos_of_mul_pos_left (by rw [hr]; exact one_pos) h0.le).le
    have hm := hC ha hb (mul_nonneg r0 h1) (mul_nonneg r0 h2) (by rw [← mul_add, hr])
    have := hC hm hc h0.le h3 h
    rwa [smul_add, smul_smul, smul_smul, show (u + v) * (r * u) = u by linear_combination u * hr,
      show (u + v) * (r * v) = v by linear_combination v * hr] at this

/-- **When positive scalars are invertible, a crossing is a common point** of the segment and the
triangle. -/
theorem Crosses.meets (hu : ∀ x : 𝕜, 0 < x → IsUnit x) {p q a b c : Fin 3 → 𝕜}
    (h : Crosses p q a b c) : ∃ x ∈ segment 𝕜 p q, x ∈ convexHull 𝕜 {a, b, c} := by
  obtain ⟨s, t, u, v, w, hs, ht, hu', hv, hw, h0, h1, e⟩ := h
  obtain ⟨r, hr⟩ := (hu _ h0).exists_left_inv
  have r0 : 0 ≤ r := (pos_of_mul_pos_left (by rw [hr]; exact one_pos) h0.le).le
  refine ⟨(r * s) • p + (r * t) • q, ⟨r * s, r * t, mul_nonneg r0 hs, mul_nonneg r0 ht,
    by rw [← mul_add, hr], rfl⟩, ?_⟩
  have key : (r * s) • p + (r * t) • q = (r * u) • a + (r * v) • b + (r * w) • c := by
    simp only [mul_smul, ← smul_add, e]
  rw [key]
  exact mem_hull_of_weights hu (mul_nonneg r0 hu') (mul_nonneg r0 hv) (mul_nonneg r0 hw)
    (by rw [← mul_add, ← mul_add, h1, hr])

/-- When positive scalars are invertible, a segment that misses a triangle does not cross it. -/
lemma not_crosses_of_disjoint (hu : ∀ x : 𝕜, 0 < x → IsUnit x) {p q a b c : Fin 3 → 𝕜}
    (h : Disjoint (segment 𝕜 p q) (convexHull 𝕜 {a, b, c})) : ¬ Crosses p q a b c := fun hc => by
  obtain ⟨x, hx, hx'⟩ := hc.meets hu
  exact Set.disjoint_left.1 h hx hx'

/-- Six points in general position: no four of them coplanar. -/
def GenPos6 (a0 a1 a2 b0 b1 b2 : Fin 3 → 𝕜) : Prop :=
  det4 a0 a1 a2 b0 ≠ 0 ∧
    det4 a0 a1 a2 b1 ≠ 0 ∧
    det4 a0 a1 a2 b2 ≠ 0 ∧
    det4 a0 a1 b0 b1 ≠ 0 ∧
    det4 a0 a1 b0 b2 ≠ 0 ∧
    det4 a0 a1 b1 b2 ≠ 0 ∧
    det4 a0 a2 b0 b1 ≠ 0 ∧
    det4 a0 a2 b0 b2 ≠ 0 ∧
    det4 a0 a2 b1 b2 ≠ 0 ∧
    det4 a0 b0 b1 b2 ≠ 0 ∧
    det4 a1 a2 b0 b1 ≠ 0 ∧
    det4 a1 a2 b0 b2 ≠ 0 ∧
    det4 a1 a2 b1 b2 ≠ 0 ∧
    det4 a1 b0 b1 b2 ≠ 0 ∧
    det4 a2 b0 b1 b2 ≠ 0

set_option maxHeartbeats 0 in
/-- **The two-triangle identity.** For triangles `a₀a₁a₂` and `b₀b₁b₂` in general position,
the signed intersection of the boundary of each with the other agree. -/
theorem iotaBoundary_symm {a0 a1 a2 b0 b1 b2 : Fin 3 → 𝕜} (h : GenPos6 a0 a1 a2 b0 b1 b2) :
    iota a0 a1 b0 b1 b2 + iota a1 a2 b0 b1 b2 + iota a2 a0 b0 b1 b2 =
      iota b0 b1 a0 a1 a2 + iota b1 b2 a0 a1 a2 + iota b2 b0 a0 a1 a2 := by
  obtain ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14⟩ := h
  have g0 := gp_real a0 a1 a2 b0 b1 b2
    h0
    h5
    h1
    h4
    h2
    h3
  have g1 := gp_real a0 a2 a1 b0 b1 b2
    (by rw [det4_p0213 a0 a1 a2 b0]; simpa using h0)
    h8
    (by rw [det4_p0213 a0 a1 a2 b1]; simpa using h1)
    h7
    (by rw [det4_p0213 a0 a1 a2 b2]; simpa using h2)
    h6
  have g2 := gp_real a0 b0 a1 a2 b1 b2
    (by rw [det4_p0312 a0 a1 a2 b0]; simpa using h0)
    h9
    (by rw [det4_p0213 a0 a1 b0 b1]; simpa using h3)
    (by rw [det4_p0213 a0 a2 b0 b2]; simpa using h7)
    (by rw [det4_p0213 a0 a1 b0 b2]; simpa using h4)
    (by rw [det4_p0213 a0 a2 b0 b1]; simpa using h6)
  have g3 := gp_real a0 b1 a1 a2 b0 b2
    (by rw [det4_p0312 a0 a1 a2 b1]; simpa using h1)
    (by rw [det4_p0213 a0 b0 b1 b2]; simpa using h9)
    (by rw [det4_p0312 a0 a1 b0 b1]; simpa using h3)
    (by rw [det4_p0213 a0 a2 b1 b2]; simpa using h8)
    (by rw [det4_p0213 a0 a1 b1 b2]; simpa using h5)
    (by rw [det4_p0312 a0 a2 b0 b1]; simpa using h6)
  have g4 := gp_real a0 b2 a1 a2 b0 b1
    (by rw [det4_p0312 a0 a1 a2 b2]; simpa using h2)
    (by rw [det4_p0312 a0 b0 b1 b2]; simpa using h9)
    (by rw [det4_p0312 a0 a1 b0 b2]; simpa using h4)
    (by rw [det4_p0312 a0 a2 b1 b2]; simpa using h8)
    (by rw [det4_p0312 a0 a1 b1 b2]; simpa using h5)
    (by rw [det4_p0312 a0 a2 b0 b2]; simpa using h7)
  have g5 := gp_real a1 a2 a0 b0 b1 b2
    (by rw [det4_p1203 a0 a1 a2 b0]; simpa using h0)
    h12
    (by rw [det4_p1203 a0 a1 a2 b1]; simpa using h1)
    h11
    (by rw [det4_p1203 a0 a1 a2 b2]; simpa using h2)
    h10
  have g6 := gp_real a1 b0 a0 a2 b1 b2
    (by rw [det4_p1302 a0 a1 a2 b0]; simpa using h0)
    h13
    (by rw [det4_p1203 a0 a1 b0 b1]; simpa using h3)
    (by rw [det4_p0213 a1 a2 b0 b2]; simpa using h11)
    (by rw [det4_p1203 a0 a1 b0 b2]; simpa using h4)
    (by rw [det4_p0213 a1 a2 b0 b1]; simpa using h10)
  have g7 := gp_real a1 b1 a0 a2 b0 b2
    (by rw [det4_p1302 a0 a1 a2 b1]; simpa using h1)
    (by rw [det4_p0213 a1 b0 b1 b2]; simpa using h13)
    (by rw [det4_p1302 a0 a1 b0 b1]; simpa using h3)
    (by rw [det4_p0213 a1 a2 b1 b2]; simpa using h12)
    (by rw [det4_p1203 a0 a1 b1 b2]; simpa using h5)
    (by rw [det4_p0312 a1 a2 b0 b1]; simpa using h10)
  have g8 := gp_real a1 b2 a0 a2 b0 b1
    (by rw [det4_p1302 a0 a1 a2 b2]; simpa using h2)
    (by rw [det4_p0312 a1 b0 b1 b2]; simpa using h13)
    (by rw [det4_p1302 a0 a1 b0 b2]; simpa using h4)
    (by rw [det4_p0312 a1 a2 b1 b2]; simpa using h12)
    (by rw [det4_p1302 a0 a1 b1 b2]; simpa using h5)
    (by rw [det4_p0312 a1 a2 b0 b2]; simpa using h11)
  have g9 := gp_real a2 b0 a0 a1 b1 b2
    (by rw [det4_p2301 a0 a1 a2 b0]; simpa using h0)
    h14
    (by rw [det4_p1203 a0 a2 b0 b1]; simpa using h6)
    (by rw [det4_p1203 a1 a2 b0 b2]; simpa using h11)
    (by rw [det4_p1203 a0 a2 b0 b2]; simpa using h7)
    (by rw [det4_p1203 a1 a2 b0 b1]; simpa using h10)
  have g10 := gp_real a2 b1 a0 a1 b0 b2
    (by rw [det4_p2301 a0 a1 a2 b1]; simpa using h1)
    (by rw [det4_p0213 a2 b0 b1 b2]; simpa using h14)
    (by rw [det4_p1302 a0 a2 b0 b1]; simpa using h6)
    (by rw [det4_p1203 a1 a2 b1 b2]; simpa using h12)
    (by rw [det4_p1203 a0 a2 b1 b2]; simpa using h8)
    (by rw [det4_p1302 a1 a2 b0 b1]; simpa using h10)
  have g11 := gp_real a2 b2 a0 a1 b0 b1
    (by rw [det4_p2301 a0 a1 a2 b2]; simpa using h2)
    (by rw [det4_p0312 a2 b0 b1 b2]; simpa using h14)
    (by rw [det4_p1302 a0 a2 b0 b2]; simpa using h7)
    (by rw [det4_p1302 a1 a2 b1 b2]; simpa using h12)
    (by rw [det4_p1302 a0 a2 b1 b2]; simpa using h8)
    (by rw [det4_p1302 a1 a2 b0 b2]; simpa using h11)
  have g12 := gp_real b0 b1 a0 a1 a2 b2
    (by rw [det4_p2301 a0 a1 b0 b1]; simpa using h3)
    (by rw [det4_p1203 a2 b0 b1 b2]; simpa using h14)
    (by rw [det4_p2301 a0 a2 b0 b1]; simpa using h6)
    (by rw [det4_p1203 a1 b0 b1 b2]; simpa using h13)
    (by rw [det4_p1203 a0 b0 b1 b2]; simpa using h9)
    (by rw [det4_p2301 a1 a2 b0 b1]; simpa using h10)
  have g13 := gp_real b0 b2 a0 a1 a2 b1
    (by rw [det4_p2301 a0 a1 b0 b2]; simpa using h4)
    (by rw [det4_p1302 a2 b0 b1 b2]; simpa using h14)
    (by rw [det4_p2301 a0 a2 b0 b2]; simpa using h7)
    (by rw [det4_p1302 a1 b0 b1 b2]; simpa using h13)
    (by rw [det4_p1302 a0 b0 b1 b2]; simpa using h9)
    (by rw [det4_p2301 a1 a2 b0 b2]; simpa using h11)
  have g14 := gp_real b1 b2 a0 a1 a2 b0
    (by rw [det4_p2301 a0 a1 b1 b2]; simpa using h5)
    (by rw [det4_p2301 a2 b0 b1 b2]; simpa using h14)
    (by rw [det4_p2301 a0 a2 b1 b2]; simpa using h8)
    (by rw [det4_p2301 a1 b0 b1 b2]; simpa using h13)
    (by rw [det4_p2301 a0 b0 b1 b2]; simpa using h9)
    (by rw [det4_p2301 a1 a2 b1 b2]; simpa using h12)
  have e0153 : posB (det4 a0 a1 b2 b0) = !posB (det4 a0 a1 b0 b2) := by
    rw [det4_p0132 a0 a1 b0 b2]; exact posB_neg h4
  have e0213 : posB (det4 a0 a2 a1 b0) = !posB (det4 a0 a1 a2 b0) := by
    rw [det4_p0213 a0 a1 a2 b0]; exact posB_neg h0
  have e0214 : posB (det4 a0 a2 a1 b1) = !posB (det4 a0 a1 a2 b1) := by
    rw [det4_p0213 a0 a1 a2 b1]; exact posB_neg h1
  have e0215 : posB (det4 a0 a2 a1 b2) = !posB (det4 a0 a1 a2 b2) := by
    rw [det4_p0213 a0 a1 a2 b2]; exact posB_neg h2
  have e0312 : posB (det4 a0 b0 a1 a2) = posB (det4 a0 a1 a2 b0) := by
    rw [det4_p0312 a0 a1 a2 b0]
  have e0314 : posB (det4 a0 b0 a1 b1) = !posB (det4 a0 a1 b0 b1) := by
    rw [det4_p0213 a0 a1 b0 b1]; exact posB_neg h3
  have e0315 : posB (det4 a0 b0 a1 b2) = !posB (det4 a0 a1 b0 b2) := by
    rw [det4_p0213 a0 a1 b0 b2]; exact posB_neg h4
  have e0324 : posB (det4 a0 b0 a2 b1) = !posB (det4 a0 a2 b0 b1) := by
    rw [det4_p0213 a0 a2 b0 b1]; exact posB_neg h6
  have e0325 : posB (det4 a0 b0 a2 b2) = !posB (det4 a0 a2 b0 b2) := by
    rw [det4_p0213 a0 a2 b0 b2]; exact posB_neg h7
  have e0412 : posB (det4 a0 b1 a1 a2) = posB (det4 a0 a1 a2 b1) := by
    rw [det4_p0312 a0 a1 a2 b1]
  have e0413 : posB (det4 a0 b1 a1 b0) = posB (det4 a0 a1 b0 b1) := by
    rw [det4_p0312 a0 a1 b0 b1]
  have e0415 : posB (det4 a0 b1 a1 b2) = !posB (det4 a0 a1 b1 b2) := by
    rw [det4_p0213 a0 a1 b1 b2]; exact posB_neg h5
  have e0423 : posB (det4 a0 b1 a2 b0) = posB (det4 a0 a2 b0 b1) := by
    rw [det4_p0312 a0 a2 b0 b1]
  have e0425 : posB (det4 a0 b1 a2 b2) = !posB (det4 a0 a2 b1 b2) := by
    rw [det4_p0213 a0 a2 b1 b2]; exact posB_neg h8
  have e0435 : posB (det4 a0 b1 b0 b2) = !posB (det4 a0 b0 b1 b2) := by
    rw [det4_p0213 a0 b0 b1 b2]; exact posB_neg h9
  have e0512 : posB (det4 a0 b2 a1 a2) = posB (det4 a0 a1 a2 b2) := by
    rw [det4_p0312 a0 a1 a2 b2]
  have e0513 : posB (det4 a0 b2 a1 b0) = posB (det4 a0 a1 b0 b2) := by
    rw [det4_p0312 a0 a1 b0 b2]
  have e0514 : posB (det4 a0 b2 a1 b1) = posB (det4 a0 a1 b1 b2) := by
    rw [det4_p0312 a0 a1 b1 b2]
  have e0523 : posB (det4 a0 b2 a2 b0) = posB (det4 a0 a2 b0 b2) := by
    rw [det4_p0312 a0 a2 b0 b2]
  have e0524 : posB (det4 a0 b2 a2 b1) = posB (det4 a0 a2 b1 b2) := by
    rw [det4_p0312 a0 a2 b1 b2]
  have e0534 : posB (det4 a0 b2 b0 b1) = posB (det4 a0 b0 b1 b2) := by
    rw [det4_p0312 a0 b0 b1 b2]
  have e1203 : posB (det4 a1 a2 a0 b0) = posB (det4 a0 a1 a2 b0) := by
    rw [det4_p1203 a0 a1 a2 b0]
  have e1204 : posB (det4 a1 a2 a0 b1) = posB (det4 a0 a1 a2 b1) := by
    rw [det4_p1203 a0 a1 a2 b1]
  have e1205 : posB (det4 a1 a2 a0 b2) = posB (det4 a0 a1 a2 b2) := by
    rw [det4_p1203 a0 a1 a2 b2]
  have e1253 : posB (det4 a1 a2 b2 b0) = !posB (det4 a1 a2 b0 b2) := by
    rw [det4_p0132 a1 a2 b0 b2]; exact posB_neg h11
  have e1302 : posB (det4 a1 b0 a0 a2) = !posB (det4 a0 a1 a2 b0) := by
    rw [det4_p1302 a0 a1 a2 b0]; exact posB_neg h0
  have e1304 : posB (det4 a1 b0 a0 b1) = posB (det4 a0 a1 b0 b1) := by
    rw [det4_p1203 a0 a1 b0 b1]
  have e1305 : posB (det4 a1 b0 a0 b2) = posB (det4 a0 a1 b0 b2) := by
    rw [det4_p1203 a0 a1 b0 b2]
  have e1324 : posB (det4 a1 b0 a2 b1) = !posB (det4 a1 a2 b0 b1) := by
    rw [det4_p0213 a1 a2 b0 b1]; exact posB_neg h10
  have e1325 : posB (det4 a1 b0 a2 b2) = !posB (det4 a1 a2 b0 b2) := by
    rw [det4_p0213 a1 a2 b0 b2]; exact posB_neg h11
  have e1402 : posB (det4 a1 b1 a0 a2) = !posB (det4 a0 a1 a2 b1) := by
    rw [det4_p1302 a0 a1 a2 b1]; exact posB_neg h1
  have e1403 : posB (det4 a1 b1 a0 b0) = !posB (det4 a0 a1 b0 b1) := by
    rw [det4_p1302 a0 a1 b0 b1]; exact posB_neg h3
  have e1405 : posB (det4 a1 b1 a0 b2) = posB (det4 a0 a1 b1 b2) := by
    rw [det4_p1203 a0 a1 b1 b2]
  have e1423 : posB (det4 a1 b1 a2 b0) = posB (det4 a1 a2 b0 b1) := by
    rw [det4_p0312 a1 a2 b0 b1]
  have e1425 : posB (det4 a1 b1 a2 b2) = !posB (det4 a1 a2 b1 b2) := by
    rw [det4_p0213 a1 a2 b1 b2]; exact posB_neg h12
  have e1435 : posB (det4 a1 b1 b0 b2) = !posB (det4 a1 b0 b1 b2) := by
    rw [det4_p0213 a1 b0 b1 b2]; exact posB_neg h13
  have e1502 : posB (det4 a1 b2 a0 a2) = !posB (det4 a0 a1 a2 b2) := by
    rw [det4_p1302 a0 a1 a2 b2]; exact posB_neg h2
  have e1503 : posB (det4 a1 b2 a0 b0) = !posB (det4 a0 a1 b0 b2) := by
    rw [det4_p1302 a0 a1 b0 b2]; exact posB_neg h4
  have e1504 : posB (det4 a1 b2 a0 b1) = !posB (det4 a0 a1 b1 b2) := by
    rw [det4_p1302 a0 a1 b1 b2]; exact posB_neg h5
  have e1523 : posB (det4 a1 b2 a2 b0) = posB (det4 a1 a2 b0 b2) := by
    rw [det4_p0312 a1 a2 b0 b2]
  have e1524 : posB (det4 a1 b2 a2 b1) = posB (det4 a1 a2 b1 b2) := by
    rw [det4_p0312 a1 a2 b1 b2]
  have e1534 : posB (det4 a1 b2 b0 b1) = posB (det4 a1 b0 b1 b2) := by
    rw [det4_p0312 a1 b0 b1 b2]
  have e2034 : posB (det4 a2 a0 b0 b1) = !posB (det4 a0 a2 b0 b1) := by
    rw [det4_p1023 a0 a2 b0 b1]; exact posB_neg h6
  have e2045 : posB (det4 a2 a0 b1 b2) = !posB (det4 a0 a2 b1 b2) := by
    rw [det4_p1023 a0 a2 b1 b2]; exact posB_neg h8
  have e2053 : posB (det4 a2 a0 b2 b0) = posB (det4 a0 a2 b0 b2) := by
    rw [det4_p1032 a0 a2 b0 b2]
  have e2301 : posB (det4 a2 b0 a0 a1) = posB (det4 a0 a1 a2 b0) := by
    rw [det4_p2301 a0 a1 a2 b0]
  have e2304 : posB (det4 a2 b0 a0 b1) = posB (det4 a0 a2 b0 b1) := by
    rw [det4_p1203 a0 a2 b0 b1]
  have e2305 : posB (det4 a2 b0 a0 b2) = posB (det4 a0 a2 b0 b2) := by
    rw [det4_p1203 a0 a2 b0 b2]
  have e2314 : posB (det4 a2 b0 a1 b1) = posB (det4 a1 a2 b0 b1) := by
    rw [det4_p1203 a1 a2 b0 b1]
  have e2315 : posB (det4 a2 b0 a1 b2) = posB (det4 a1 a2 b0 b2) := by
    rw [det4_p1203 a1 a2 b0 b2]
  have e2401 : posB (det4 a2 b1 a0 a1) = posB (det4 a0 a1 a2 b1) := by
    rw [det4_p2301 a0 a1 a2 b1]
  have e2403 : posB (det4 a2 b1 a0 b0) = !posB (det4 a0 a2 b0 b1) := by
    rw [det4_p1302 a0 a2 b0 b1]; exact posB_neg h6
  have e2405 : posB (det4 a2 b1 a0 b2) = posB (det4 a0 a2 b1 b2) := by
    rw [det4_p1203 a0 a2 b1 b2]
  have e2413 : posB (det4 a2 b1 a1 b0) = !posB (det4 a1 a2 b0 b1) := by
    rw [det4_p1302 a1 a2 b0 b1]; exact posB_neg h10
  have e2415 : posB (det4 a2 b1 a1 b2) = posB (det4 a1 a2 b1 b2) := by
    rw [det4_p1203 a1 a2 b1 b2]
  have e2435 : posB (det4 a2 b1 b0 b2) = !posB (det4 a2 b0 b1 b2) := by
    rw [det4_p0213 a2 b0 b1 b2]; exact posB_neg h14
  have e2501 : posB (det4 a2 b2 a0 a1) = posB (det4 a0 a1 a2 b2) := by
    rw [det4_p2301 a0 a1 a2 b2]
  have e2503 : posB (det4 a2 b2 a0 b0) = !posB (det4 a0 a2 b0 b2) := by
    rw [det4_p1302 a0 a2 b0 b2]; exact posB_neg h7
  have e2504 : posB (det4 a2 b2 a0 b1) = !posB (det4 a0 a2 b1 b2) := by
    rw [det4_p1302 a0 a2 b1 b2]; exact posB_neg h8
  have e2513 : posB (det4 a2 b2 a1 b0) = !posB (det4 a1 a2 b0 b2) := by
    rw [det4_p1302 a1 a2 b0 b2]; exact posB_neg h11
  have e2514 : posB (det4 a2 b2 a1 b1) = !posB (det4 a1 a2 b1 b2) := by
    rw [det4_p1302 a1 a2 b1 b2]; exact posB_neg h12
  have e2534 : posB (det4 a2 b2 b0 b1) = posB (det4 a2 b0 b1 b2) := by
    rw [det4_p0312 a2 b0 b1 b2]
  have e3401 : posB (det4 b0 b1 a0 a1) = posB (det4 a0 a1 b0 b1) := by
    rw [det4_p2301 a0 a1 b0 b1]
  have e3402 : posB (det4 b0 b1 a0 a2) = posB (det4 a0 a2 b0 b1) := by
    rw [det4_p2301 a0 a2 b0 b1]
  have e3405 : posB (det4 b0 b1 a0 b2) = posB (det4 a0 b0 b1 b2) := by
    rw [det4_p1203 a0 b0 b1 b2]
  have e3412 : posB (det4 b0 b1 a1 a2) = posB (det4 a1 a2 b0 b1) := by
    rw [det4_p2301 a1 a2 b0 b1]
  have e3415 : posB (det4 b0 b1 a1 b2) = posB (det4 a1 b0 b1 b2) := by
    rw [det4_p1203 a1 b0 b1 b2]
  have e3420 : posB (det4 b0 b1 a2 a0) = !posB (det4 a0 a2 b0 b1) := by
    rw [det4_p2310 a0 a2 b0 b1]; exact posB_neg h6
  have e3425 : posB (det4 b0 b1 a2 b2) = posB (det4 a2 b0 b1 b2) := by
    rw [det4_p1203 a2 b0 b1 b2]
  have e3450 : posB (det4 b0 b1 b2 a0) = !posB (det4 a0 b0 b1 b2) := by
    rw [det4_p1230 a0 b0 b1 b2]; exact posB_neg h9
  have e3451 : posB (det4 b0 b1 b2 a1) = !posB (det4 a1 b0 b1 b2) := by
    rw [det4_p1230 a1 b0 b1 b2]; exact posB_neg h13
  have e3452 : posB (det4 b0 b1 b2 a2) = !posB (det4 a2 b0 b1 b2) := by
    rw [det4_p1230 a2 b0 b1 b2]; exact posB_neg h14
  have e3501 : posB (det4 b0 b2 a0 a1) = posB (det4 a0 a1 b0 b2) := by
    rw [det4_p2301 a0 a1 b0 b2]
  have e3502 : posB (det4 b0 b2 a0 a2) = posB (det4 a0 a2 b0 b2) := by
    rw [det4_p2301 a0 a2 b0 b2]
  have e3504 : posB (det4 b0 b2 a0 b1) = !posB (det4 a0 b0 b1 b2) := by
    rw [det4_p1302 a0 b0 b1 b2]; exact posB_neg h9
  have e3512 : posB (det4 b0 b2 a1 a2) = posB (det4 a1 a2 b0 b2) := by
    rw [det4_p2301 a1 a2 b0 b2]
  have e3514 : posB (det4 b0 b2 a1 b1) = !posB (det4 a1 b0 b1 b2) := by
    rw [det4_p1302 a1 b0 b1 b2]; exact posB_neg h13
  have e3524 : posB (det4 b0 b2 a2 b1) = !posB (det4 a2 b0 b1 b2) := by
    rw [det4_p1302 a2 b0 b1 b2]; exact posB_neg h14
  have e4501 : posB (det4 b1 b2 a0 a1) = posB (det4 a0 a1 b1 b2) := by
    rw [det4_p2301 a0 a1 b1 b2]
  have e4502 : posB (det4 b1 b2 a0 a2) = posB (det4 a0 a2 b1 b2) := by
    rw [det4_p2301 a0 a2 b1 b2]
  have e4503 : posB (det4 b1 b2 a0 b0) = posB (det4 a0 b0 b1 b2) := by
    rw [det4_p2301 a0 b0 b1 b2]
  have e4512 : posB (det4 b1 b2 a1 a2) = posB (det4 a1 a2 b1 b2) := by
    rw [det4_p2301 a1 a2 b1 b2]
  have e4513 : posB (det4 b1 b2 a1 b0) = posB (det4 a1 b0 b1 b2) := by
    rw [det4_p2301 a1 b0 b1 b2]
  have e4520 : posB (det4 b1 b2 a2 a0) = !posB (det4 a0 a2 b1 b2) := by
    rw [det4_p2310 a0 a2 b1 b2]; exact posB_neg h8
  have e4523 : posB (det4 b1 b2 a2 b0) = posB (det4 a2 b0 b1 b2) := by
    rw [det4_p2301 a2 b0 b1 b2]
  have e5301 : posB (det4 b2 b0 a0 a1) = !posB (det4 a0 a1 b0 b2) := by
    rw [det4_p3201 a0 a1 b0 b2]; exact posB_neg h4
  have e5312 : posB (det4 b2 b0 a1 a2) = !posB (det4 a1 a2 b0 b2) := by
    rw [det4_p3201 a1 a2 b0 b2]; exact posB_neg h11
  have e5320 : posB (det4 b2 b0 a2 a0) = posB (det4 a0 a2 b0 b2) := by
    rw [det4_p3210 a0 a2 b0 b2]
  simp only [iota]
  simp only [e0153, e0213, e0214, e0215, e0312, e0314, e0315, e0324, e0325, e0412, e0413, e0415, e0423, e0425, e0435, e0512, e0513, e0514, e0523, e0524, e0534, e1203, e1204, e1205, e1253, e1302, e1304, e1305, e1324, e1325, e1402, e1403, e1405, e1423, e1425, e1435, e1502, e1503, e1504, e1523, e1524, e1534, e2034, e2045, e2053, e2301, e2304, e2305, e2314, e2315, e2401, e2403, e2405, e2413, e2415, e2435, e2501, e2503, e2504, e2513, e2514, e2534, e3401, e3402, e3405, e3412, e3415, e3420, e3425, e3450, e3451, e3452, e3501, e3502, e3504, e3512, e3514, e3524, e4501, e4502, e4503, e4512, e4513, e4520, e4523, e5301, e5312, e5320] at *
  exact boundary_sign_identity _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ g0 g1 g2 g3 g4 g5 g6 g7 g8 g9 g10 g11 g12 g13 g14

end QOU.MathlibExt.PL
