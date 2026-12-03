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

  This file proves only the two identities in the field. It does not formalise the Hecke
  algebra or the definition of a Schur element.

  -- Ref: [geck-pfeiffer2000] M. Geck, G. Pfeiffer, Characters of Finite Coxeter Groups and
  Iwahori–Hecke Algebras, Thm. 7.2.6 and §8.1.
-/
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

namespace QOU.DiscussionReview

variable {K : Type*} [Field K]

/-- `[2]_q = q + q⁻¹`. -/
def qInt2 (q : K) : K := q + q⁻¹

/-- `[3]_q = q² + 1 + q⁻²`. -/
def qInt3 (q : K) : K := q ^ 2 + 1 + q⁻¹ ^ 2

/-- The Poincaré polynomial of `S₃` in `q²` (lengths `0, 1, 1, 2, 2, 3`) is `q³[2]_q[3]_q`.
This is the Schur element of the **trivial** character. -/
theorem poincare_S3 (q : K) (hq : q ≠ 0) :
    1 + 2 * q ^ 2 + 2 * q ^ 4 + q ^ 6 = q ^ 3 * qInt2 q * qInt3 q := by
  unfold qInt2 qInt3
  field_simp
  ring

/-- `c_(3) = q³[2][3]`, `c_(2,1) = [3]`, `c_(1³) = q⁻³[2][3]` satisfy `Σ d_λ / c_λ = 1`. -/
theorem schur_sum_eq_one (q : K) (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0)
    (h3 : q ^ 4 + q ^ 2 + 1 ≠ 0) :
    1 / (q ^ 3 * qInt2 q * qInt3 q) + 2 / qInt3 q + 1 / (q⁻¹ ^ 3 * qInt2 q * qInt3 q) = 1 := by
  have e2 : qInt2 q = (q ^ 2 + 1) / q := by unfold qInt2; field_simp
  have e3 : qInt3 q = (q ^ 4 + q ^ 2 + 1) / q ^ 2 := by unfold qInt3; field_simp
  have h2' : 1 + q ^ 2 ≠ 0 := by rwa [add_comm]
  have h3' : 1 + q ^ 2 + q ^ 4 ≠ 0 := by
    have : 1 + q ^ 2 + q ^ 4 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [this]
  rw [e2, e3]
  field_simp
  have hd : q ^ 2 * (q ^ 2 + 1) + 1 ≠ 0 := by
    have : q ^ 2 * (q ^ 2 + 1) + 1 = q ^ 4 + q ^ 2 + 1 := by ring
    rwa [this]
  rw [div_eq_iff hd]
  ring

end QOU.DiscussionReview
