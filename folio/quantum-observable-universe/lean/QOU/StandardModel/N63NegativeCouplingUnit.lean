import Mathlib.Algebra.Group.Subgroup.Basic
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Algebra.GroupWithZero.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Algebra.Ring.Basic

set_option autoImplicit false

/-!
# N63: a negative-degree coupling makes every positive-degree coupling invertible

Setting of `N63CouplingCutFiniteness`: a `ℤ`-graded coupling ring `R` (degree = doubled mass
dimension), now commutative and without zero divisors, whose degree-`0` couplings are numbers:
every nonzero dimensionless coupling is a unit.

* `pow_mem_piece`: `a ∈ R_d ⇒ aⁿ ∈ R_{n d}`;
* `units_of_opposite_degrees`: if `a ∈ R_d` and `b ∈ R_{-e}` are nonzero with `d, e > 0`, then
  `a^e b^d` is a nonzero dimensionless coupling, hence a unit, so `a` and `b` are units;
* `no_negative_of_nonunit`: if some nonzero positive-degree coupling is not a unit (a mass that
  is not inverted), there is no nonzero negative-degree coupling, so the cut holds
  (`N63CouplingCutFiniteness.cut_tfae_ring`).

So, when dimensionless couplings are numbers, N63's finiteness premise is the same as
"no mass scale among the couplings is invertible": an inverse scale `1/M` is exactly what the cut
forbids. Ring-first; no order on `R`, no measured value.
-/

namespace QOU.StandardModel.N63NegativeCouplingUnit

/-- A `ℤ`-grading of the coupling ring by additive subgroups. -/
structure CouplingGrading (R : Type*) [CommRing R] where
  piece : ℤ → AddSubgroup R
  one_mem : (1 : R) ∈ piece 0
  mul_mem : ∀ {i j : ℤ} {a b : R}, a ∈ piece i → b ∈ piece j → a * b ∈ piece (i + j)

variable {R : Type*} [CommRing R]

theorem pow_mem_piece (G : CouplingGrading R) {d : ℤ} {a : R} (ha : a ∈ G.piece d) :
    ∀ n : ℕ, a ^ n ∈ G.piece ((n : ℤ) * d)
  | 0 => by simpa using G.one_mem
  | n + 1 => by
      have := G.mul_mem (pow_mem_piece G ha n) ha
      rw [pow_succ]
      convert this using 2
      push_cast; ring

/-- Couplings of opposite nonzero degrees are both units, when nonzero dimensionless couplings
are units. -/
theorem units_of_opposite_degrees [NoZeroDivisors R] (G : CouplingGrading R)
    (h0 : ∀ x ∈ G.piece 0, x ≠ 0 → IsUnit x) {d e : ℕ} (hd : 0 < d) (he : 0 < e)
    {a b : R} (ha : a ∈ G.piece d) (hb : b ∈ G.piece (-(e : ℤ))) (ha0 : a ≠ 0) (hb0 : b ≠ 0) :
    IsUnit a ∧ IsUnit b := by
  have hm : a ^ e * b ^ d ∈ G.piece 0 := by
    have := G.mul_mem (pow_mem_piece G ha e) (pow_mem_piece G hb d)
    convert this using 2; ring
  have hne : a ^ e * b ^ d ≠ 0 := mul_ne_zero (pow_ne_zero _ ha0) (pow_ne_zero _ hb0)
  have hu := h0 _ hm hne
  have hae : IsUnit (a ^ e) := isUnit_of_mul_isUnit_left hu
  have hbd : IsUnit (b ^ d) := isUnit_of_mul_isUnit_right hu
  exact ⟨(isUnit_pow_iff (Nat.pos_iff_ne_zero.mp he)).mp hae,
    (isUnit_pow_iff (Nat.pos_iff_ne_zero.mp hd)).mp hbd⟩

/-- A non-invertible mass scale rules out every negative-degree coupling. -/
theorem no_negative_of_nonunit [NoZeroDivisors R] (G : CouplingGrading R)
    (h0 : ∀ x ∈ G.piece 0, x ≠ 0 → IsUnit x) {d : ℕ} (hd : 0 < d) {a : R}
    (ha : a ∈ G.piece d) (ha0 : a ≠ 0) (hau : ¬ IsUnit a) :
    ∀ (e : ℕ), 0 < e → ∀ b ∈ G.piece (-(e : ℤ)), b = 0 := by
  intro e he b hb
  by_contra hb0
  exact hau (units_of_opposite_degrees G h0 hd he ha hb ha0 hb0).1

end QOU.StandardModel.N63NegativeCouplingUnit
