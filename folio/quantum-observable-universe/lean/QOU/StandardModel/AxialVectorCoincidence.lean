import Mathlib.Tactic

/-!
# Axial and isovector-magnetic operators, the depletion weight, and `[5]/[3]` versus `G(q)`

Generic commutative ring `R` with `q * qi = 1` (§7c: no archimedean content).

* `axial_eq_two_isovector` : on spin-isospin per-strand data, the axial sum `∑ σᵢ τᵢ` is twice
  the isovector magnetic sum `∑ (τᵢ/2) σᵢ`. The two operators are one matrix; any state gives
  `⟨A⟩ = 2⟨M_V⟩`. This is a statement about the *definition*, so it separates nothing: it is no
  evidence that the physical axial and vector currents agree.
* `qint_two_sq` : `[2]² = [3] + 1`; hence `d = [3]/[2]²` is `[3]/([3]+1)`, the q-weight of the
  triplet channel in `V ⊗ V`, and `[3] = d·[2]²`.
* `qint5_sub_G` : `[5] − 3[3] + 4 = h²(q² + q⁻²)`, `h = q − q⁻¹`, i.e.
  `[5]/[3] − (3 − 4/[3]) = h²(q²+q⁻²)/[3]`. So `[5]/[3]` is not the element `G(q) = 3 − 4/[3]`.

Not proved here: that `G(q)` is the reduced element of a rank-(1,1) q-tensor operator.

-- Ref: [leitner2026] Precision tests, axial coupling (open).
-/

namespace QOU.StandardModel.AxialVectorCoincidence

variable {R : Type*} [CommRing R]

/-- Per-strand spin and isospin eigenvalue data (`σ_z`, `τ₃`) on `n` strands. -/
theorem axial_eq_two_isovector (n : ℕ) (σ τ : Fin n → R) (half : R) (h2 : 2 * half = 1) :
    ∑ i, σ i * τ i = 2 * ∑ i, (half * τ i) * σ i := by
  have : ∑ i, (half * τ i) * σ i = half * ∑ i, σ i * τ i := by
    rw [Finset.mul_sum]; exact Finset.sum_congr rfl (fun i _ => by ring)
  rw [this, ← mul_assoc, h2, one_mul]

/-- Symmetric q-integers as Laurent polynomials in `q`, with `qi = q⁻¹`. -/
def q2 (q qi : R) : R := q + qi
def q3 (q qi : R) : R := q ^ 2 + 1 + qi ^ 2
def q5 (q qi : R) : R := q ^ 4 + q ^ 2 + 1 + qi ^ 2 + qi ^ 4

theorem qint_two_sq (q qi : R) (hq : q * qi = 1) : q2 q qi ^ 2 = q3 q qi + 1 := by
  unfold q2 q3; linear_combination 2 * hq

/-- The depletion weight and its complement. -/
theorem depletion_complement (q qi : R) (hq : q * qi = 1) :
    q3 q qi + 1 = q2 q qi ^ 2 := (qint_two_sq q qi hq).symm

theorem qint5_sub_G (q qi : R) (hq : q * qi = 1) :
    q5 q qi - 3 * q3 q qi + 4 = (q - qi) ^ 2 * (q ^ 2 + qi ^ 2) := by
  unfold q5 q3
  linear_combination (2 * q ^ 2 + 2 * qi ^ 2 - 2 * (q * qi + 1)) * hq

end QOU.StandardModel.AxialVectorCoincidence
