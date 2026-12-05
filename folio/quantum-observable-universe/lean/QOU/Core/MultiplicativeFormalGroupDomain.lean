import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
# QOU.Core.MultiplicativeFormalGroupDomain — the multiplicative group law as a local group

Track B of the ln-filtration thread (issue litlfred/qou#12019). The multiplicative formal
group law `F x y = x + y + x y` is, over any commutative ring, associative and commutative with
neutral element `0`; and `(1 + x)(1 + y) = 1 + F x y`. This file proves those identities, and the
radius lemma that makes `F` a *local* group at an archimedean place: for `|x|, |y| < r` one has
`|F x y| < r (r + 2)`, so `F` maps the open `r`-disc into the open unit disc exactly when
`r (r + 2) ≤ 1` (that is `r ≤ √2 − 1`). The additivity `ln (F x y) = ln x + ln y` of a logarithm is
therefore a statement on a filtered domain, not on the disc where `ln` converges.

No empirical value enters this file.
-/

namespace QOU.Core.MultiplicativeFormalGroupDomain

section Algebra

variable {R : Type*} [CommRing R]

/-- The multiplicative formal group law. -/
def F (x y : R) : R := x + y + x * y

theorem one_add_F (x y : R) : 1 + F x y = (1 + x) * (1 + y) := by
  unfold F; ring

theorem F_comm (x y : R) : F x y = F y x := by unfold F; ring

theorem F_zero_left (x : R) : F 0 x = x := by unfold F; ring

theorem F_assoc (x y z : R) : F (F x y) z = F x (F y z) := by unfold F; ring

/-- Division-free inverse: if `(1 + x)(1 + y) = 1` then `F x y = 0`. -/
theorem F_eq_zero_of_mul_eq_one {x y : R} (h : (1 + x) * (1 + y) = 1) : F x y = 0 := by
  have := one_add_F x y
  rw [h] at this
  linear_combination this

end Algebra

section Radius

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Radius map of the local group: `F` sends the `r`-disc into the `ρ r`-disc. -/
def ρ (r : K) : K := r * (r + 2)

theorem abs_F_lt {x y r : K} (hx : |x| < r) (hy : |y| < r) : |F x y| < ρ r := by
  have hx0 : 0 ≤ |x| := abs_nonneg x
  have hy0 : 0 ≤ |y| := abs_nonneg y
  have h1 : |F x y| ≤ |x| + |y| + |x| * |y| := by
    unfold F
    calc |x + y + x * y| ≤ |x + y| + |x * y| := abs_add_le _ _
      _ ≤ |x| + |y| + |x| * |y| := by
        rw [abs_mul]; exact add_le_add_right (abs_add_le _ _) _
  have h2 : |x| + |y| + |x| * |y| < ρ r := by
    unfold ρ; nlinarith
  exact lt_of_le_of_lt h1 h2

/-- The open `r`-disc maps into the open unit disc under `F` iff `r (r + 2) ≤ 1`
(here: the sufficient direction, which is the one the local-group structure needs). -/
theorem abs_F_lt_one {x y r : K} (hr : ρ r ≤ 1) (hx : |x| < r) (hy : |y| < r) :
    |F x y| < 1 :=
  lt_of_lt_of_le (abs_F_lt hx hy) hr

theorem ρ_mono {r s : K} (hr : 0 ≤ r) (h : r ≤ s) : ρ r ≤ ρ s := by
  unfold ρ; nlinarith

end Radius

section RealPlace

/-- A function `f` is *additive for `F` on a domain `D`*: the logarithm functional equation,
restricted to the pairs whose product also lies in `D`. -/
def AdditiveOn {K : Type*} [CommRing K] (D : Set K) (f : K → K) : Prop :=
  ∀ x ∈ D, ∀ y ∈ D, F x y ∈ D → f (F x y) = f x + f y

/-- At the real place the domain `(-1, ∞)` is a full group under `F`: `x ↦ log (1 + x)` is
additive there. -/
theorem log_one_add_additiveOn :
    AdditiveOn (Set.Ioi (-1 : ℝ)) (fun s => Real.log (1 + s)) := by
  intro x hx y hy _
  have hx' : 0 < 1 + x := by have := Set.mem_Ioi.mp hx; linarith
  have hy' : 0 < 1 + y := by have := Set.mem_Ioi.mp hy; linarith
  simp only [one_add_F]
  exact Real.log_mul hx'.ne' hy'.ne'

end RealPlace

end QOU.Core.MultiplicativeFormalGroupDomain
