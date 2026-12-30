import Mathlib.Tactic

/-!
# QOU.Molecular.BondAngleShift — bent angle as a quadratic-well shift

Near the symmetric (tetrahedral) value `θ₀`, the bond-bending energy is
harmonic: a **quadratic** restoring term `a·(θ-θ₀)²` with stiffness
`a > 0`. A lone-pair asymmetry adds a **linear** perturbation `b·θ`
(the net angular penalty from the stronger lone-pair repulsion; writing
`b = 2·a·s`, `s` is the shift). The minimiser of the sum is

    argmin_θ [ a(θ-θ₀)² + b·θ ]  =  θ₀ − b/(2a)  =  θ₀ − s,

a LINEAR response set by the quadratic stiffness `a`. Assuming the
lone-pair term has `b > 0` (it penalises the wider symmetric angle),
`s > 0` and `θ* < θ₀`: the minimum is displaced below the tetrahedral
angle. The sign is structural; the magnitude `s = b/(2a)` is not
computed here.

This file states the energy with `b = 2·a·s` to stay division-free.

## References
- [leitner2026] Ch. 12, Proposition: bent angle from the quadratic well
-/

namespace QOU.Molecular

/-- **Bent angle = quadratic-well minimum shifted by the lone-pair term.**
The harmonic bending energy `a(θ-θ₀)²` plus the linear lone-pair
perturbation `(2as)·θ` is minimised at `θ₀ - s` (so `s = b/(2a)` for
`b = 2as`). The energy minus its value at the minimiser is the perfect
square `a(θ - (θ₀ - s))² ≥ 0`. -/
theorem bond_angle_shift (a θ₀ s θ : ℝ) (ha : 0 < a) :
    a * ((θ₀ - s) - θ₀) ^ 2 + (2 * a * s) * (θ₀ - s)
      ≤ a * (θ - θ₀) ^ 2 + (2 * a * s) * θ := by
  nlinarith [mul_nonneg ha.le (sq_nonneg (θ - θ₀ + s)), ha,
    sq_nonneg (θ - θ₀ + s)]

/-- **Every item of the bond-angle proposition**, over any linearly ordered commutative ring. Write
the linear coefficient as `b = 2 a s`; over a field `s = b / (2a)`. The energy
`a (θ - θ₀)² + b θ` has its least value at `θ₀ - s` and at no other angle, and the shift has the sign
opposite to `b`. -/
theorem bond_angle_every_item {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {a b s : R} (θ₀ : R) (ha : 0 < a) (hs : 2 * a * s = b) :
    (∀ θ, a * ((θ₀ - s) - θ₀) ^ 2 + b * (θ₀ - s) ≤ a * (θ - θ₀) ^ 2 + b * θ) ∧
    (∀ θ, a * (θ - θ₀) ^ 2 + b * θ = a * ((θ₀ - s) - θ₀) ^ 2 + b * (θ₀ - s) → θ = θ₀ - s) ∧
    (0 < b ↔ θ₀ - s < θ₀) ∧ (b < 0 ↔ θ₀ < θ₀ - s) ∧ (b = 0 ↔ θ₀ - s = θ₀) := by
  subst hs
  have e : ∀ θ, a * (θ - θ₀) ^ 2 + 2 * a * s * θ =
      a * ((θ₀ - s) - θ₀) ^ 2 + 2 * a * s * (θ₀ - s) + a * (θ - (θ₀ - s)) ^ 2 := fun θ => by ring
  have h2 : 0 < 2 * a := by linarith
  refine ⟨fun θ => ?_, fun θ h => ?_, ?_, ?_, ?_⟩
  · rw [e θ]
    exact le_add_of_nonneg_right (mul_nonneg ha.le (sq_nonneg _))
  · rw [e θ, add_eq_left] at h
    exact sub_eq_zero.mp (pow_eq_zero_iff two_ne_zero |>.mp ((mul_eq_zero.mp h).resolve_left ha.ne'))
  · rw [mul_pos_iff_of_pos_left h2, sub_lt_self_iff]
  · constructor
    · intro h
      by_contra hc
      exact absurd h (not_lt.mpr (mul_nonneg h2.le (by linarith)))
    · intro h
      exact mul_neg_of_pos_of_neg h2 (by linarith)
  · rw [mul_eq_zero, or_iff_right h2.ne', sub_eq_self]

end QOU.Molecular
