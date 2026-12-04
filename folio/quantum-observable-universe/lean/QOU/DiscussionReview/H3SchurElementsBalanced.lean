/-
  Schur elements of `H₃(q)` in the balanced convention `(T - q)(T + q⁻¹) = 0`, with the
  symmetrizing trace `τ(T_w) = δ_{w,1}` (review of the 23 Nov discussion,
  `docs/audits/2026-12-03-discussion-review.md` E1).

  In this convention `τ(T_w T_{w⁻¹}) = 1`, so the Schur element of a linear character `χ` is
  `Σ_w χ(T_w) χ(T_{w⁻¹})`. The trivial character `T ↦ q` gives `Σ_w q^{2ℓ(w)}`, which is
  `q³[2]_q[3]_q` (`poincare_S3`). The sign character `T ↦ -q⁻¹` gives `q⁻³[2]_q[3]_q`. The
  discussion had these two swapped. The 2-dimensional block has `c_(2,1) = [3]_q`.

  `schur_sum_eq_one` checks the three values against `τ(1) = Σ_λ d_λ / c_λ = 1` with
  `d = (1, 2, 1)`. Writing `s₂ = q² + 1`, `s₃ = q⁴ + q² + 1`, the values are
  `c_(3) = s₂ s₃`, `c_(2,1) = s₃ / q²`, `c_(1³) = s₂ s₃ / q⁶`.

  This file proves only the two identities, over any commutative ring with `q`, `q² + 1`, `q⁴ + q² + 1` units. It does not formalise the Hecke
  algebra or the definition of a Schur element.

  -- Ref: [geck-pfeiffer2000] M. Geck, G. Pfeiffer, Characters of Finite Coxeter Groups and
  Iwahori–Hecke Algebras, Thm. 7.2.6 and §8.1.
-/
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.GroupWithZero.Commute
import Mathlib.Tactic.Ring

namespace QOU.DiscussionReview

variable {K : Type*} [CommRing K]

/-! Over a commutative ring, `x⁻¹` is `Ring.inverse x` and `a / b` is `a * Ring.inverse b`; over a
field these are the usual inverse and quotient. -/

/-- `Ring.inverse a = b` as soon as `a * b = 1`. -/
theorem inverse_eq_of_mul_eq_one {a b : K} (h : a * b = 1) : Ring.inverse a = b :=
  Ring.inverse_unit (⟨a, b, h, by rw [mul_comm]; exact h⟩ : Kˣ)

/-- `[2]_q = q + q⁻¹`. -/
noncomputable def qInt2 (q : K) : K := q + Ring.inverse q

/-- `[3]_q = q² + 1 + q⁻²`. -/
noncomputable def qInt3 (q : K) : K := q ^ 2 + 1 + Ring.inverse q ^ 2

/-- The Poincaré polynomial of `S₃` in `q²` (lengths `0, 1, 1, 2, 2, 3`) is `q³[2]_q[3]_q`.
This is the Schur element of the **trivial** character. -/
theorem poincare_S3 (q : K) (hq : IsUnit q) :
    1 + 2 * q ^ 2 + 2 * q ^ 4 + q ^ 6 = q ^ 3 * qInt2 q * qInt3 q := by
  have h1 : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
  unfold qInt2 qInt3
  linear_combination (-(Ring.inverse q)^2*q^2 - (Ring.inverse q)*q^3 - (Ring.inverse q)*q - q^4 - 2*q^2 - 1) * h1

/-- `c_(3) = q³[2][3]`, `c_(2,1) = [3]`, `c_(1³) = q⁻³[2][3]` satisfy `Σ d_λ / c_λ = 1`. -/
theorem schur_sum_eq_one (q : K) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1))
    (h3 : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    1 * Ring.inverse (q ^ 3 * qInt2 q * qInt3 q) + 2 * Ring.inverse (qInt3 q) +
      1 * Ring.inverse (Ring.inverse q ^ 3 * qInt2 q * qInt3 q) = 1 := by
  have h1 : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
  have hA : (q ^ 2 + 1) * Ring.inverse (q ^ 2 + 1) = 1 := Ring.mul_inverse_cancel _ h2
  have hB : (q ^ 4 + q ^ 2 + 1) * Ring.inverse (q ^ 4 + q ^ 2 + 1) = 1 :=
    Ring.mul_inverse_cancel _ h3
  have e2 : Ring.inverse (qInt2 q) = q * Ring.inverse (q ^ 2 + 1) := by
    apply inverse_eq_of_mul_eq_one; unfold qInt2
    linear_combination ((Ring.inverse (q ^ 2 + 1))) * h1 + (1) * hA
  have e3 : Ring.inverse (qInt3 q) = q ^ 2 * Ring.inverse (q ^ 4 + q ^ 2 + 1) := by
    apply inverse_eq_of_mul_eq_one; unfold qInt3
    linear_combination ((Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse q)*q + (Ring.inverse (q ^ 4 + q ^ 2 + 1))) * h1 + (1) * hB
  have e1 : Ring.inverse (Ring.inverse q ^ 3) = q ^ 3 := by
    apply inverse_eq_of_mul_eq_one
    linear_combination ((Ring.inverse q)^2*q^2 + (Ring.inverse q)*q + 1) * h1
  simp only [Ring.mul_inverse_rev, e1, e2, e3, ← Ring.inverse_pow]
  linear_combination ((Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse q)^2*q^2 + (Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse q)*q + (Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1))) * h1 + ((Ring.inverse (q ^ 4 + q ^ 2 + 1))*q^4 - (Ring.inverse (q ^ 4 + q ^ 2 + 1))*q^2 + (Ring.inverse (q ^ 4 + q ^ 2 + 1))) * hA + (1) * hB

end QOU.DiscussionReview
