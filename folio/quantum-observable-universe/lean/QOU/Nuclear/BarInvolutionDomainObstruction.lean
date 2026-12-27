/-
# The bar involution's domain obstruction — why the parity read-off needs a pair

Companion to `HabiroEvaluationTrichotomy.lean` (PR #5084), which showed a Habiro
series admits a continuous evaluation only at roots of unity, so the substrate
anchor `q₀ ≈ 1.10998 > 1` has no such value. This file formalizes the
complementary — and sharper — obstruction, which is about *domains* rather than
convergence:

**the bar involution `q ↦ q⁻¹` does not preserve the unit ball.**

A carrier written as a q-series has a domain contained in some ball; the
convergent side of the substrate bar-pair is `q₀⁻¹ ≈ 0.90092 < 1`. But then
`q₀` itself is *outside* that domain, so the bar-even and bar-odd projections

    F^even(q) = (F(q) + F(q⁻¹))/2,     F^odd(q) = (F(q) − F(q⁻¹))/2

are **not formable** — not "hard to compute", not "divergent", simply not
defined, because one of the two arguments is not in the domain. This is why
`qou-qb8g`'s programme of reading the parity off the fibre object cannot be run
with a single series, and why the object required is a *pair* (or a state
integral holomorphic off the reals) in the Garoufalidis–Zagier shape.

The results, generic-first per §7c:

* `abs_inv_lt_one_iff` / `not_mem_ball_and_inv_mem_ball` — for a unit `q` of an
  ordered commutative ring, `|q| < 1` and `|q⁻¹| < 1` are mutually exclusive. So no
  point of the open unit ball has its bar-partner in the ball.

* `bar_pair_not_formable_of_subset_ball` — the statement as used: if a carrier's
  domain `S` sits inside the open unit ball, then for every unit `q` at most
  one of `q`, `q⁻¹` lies in `S`. The projections above are undefined throughout.

* `bar_modulus_stable_iff_abs_eq_one` — **the positive half, and the reason the
  Habiro ring is built where it is.** A unit has `|q⁻¹| = |q|` if and
  only if `|q| = 1`. The bar involution's modulus-fixed locus is exactly the
  unit circle — precisely where the roots of unity live, precisely where
  `HabiroEvaluationTrichotomy.qPoch_eq_zero_of_pow_eq_one` says the evaluation
  exists. The two files therefore agree on one picture:

  | locus | bar-stable? | Habiro evaluation? |
  |---|---|---|
  | roots of unity (`\|q\| = 1`) | yes | yes (eventually zero) |
  | substrate anchor (`q₀ > 1`) | no | no (diverges) |
  | bar partner (`q₀⁻¹ < 1`) | no | no (nonzero limit) |

  Neither archimedean member of the substrate bar-pair is bar-stable, and
  neither admits the evaluation. The one locus that has both is the circle.

* `substrate_pair_straddles_unit_circle` — instantiated at the substrate: for
  `1 < q`, `q` is outside the closed ball and `q⁻¹` is strictly inside. The pair
  straddles the circle rather than sitting on it.

**Scope-(b), invariant named.** The invariant is that `q ↦ q⁻¹` maps the open
unit ball's nonzero points to the ball's complement, so a ball-contained domain
is never bar-stable. This is a proved structural exclusion of the
*single-series* parity read-off. It is **not** an exclusion of the parity
programme: a pair `(F, F̃)`, or a function holomorphic on `ℂ ∖ ℝ`, has both
arguments in its domain by construction and is untouched. Nothing here bears on
(H1) `c₃^even = −Vol(4₁)` one way or the other.
-/

import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Tactic.Linarith

namespace QOU.QBeta.BarInvolutionDomainObstruction

/-! ## The involution does not preserve the unit ball -/

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- `|q| |q⁻¹| = 1` for a unit `q` of an ordered commutative ring. -/
theorem abs_mul_abs_inv (q : Rˣ) : |(q : R)| * |(↑q⁻¹ : R)| = 1 := by
  rw [← abs_mul, q.mul_inv, abs_one]

theorem abs_unit_pos (q : Rˣ) : 0 < |(q : R)| := abs_pos.mpr q.ne_zero

/-- For a unit `q` of an ordered commutative ring, `|q⁻¹| < 1 ↔ 1 < |q|`.

Generic per §7c: only the ordering is used, no archimedean input and no division. -/
theorem abs_inv_lt_one_iff (q : Rˣ) : |(↑q⁻¹ : R)| < 1 ↔ 1 < |(q : R)| := by
  have h := abs_mul_abs_inv q
  have hp := abs_unit_pos q
  have hp' := abs_unit_pos q⁻¹
  constructor
  · intro h1
    have := mul_lt_mul_of_pos_left h1 hp
    linarith
  · intro h1
    have := mul_lt_mul_of_pos_right h1 hp'
    linarith

/-- **The obstruction, pointwise.** A unit and its bar-partner
are never both in the open unit ball. -/
theorem not_mem_ball_and_inv_mem_ball (q : Rˣ) : ¬ (|(q : R)| < 1 ∧ |(↑q⁻¹ : R)| < 1) := by
  rintro ⟨h1, h2⟩
  exact lt_asymm h1 ((abs_inv_lt_one_iff q).mp h2)

/-- **The obstruction, as used.** If a carrier's domain `S` is contained in the
open unit ball, then for every unit `q` at most one of `q`, `q⁻¹` lies in `S`.

Consequently `F(q) + F(q⁻¹)` — hence the bar-even and bar-odd projections — is
not formable anywhere on `S`. Not divergent: undefined. -/
theorem bar_pair_not_formable_of_subset_ball (S : Set R) (hS : ∀ x ∈ S, |x| < 1) (q : Rˣ) :
    ¬ ((q : R) ∈ S ∧ (↑q⁻¹ : R) ∈ S) := by
  rintro ⟨hqS, hiS⟩
  exact not_mem_ball_and_inv_mem_ball q ⟨hS _ hqS, hS _ hiS⟩

/-! ## The positive half: the modulus-fixed locus is the unit circle -/

/-- **A unit is modulus-stable under the bar involution iff it lies on
the unit circle.**

This is the structural reason the Habiro ring is built at roots of unity and not
at an archimedean anchor: `|q| = 1` is exactly the locus where `q` and `q⁻¹`
have the same modulus, so a domain can contain both. Pairs with
`HabiroEvaluationTrichotomy.qPoch_eq_zero_of_pow_eq_one`, which says the
evaluation exists there. -/
theorem bar_modulus_stable_iff_abs_eq_one (q : Rˣ) : |(↑q⁻¹ : R)| = |(q : R)| ↔ |(q : R)| = 1 := by
  have h := abs_mul_abs_inv q
  constructor
  · intro e
    rw [e] at h
    exact (mul_self_eq_one_iff.1 h).resolve_right fun h' => by linarith [abs_unit_pos q]
  · intro e
    rw [e, one_mul] at h
    rw [h, e]

/-! ## Instantiated at the substrate -/

/-- **The substrate bar-pair straddles the unit circle.** For a unit `q > 1` the
anchor is outside the closed unit ball and its bar-partner is strictly inside.

So neither member sits on the modulus-fixed locus of
`bar_modulus_stable_iff_abs_eq_one`, and by
`not_mem_ball_and_inv_mem_ball` no ball-shaped domain holds both. -/
theorem substrate_pair_straddles_unit_circle {q : Rˣ} (hq : 1 < (q : R)) :
    1 < |(q : R)| ∧ |(↑q⁻¹ : R)| < 1 := by
  have h : 1 < |(q : R)| := hq.trans_le (le_abs_self _)
  exact ⟨h, (abs_inv_lt_one_iff q).mpr h⟩

/-- Neither member of a substrate bar-pair is modulus-stable. -/
theorem substrate_pair_not_bar_stable {q : Rˣ} (hq : 1 < (q : R)) :
    |(↑q⁻¹ : R)| ≠ |(q : R)| := fun h =>
  (substrate_pair_straddles_unit_circle hq).1.ne' ((bar_modulus_stable_iff_abs_eq_one q).mp h)

end QOU.QBeta.BarInvolutionDomainObstruction
