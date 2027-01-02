import MathlibContrib.LowDimTopology.ColourCubicMorseBranch
import Mathlib.FieldTheory.IsAlgClosed.Basic
import Mathlib.Algebra.CubicDiscriminant
import Mathlib.Tactic

/-!
# The roots of the colour cubic near a branch point: the algebra

`P(X, z) = X³ + (z+1)X² + (z²+z+1)X + (z³+z²+z+1)` is the colour cubic and `Δ` its discriminant.

* `exists_critical`: where `Δ(z) = 0`, two roots of `P(·, z)` meet.
* `blowUp`: the polynomial `F(w, y)` with `P(x₀ + w y, z₀ + w²) = w² F(w, y)` at a double root
  `x₀` of `P(·, z₀)` (`P_blowUp`). At `w = 0` it is `a y² + b`, with `a = ½ ∂_X² P` and
  `b = ∂_z P` both nonzero, so it has a simple root `y₀ ≠ 0` (`exists_blowUp_root`).
* `P_eq_prod`: two different roots determine the third.

The analysis that turns this into a motion of the three roots is in
`QOU.Transcendental.MassTheory.RootHalfTurn`.
-/

namespace QOU.Mass.ColourCubicRoots

open QOU.Brings.ColourCubicMorse

variable {K : Type*} [Field K]

/-- Two different roots `r₀, r₁` of `P(·, z)` determine the third, `-(z+1) - r₀ - r₁`. -/
theorem P_eq_prod {z r₀ r₁ : K} (h₀ : P r₀ z = 0) (h₁ : P r₁ z = 0) (h : r₀ ≠ r₁) (X : K) :
    P X z = (X - r₀) * (X - r₁) * (X - (-(z + 1) - r₀ - r₁)) := by
  have hd : r₀ - r₁ ≠ 0 := sub_ne_zero.mpr h
  have e : (r₀ - r₁) * (P X z - (X - r₀) * (X - r₁) * (X - (-(z + 1) - r₀ - r₁))) = 0 := by
    unfold P at *
    linear_combination (X - r₁) * h₀ - (X - r₀) * h₁
  exact sub_eq_zero.mp ((mul_eq_zero.mp e).resolve_left hd)

/-- **Where the discriminant vanishes, two roots meet.** -/
theorem exists_critical [IsAlgClosed K] {z : K} (h : Δ z = 0) :
    ∃ x, P x z = 0 ∧ PX x z = 0 := by
  obtain ⟨r, hr⟩ : ∃ r : K, P r z = 0 := by
    let p : Cubic K := ⟨1, z + 1, z ^ 2 + z + 1, z ^ 3 + z ^ 2 + z + 1⟩
    obtain ⟨r, hr⟩ := IsAlgClosed.exists_root p.toPoly (by
      rw [Cubic.degree_of_a_ne_zero (show p.a ≠ 0 from one_ne_zero)]; decide)
    refine ⟨r, ?_⟩
    have := hr
    simp only [Polynomial.IsRoot, Cubic.toPoly, Polynomial.eval_add, Polynomial.eval_mul,
      Polynomial.eval_C, Polynomial.eval_pow, Polynomial.eval_X, p] at this
    unfold P; linear_combination this
  obtain ⟨s, hs⟩ : ∃ s : K, s ^ 2 + (r + z + 1) * s + (r ^ 2 + (z + 1) * r + z ^ 2 + z +
      1) = 0 := by
    let p : Cubic K := ⟨0, 1, r + z + 1, r ^ 2 + (z + 1) * r + z ^ 2 + z + 1⟩
    obtain ⟨s, hs⟩ := IsAlgClosed.exists_root p.toPoly (by
      rw [Cubic.degree_of_b_ne_zero rfl (show p.b ≠ 0 from one_ne_zero)]; decide)
    refine ⟨s, ?_⟩
    have := hs
    simp only [Polynomial.IsRoot, Cubic.toPoly, Polynomial.eval_add, Polynomial.eval_mul,
      Polynomial.eval_C, Polynomial.eval_pow, Polynomial.eval_X, p] at this
    linear_combination this
  have hsP : P s z = 0 := by unfold P at *; linear_combination (s - r) * hs + hr
  by_cases hrs : r = s
  · subst hrs
    exact ⟨r, hr, by unfold PX; linear_combination hs⟩
  set t := -(z + 1) - r - s with ht
  have hp := P_eq_prod hr hsP hrs
  have hD : ((r - s) * (r - t) * (s - t)) ^ 2 = 0 := by
    have h' : -(16 * z ^ 6 + 24 * z ^ 5 + 35 * z ^ 4 + 50 * z ^ 3 + 35 * z ^ 2 + 24 * z +
      16) = 0 := h
    have hr' : r ^ 3 + (z + 1) * r ^ 2 + (z ^ 2 + z + 1) * r + (z ^ 3 + z ^ 2 + z + 1) = 0 := hr
    rw [ht]
    linear_combination h' + (31*r^4 - 19*r^3*s + 35*r^3*z + 35*r^3 - 15*r^2*s^2 - 29*r^2*s*z -
      29*r^2*s + 28*r^2*z^2 + 33*r^2*z + 28*r^2 + 8*r*s^3 - 2*r*s^2*z - 2*r*s^2 - 13*r*s*z^2 -
      22*r*s*z - 13*r*s + 11*r*z^3 + 19*r*z^2 + 19*r*z + 11*r + 4*s^4 + 8*s^3*z + 8*s^3 +
      s^2*z^2 + 6*s^2*z + s^2 - 3*s*z^3 - 5*s*z^2 - 5*s*z - 3*s + 3*z^4 + 5*z^3 + 8*z^2 + 5*z +
      3) * hs +
      (-27*r^3 - 27*r^2*z - 27*r^2 - 27*r*z^2 - 27*r*z - 27*r + 13*z^3 + 3*z^2 + 3*z + 13) * hr'
  have hD' := pow_eq_zero_iff (two_ne_zero) |>.mp hD
  rcases mul_eq_zero.mp hD' with h1 | h1
  · rcases mul_eq_zero.mp h1 with h2 | h2
    · exact absurd (sub_eq_zero.mp h2) hrs
    · refine ⟨r, hr, ?_⟩
      unfold PX; rw [ht] at h2
      linear_combination hs + (r - s) * h2
  · refine ⟨s, hsP, ?_⟩
    unfold PX; rw [ht] at h1
    linear_combination hs + (s - r) * h1

