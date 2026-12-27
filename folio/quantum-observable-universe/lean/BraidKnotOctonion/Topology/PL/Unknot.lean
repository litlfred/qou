/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Analysis.Convex.Segment
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# Algebraic & ordered-field unknot recognition primitives (`0` `ℝ` imports)

Extracts the `[CommRing R]`, `[IsDomain R]`, and `[Field K] [LinearOrder K] [IsStrictOrderedRing K]`
foundations of `Unknot`:

* `segment_subset_union_of_mem_field`: `[a, b] ⊆ [a, c] ∪ [c, b]` for `c ∈ segment K a b` over any
  strict linearly ordered field `K` and `K`-vector space `E`.
* `det01R`, `coeffs_uniqueR`: `2 × 2` Cramér determinant and coefficient uniqueness over any
  integral domain `R`.
* `triSegR`, `triSegR_pieceInjective`: piecewise-affine triangle parametrisation and half-open
  piece injectivity over any strict linearly ordered field `K`.
* `tri_det_homotopy_pos`: strict positivity of `det01R` along the straight-line homotopy to the
  standard basis triangle over any strict linearly ordered commutative ring `K`.

(The Euclidean-`ℝ³` `PolygonalLink` / `DeltaEquiv` wrappers live in
`QOU.Transcendental.BraidKnotOctonion.UnknotReal`.)
-/

namespace QOU.MathlibExt.PL

open Set

section OrderedFieldSegment

