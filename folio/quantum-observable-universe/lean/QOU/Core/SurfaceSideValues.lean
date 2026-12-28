/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.SurfacePeriods

/-!
# Cochains from values on the sides of the triangles

Let `V` be a function on the sides of the triangles of a surface. The cochain `diff V` has on the
arc from one side of a triangle to another the difference of the two values. It is the integral of a
form, when `V` has the values of primitives on the triangles. The period of `diff V` over a closed
curve is minus the sum of the changes `V (cross e) - V e` where the curve crosses the sides `e`
(`eval_diff`).

The cochain is closed when the changes around each vertex add up to `0` (`isClosed_diff`).
-/

set_option autoImplicit false

namespace QOU.Core.AngledGluing

namespace Sides

open Finset

variable {D : Type*} (S : Sides D) {M : Type*} [AddCommGroup M]

/-- The differences of the values on the sides of the triangles. -/
def diff (V : D → M) (e : D) : M := V (S.rot (S.rot e)) - V (S.rot e)

/-- The change of the value across a side. -/
def change (V : D → M) (e : D) : M := V (S.cross e) - V e

theorem arc_diff (V : D → M) (b : Bool) (d : D) : S.arc (S.diff V) b d = V (S.exit b d) - V d := by
  cases b
  · simp [arc, diff, sgn, exit, S.rot_rot_rot]
  · simp [arc, diff, sgn, exit, S.rot_rot_rot]

theorem Curve.eval_diff (C : S.Curve) (V : D → M) :
    C.eval (S.diff V) =
      -∑ j ∈ range C.length, S.change V (S.exit (C.turns j) (walk S.move C.start C.turns j)) := by
  have h1 : ∀ j, V (S.cross (S.exit (C.turns j) (walk S.move C.start C.turns j))) =
      V (walk S.move C.start C.turns (j + 1)) := fun j => rfl
  have h2 := sum_range_sub (fun j => V (walk S.move C.start C.turns j)) C.length
  rw [C.closed] at h2
  have h3 : V (walk S.move C.start C.turns 0) = V C.start := rfl
  rw [h3, sub_self] at h2
  simp only [Curve.eval, period, arc_diff, change, h1, sum_sub_distrib] at h2 ⊢
  rw [neg_sub]
  rw [sub_eq_zero] at h2
  rw [h2]

theorem isClosed_diff [Finite D] {V T : D → M}
    (h : ∀ e, T (S.around e) = T e + S.change V (S.rot e)) : S.IsClosed (S.diff V) where
  tri e := by simp only [diff, S.rot_rot_rot]; abel
  vertex e := by
    have h1 : ∀ e, S.diff V e = (T (S.around e) - T e) -
        (V (S.rot (S.rot (S.around e))) - V (S.rot (S.rot e))) := fun e => by
      rw [h, diff, change, around, S.rot_rot_rot]; abel
    have h2 : ∀ F : D → M, ∑ j ∈ range (Function.minimalPeriod S.around e),
        (F (S.around (S.around^[j] e)) - F (S.around^[j] e)) = 0 := fun F => by
      have h3 := sum_range_sub (fun j => F (S.around^[j] e)) (Function.minimalPeriod S.around e)
      simp only [Function.iterate_succ_apply', Function.iterate_minimalPeriod,
        Function.iterate_zero_apply, sub_self] at h3
      exact h3
    simp only [h1, sum_sub_distrib (f := fun j => T (S.around (S.around^[j] e)) -
        T (S.around^[j] e))]
    rw [h2 T, h2 fun e => V (S.rot (S.rot e)), sub_zero]

end Sides

end QOU.Core.AngledGluing