/-- `P(x₀ + w y, z₀ + w²) / w²` at a double root `x₀` of `P(·, z₀)`. -/
def blowUp (x₀ z₀ w y : K) : K :=
  (3 * x₀ + z₀ + 1) * y ^ 2 + Pz x₀ z₀ + w * (y ^ 3 + (2 * x₀ + 2 * z₀ + 1) * y) +
    w ^ 2 * (y ^ 2 + x₀ + 3 * z₀ + 1) + w ^ 3 * y + w ^ 4

theorem P_blowUp {x₀ z₀ : K} (h₀ : P x₀ z₀ = 0) (h₁ : PX x₀ z₀ = 0) (w y : K) :
    P (x₀ + w * y) (z₀ + w ^ 2) = w ^ 2 * blowUp x₀ z₀ w y := by
  unfold P PX at *; unfold blowUp Pz
  linear_combination h₀ + w * y * h₁

/-- **The simple root at `w = 0`.** -/
theorem exists_blowUp_root [CharZero K] [IsAlgClosed K] {x₀ z₀ : K} (h₀ : P x₀ z₀ = 0)
    (h₁ : PX x₀ z₀ = 0) :
    ∃ y₀, y₀ ≠ 0 ∧ blowUp x₀ z₀ 0 y₀ = 0 ∧ 2 * (3 * x₀ + z₀ + 1) * y₀ ≠ 0 := by
  obtain ⟨ha, hb⟩ := morse_branch_point x₀ z₀ h₀ h₁
  have ha' : 3 * x₀ + z₀ + 1 ≠ 0 := fun h => ha (by unfold PXX; linear_combination 2 * h)
  obtain ⟨y, hy⟩ := IsAlgClosed.exists_pow_nat_eq (-(Pz x₀ z₀) / (3 * x₀ + z₀ + 1)) two_pos
  have hy' : (3 * x₀ + z₀ + 1) * y ^ 2 = -Pz x₀ z₀ := by rw [hy]; field_simp
  have hy0 : y ≠ 0 := by
    rintro rfl
    exact hb (by linear_combination hy')
  refine ⟨y, hy0, ?_, mul_ne_zero (mul_ne_zero two_ne_zero ha') hy0⟩
  unfold blowUp; linear_combination hy'

end QOU.Mass.ColourCubicRoots
