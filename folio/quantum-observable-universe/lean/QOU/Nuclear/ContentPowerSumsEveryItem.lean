import QOU.Nuclear.SpectralDualityTransfer

/-! # Power sums of box contents in terms of the Casimir value: the whole statement -/

set_option autoImplicit false

namespace QOU.Nuclear.SpectralDualityTransfer

open Finset QOU.Nuclear.TwoRowSpinDuality

/-- **Power sums of contents and the Casimir value, every item.** Let `q` be a unit of a commutative
ring, `J_k(a, b)` the sum of `q^(2 k c)` over the contents `c` of the shape `(a, b)`, and
`C_m = q^(m+1) + q^(-(m+1))`. (a) For `b ≤ a` and every `k`,
`(q^(2k) - 1) J_k(a, b) + 1 + q^(-2k) = q^(k (a+b-1)) D_k(C_(a-b))`, where `D_0 = 2`, `D_1 = X`,
`D_(k+2) = X D_(k+1) - D_k`. (b) In an integral domain with `q^(2k) ≠ 1`, two shapes with the same
number of boxes have the same `J_k` exactly when they have the same `D_k(C)`. -/
theorem jucys_murphy_power_sums_every_item {R : Type*} [CommRing R] (q : Rˣ) (k : ℕ) :
    (∀ a b : ℕ, b ≤ a →
      (qp q (2 * k) - 1) * (∑ t ∈ range a, qp q (2 * (k : ℤ) * t)
          + ∑ t ∈ range b, qp q (2 * (k : ℤ) * ((t : ℤ) - 1))) + 1 + qp q (-2 * k)
        = qp q ((k : ℤ) * ((a : ℤ) + b - 1))
          * (dickPoly k : Polynomial R).eval (qp q ((a - b : ℕ) + 1) + qp q (-((a - b : ℕ) + 1)))) ∧
    (IsDomain R → qp q (2 * k) ≠ (1 : R) → ∀ a b a' b' : ℕ, b ≤ a → b' ≤ a' → a + b = a' + b' →
      ((∑ t ∈ range a, qp q (2 * (k : ℤ) * t) + ∑ t ∈ range b, qp q (2 * (k : ℤ) * ((t : ℤ) - 1))
          = (∑ t ∈ range a', qp q (2 * (k : ℤ) * t)
            + ∑ t ∈ range b', qp q (2 * (k : ℤ) * ((t : ℤ) - 1)) : R)) ↔
        (dickPoly k : Polynomial R).eval (qp q ((a - b : ℕ) + 1) + qp q (-((a - b : ℕ) + 1)))
          = (dickPoly k : Polynomial R).eval
              (qp q ((a' - b' : ℕ) + 1) + qp q (-((a' - b' : ℕ) + 1))))) := by
  have e : ∀ a b : ℕ, ∑ t ∈ range a, qp q (2 * (k : ℤ) * t)
      + ∑ t ∈ range b, qp q (2 * (k : ℤ) * ((t : ℤ) - 1)) = (jmPow q k a b : R) := fun a b => by
    rw [jmPow]
    congr 1 <;> refine sum_congr rfl fun t _ => qp_congr q ?_ <;> ring
  simp only [e, eval_dickPoly]
  exact ⟨fun a b hab => jmPow_spectral q k hab, fun _ hk a b a' b' h h' hn =>
    jmPow_eq_iff q k hk h h' hn⟩

end QOU.Nuclear.SpectralDualityTransfer
