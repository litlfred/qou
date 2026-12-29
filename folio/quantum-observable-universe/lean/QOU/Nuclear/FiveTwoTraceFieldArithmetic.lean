/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Nuclear.FiveTwoSumRuleIntegrand
import Mathlib.RingTheory.Polynomial.RationalRoot
import Mathlib.Algebra.Polynomial.FieldDivision
import Mathlib.Tactic.ComputeDegree

/-!
# Arithmetic of the `5₂` saddle cubic over `ℚ`

The cubic `f = X³ − 2X² + 3X − 1` has no rational root, hence is irreducible over `ℚ`;
its discriminant `−23` (`disc_eq_neg_23`) is not a rational square; and neither is
`(−7)·(−23) = 161`. These are the arithmetic inputs of `prop:fivetwo-trace-field`.
-/

set_option autoImplicit false

namespace FiveTwo

open Polynomial

/-- The saddle cubic over `ℤ`. -/
noncomputable def saddleCubicZ : ℤ[X] := X ^ 3 - C 2 * X ^ 2 + C 3 * X - 1

/-- The saddle cubic over `ℚ`. -/
noncomputable def saddleCubicQ : ℚ[X] := X ^ 3 - C 2 * X ^ 2 + C 3 * X - 1

theorem saddleCubicZ_monic : saddleCubicZ.Monic := by
  unfold saddleCubicZ; monicity!

/-- **No rational root.** A rational root of the monic integer cubic is an integer `n`
(rational root theorem); then `n·(n² − 2n + 3) = 1` makes `n` a unit, and `f(1) = 1`,
`f(−1) = −7`. -/
theorem saddleCubic_no_rat_root (x : ℚ) : x ^ 3 - 2 * x ^ 2 + 3 * x - 1 ≠ 0 := by
  intro h
  have hr : aeval x saddleCubicZ = 0 := by
    simp only [saddleCubicZ, map_sub, map_add, map_mul, map_pow, aeval_X, map_one, map_ofNat]
    linear_combination h
  obtain ⟨n, hn⟩ := isInteger_of_is_root_of_monic saddleCubicZ_monic hr
  rw [← hn] at h
  have hz : n ^ 3 - 2 * n ^ 2 + 3 * n - 1 = 0 := by
    have : ((n ^ 3 - 2 * n ^ 2 + 3 * n - 1 : ℤ) : ℚ) = 0 := by
      push_cast; simpa using h
    exact_mod_cast this
  have hu : IsUnit n := IsUnit.of_mul_eq_one (a := n) (n ^ 2 - 2 * n + 3) (by linear_combination hz)
  rcases Int.isUnit_iff.mp hu with rfl | rfl <;> norm_num at hz

/-- **Irreducibility over `ℚ`.** A monic factor of degree strictly between `0` and
`3/2` would be linear, `X − r`, and `r` would be a rational root. -/
theorem saddleCubicQ_irreducible : Irreducible saddleCubicQ := by
  have hmon : saddleCubicQ.Monic := by unfold saddleCubicQ; monicity!
  have hdeg : saddleCubicQ.natDegree = 3 := by unfold saddleCubicQ; compute_degree!
  have hp1 : saddleCubicQ ≠ 1 := by
    intro h; rw [h, natDegree_one] at hdeg; cases hdeg
  rw [hmon.irreducible_iff_lt_natDegree_lt hp1, hdeg]
  intro q hq hq1
  have h1 : q.natDegree = 1 := by
    simp only [Finset.mem_Ioc] at hq1; omega
  rw [hq.eq_X_add_C h1, ← sub_neg_eq_add, ← C_neg, dvd_iff_isRoot]
  intro hroot
  apply saddleCubic_no_rat_root (-(q.coeff 0))
  simpa [saddleCubicQ] using hroot

/-- `−23` is not a square in `ℚ`: it is negative. -/
theorem neg_23_not_isSquare : ¬ IsSquare (-23 : ℚ) := by
  rintro ⟨r, hr⟩
  nlinarith [mul_self_nonneg r]

/-- `(−7)·(−23) = 161` is not a square in `ℚ`, since `12² < 161 < 13²`. -/
theorem prod_161_not_isSquare : ¬ IsSquare ((-7 : ℚ) * (-23)) := by
  have h : ((-7 : ℚ) * (-23)) = ((161 : ℕ) : ℚ) := by norm_num
  rw [h, Rat.isSquare_natCast_iff]
  rintro ⟨r, hr⟩
  have h1 : r ≤ 12 := by nlinarith
  interval_cases r <;> omega

/-- **`prop:fivetwo-trace-field`, bundled.** Over any commutative ring, three elements with
the Vieta data of `X³ − 2X² + 3X − 1` have discriminant `−23`; the cubic is irreducible
over `ℚ`; and neither `−23` nor `(−7)·(−23)` is a square in `ℚ`. -/
theorem fiveTwo_trace_field :
    (∀ {R : Type} [CommRing R] {y₁ y₂ y₃ : R},
        y₁ + y₂ + y₃ = 2 → y₁ * y₂ + y₁ * y₃ + y₂ * y₃ = 3 → y₁ * y₂ * y₃ = 1 →
        ((y₁ - y₂) * (y₁ - y₃) * (y₂ - y₃)) ^ 2 = -23)
      ∧ Irreducible saddleCubicQ
      ∧ ¬ IsSquare (-23 : ℚ)
      ∧ ¬ IsSquare ((-7 : ℚ) * (-23)) :=
  ⟨fun e1 e2 e3 => disc_eq_neg_23 e1 e2 e3, saddleCubicQ_irreducible, neg_23_not_isSquare,
    prod_161_not_isSquare⟩

end FiveTwo
