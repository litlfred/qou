import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Order.Interval.Set.Defs
import Mathlib.Tactic.Linarith

/-!
# Order lemmas for the four-point KZ charts, over an ordered commutative ring

**Algebraic part, moved out of `QOU.Transcendental.BraidsAndKnots.KZ4`** (per-theorem
transcendental strangler, `skills/local/qou-lean-rules.md` §7e). Both lemmas keep their names and
namespace (`QOU.KZ.KZ4`). They were stated over `ℝ`; here they hold over any linearly ordered
commutative ring, and the transcendental module uses them at `R = ℝ`.

* `combo_lt`: a convex combination of two strict inequalities is strict;
* `w_pos`: on the open unit square, the chart weight `1 − ε(1 − s)` is positive.

No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

namespace QOU.KZ.KZ4

open Set

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- A convex combination of two strict inequalities is strict. -/
theorem combo_lt {a b u u' v v' : R} (ha : 0 ≤ a) (hb : 0 ≤ b) (hab : a + b = 1)
    (hu : u < u') (hv : v < v') : a * u + b * v < a * u' + b * v' := by
  rcases ha.lt_or_eq with ha | ha
  · nlinarith [mul_lt_mul_of_pos_left hu ha, mul_le_mul_of_nonneg_left hv.le hb]
  · have hb1 : b = 1 := by rw [← ha, zero_add] at hab; exact hab
    rw [← ha, hb1]; simpa using hv

/-- On the open unit square the chart weight `1 − ε(1 − s)` is positive. -/
theorem w_pos {s e : R} (hs : s ∈ Ioo (0 : R) 1) (he : e ∈ Ioo (0 : R) 1) :
    0 < 1 - e * (1 - s) := by
  obtain ⟨hs0, hs1⟩ := hs; obtain ⟨he0, he1⟩ := he; nlinarith

end QOU.KZ.KZ4