variable {K E : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
  [AddCommGroup E] [Module K E]

/-- `[a, b] ⊆ [a, c] ∪ [c, b]` when `c ∈ segment K a b`, over any strict linearly ordered field `K`. -/
theorem segment_subset_union_of_mem_field {a b c : E} (hc : c ∈ segment K a b) :
    segment K a b ⊆ segment K a c ∪ segment K c b := by
  rw [segment_eq_image_lineMap] at hc
  obtain ⟨s, ⟨hs0, hs1⟩, rfl⟩ := hc
  intro p hp
  rw [segment_eq_image_lineMap] at hp
  obtain ⟨θ, ⟨hθ0, hθ1⟩, rfl⟩ := hp
  rcases le_total θ s with h | h
  · left
    rcases hs0.lt_or_eq with hs | rfl
    · rw [segment_eq_image_lineMap]
      refine ⟨θ / s, ⟨div_nonneg hθ0 hs0, (div_le_one hs).2 h⟩, ?_⟩
      simp only [AffineMap.lineMap_apply_module]
      rw [show (1 - θ / s) • a + (θ / s) • ((1 - s) • a + s • b) =
        (1 - θ / s * s) • a + (θ / s * s) • b by module]
      rw [div_mul_cancel₀ θ hs.ne']
    · have : θ = 0 := le_antisymm h hθ0
      subst this
      simp only [AffineMap.lineMap_apply_zero]
      exact left_mem_segment K _ _
  · right
    rcases hs1.lt_or_eq with hs | rfl
    · rw [segment_eq_image_lineMap]
      refine ⟨(θ - s) / (1 - s), ⟨div_nonneg (by linarith) (by linarith),
        (div_le_one (by linarith)).2 (by linarith)⟩, ?_⟩
      simp only [AffineMap.lineMap_apply_module]
      have h1 : (1 - s) ≠ 0 := by linarith
      rw [show (1 - (θ - s) / (1 - s)) • ((1 - s) • a + s • b) + ((θ - s) / (1 - s)) • b =
          ((1 - (θ - s) / (1 - s)) * (1 - s)) • a +
            ((1 - (θ - s) / (1 - s)) * s + (θ - s) / (1 - s)) • b by module]
      congr 2
      · linear_combination (-(θ - s)) * mul_inv_cancel₀ h1
      · linear_combination (θ - s) * mul_inv_cancel₀ h1
    · have : θ = 1 := le_antisymm hθ1 h
      subst this
      simp only [AffineMap.lineMap_apply_one]
      exact right_mem_segment K _ _

end OrderedFieldSegment

section TrianglesAlgebraic

/-- Determinant of the first two coordinates in `R³` over any `[CommRing R]`. -/
def det01R {R : Type*} [CommRing R] (U W : Fin 3 → R) : R := U 0 * W 1 - U 1 * W 0

/-- Cramér uniqueness for `2 × 2` planar combinations over any integral domain `R`. -/
lemma coeffs_uniqueR {R : Type*} [CommRing R] [IsDomain R] {U W : Fin 3 → R}
    (hd : det01R U W ≠ 0) {α β α' β' : R}
    (h0 : α * U 0 + β * W 0 = α' * U 0 + β' * W 0)
    (h1 : α * U 1 + β * W 1 = α' * U 1 + β' * W 1) : α = α' ∧ β = β' := by
  unfold det01R at hd
  constructor
  · have h : (α - α') * (U 0 * W 1 - U 1 * W 0) = 0 := by
      linear_combination W 1 * h0 - W 0 * h1
    exact sub_eq_zero.mp ((mul_eq_zero.mp h).resolve_right hd)
  · have h : (β - β') * (U 0 * W 1 - U 1 * W 0) = 0 := by
      linear_combination U 0 * h1 - U 1 * h0
    exact sub_eq_zero.mp ((mul_eq_zero.mp h).resolve_right hd)

/-- Edge parametrisation of a triangle `(A, B, C)` in `R³` over any `[CommRing R]`. -/
def triSegR {R : Type*} [CommRing R] (A B C : Fin 3 → R) (i : Fin 3) (u : R) : Fin 3 → R :=
  A + (![u, 1 - u, 0] : Fin 3 → R) i • (B - A) + (![0, u, 1 - u] : Fin 3 → R) i • (C - A)

/-- Half-open piece injectivity of a non-collinear triangle over any strict ordered field `K`. -/
theorem triSegR_pieceInjective {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {A B C : Fin 3 → K} (hd : det01R (B - A) (C - A) ≠ 0)
    {i j : Fin 3} {u u' : K} (hu : u ∈ Ico (0 : K) 1) (hu' : u' ∈ Ico (0 : K) 1)
    (h : triSegR A B C i u = triSegR A B C j u') : i = j ∧ u = u' := by
  have h0 := congrFun h 0
  have h1 := congrFun h 1
  simp only [triSegR, Pi.add_apply, Pi.smul_apply, smul_eq_mul] at h0 h1
  obtain ⟨ha, hb⟩ := coeffs_uniqueR hd (α := (![u, 1 - u, 0] : Fin 3 → K) i)
    (β := (![0, u, 1 - u] : Fin 3 → K) i) (α' := (![u', 1 - u', 0] : Fin 3 → K) j)
    (β' := (![0, u', 1 - u'] : Fin 3 → K) j) (by linarith [h0]) (by linarith [h1])
  obtain ⟨hu0, hu1⟩ := hu
  obtain ⟨hu0', hu1'⟩ := hu'
  clear h h0 h1
  fin_cases i <;> fin_cases j <;> dsimp only at ha hb <;>
    simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons,
      Fin.isValue] at ha hb <;>
    refine ⟨?_, ?_⟩ <;> first | rfl | linarith

/-- Positivity of `det01R` along the straight-line homotopy to `(0, e₁, e₂)` over any strict
ordered commutative ring `K`. -/
theorem tri_det_homotopy_pos {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {A B C : Fin 3 → K} (hd : 0 < det01R (B - A) (C - A))
    (htr : 0 ≤ (B - A) 0 + (C - A) 1) {t : K} (ht0 : 0 ≤ t) (ht1 : t ≤ 1) :
    0 < det01R (((1 - t) • B + t • ![1, 0, 0]) - (1 - t) • A)
      (((1 - t) • C + t • ![0, 1, 0]) - (1 - t) • A) := by
  have key : det01R (((1 - t) • B + t • ![1, 0, 0]) - (1 - t) • A)
      (((1 - t) • C + t • ![0, 1, 0]) - (1 - t) • A) =
      (1 - t) ^ 2 * det01R (B - A) (C - A) + t * (1 - t) * ((B - A) 0 + (C - A) 1) + t ^ 2 := by
    simp only [det01R, Matrix.cons_val_zero, Matrix.cons_val_one,
      Pi.sub_apply, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Fin.isValue]
    ring
  rw [key]
  rcases ht0.eq_or_lt with rfl | ht_pos
  · simpa using hd
  · have hmid : 0 ≤ t * (1 - t) * ((B - A) 0 + (C - A) 1) :=
      mul_nonneg (mul_nonneg ht0 (by linarith)) htr
    have hfirst : 0 ≤ (1 - t) ^ 2 * det01R (B - A) (C - A) :=
      mul_nonneg (sq_nonneg _) hd.le
    have hlast : 0 < t ^ 2 := pow_pos ht_pos 2
    linarith

end TrianglesAlgebraic

end QOU.MathlibExt.PL
