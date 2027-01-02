import BraidKnotOctonion.BraidClosureQuantumTrace
import HeckeTemperleyLieb.MarkovQuotientWeakCounit

/-!
# The normalised quantum trace is not the counit of a weak bialgebra

Let `[d] = q^{1-d} + q^{3-d} + ⋯ + q^{d-1}` be a unit.  The Markov trace of `V = R^d` has the
parameter `z` with `z [d] = q^d`, and `[d]² (z - q)(z + q⁻¹) = -[d-1][d+1]`.  So on at least two
strands it is the counit of a weak bialgebra on the quotient of the Hecke algebra by its radical if
and only if `[d-1][d+1] = 0` (`exists_isWeakBialgebra_iff_quantumDim`).
-/

set_option autoImplicit false

namespace BraidKnotOctonion.QuantumTraceWeakCounit

open QOU.SchurWeyl BraidKnotOctonion.BraidClosureQuantumTrace MathlibExt
open QOU.SchurWeyl.MarkovQuotientWeakCounit

variable {R : Type*} [CommRing R] (q : Rˣ)

/-- `[d + 1] = q [d] + q^{-d}`. -/
theorem quantumDim_succ (d : ℕ) :
    quantumDim (d + 1) q = (q : R) * quantumDim d q + ((q⁻¹ ^ d : Rˣ) : R) := by
  rw [quantumDim_eq_sum, quantumDim_eq_sum, Fin.sum_univ_succ, Finset.mul_sum, add_comm]
  congr 1
  · refine Finset.sum_congr rfl fun i _ => ?_
    rw [balanced, balanced, ← Units.val_mul, ← zpow_one_add]
    congr 2; push_cast [Fin.val_succ]; ring
  · rw [balanced, inv_pow, ← zpow_natCast, ← zpow_neg]
    congr 2; push_cast [Fin.val_zero]; ring

/-- `[d + 1] = q⁻¹ [d] + q^d`. -/
theorem quantumDim_succ' (d : ℕ) :
    quantumDim (d + 1) q = ((q⁻¹ : Rˣ) : R) * quantumDim d q + ((q ^ d : Rˣ) : R) := by
  rw [quantumDim_eq_sum, quantumDim_eq_sum, Fin.sum_univ_castSucc, Finset.mul_sum]
  congr 1
  · refine Finset.sum_congr rfl fun i _ => ?_
    rw [balanced, balanced, ← Units.val_mul, ← zpow_neg_one, ← zpow_add]
    congr 2; push_cast [Fin.coe_castSucc]; ring
  · rw [balanced, ← zpow_natCast]
    congr 2; push_cast [Fin.val_last]; ring

/-- `[d+1]² (z - q)(z + q⁻¹) = -[d][d+2]` when `z [d+1] = q^{d+1}`. -/
theorem sq_mul_eq {d : ℕ} {z : R} (hz : z * quantumDim (d + 1) q = ((q ^ (d + 1) : Rˣ) : R)) :
    quantumDim (d + 1) q ^ 2 * ((z - q) * (z + ((q⁻¹ : Rˣ) : R))) =
      -(quantumDim d q * quantumDim (d + 2) q) := by
  have e : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have h1 := quantumDim_succ' q d
  have h2 := quantumDim_succ' q (d + 1)
  have h3 : ((q ^ (d + 1) : Rˣ) : R) = q * ((q ^ d : Rˣ) : R) := by
    rw [pow_succ', Units.val_mul]
  have a1 : quantumDim (d + 1) q * (z - q) = -quantumDim d q := by
    linear_combination hz + h3 - (q : R) * h1 - quantumDim d q * e
  have a2 : quantumDim (d + 1) q * (z + ((q⁻¹ : Rˣ) : R)) = quantumDim (d + 2) q := by
    linear_combination hz - h2
  calc _ = (quantumDim (d + 1) q * (z - q)) * (quantumDim (d + 1) q * (z + ((q⁻¹ : Rˣ) : R))) := by
        ring
    _ = _ := by rw [a1, a2, neg_mul]

/-- **The Markov trace is the counit of a weak bialgebra only in degenerate cases.**
1. Let `T` be a Markov trace with parameter `z` over a commutative ring in which `q` is a unit.  On
   at least two strands, the induced form on the quotient by its radical is the counit of a weak
   bialgebra if and only if `(z - q)(z + q⁻¹) = 0`.
2. If `z [d] = q^d` with `d ≥ 1`, this says `[d-1][d+1] = 0`. -/
theorem exists_isWeakBialgebra_iff_quantumDim {z : R}
    (T : HeckeCoset.MarkovTraceFamily R (q : R) ((q⁻¹ : Rˣ) : R) z) (n : ℕ) :
    ((∃ Δ, IsWeakBialgebra Δ (quotTraceLin T (n + 1))) ↔ (z - q) * (z + ((q⁻¹ : Rˣ) : R)) = 0) ∧
    ∀ d : ℕ, z * quantumDim (d + 1) q = ((q ^ (d + 1) : Rˣ) : R) →
      ((∃ Δ, IsWeakBialgebra Δ (quotTraceLin T (n + 1))) ↔
        quantumDim d q * quantumDim (d + 2) q = 0) := by
  refine ⟨exists_isWeakBialgebra_iff T q.mul_inv n, fun d hz => ?_⟩
  have hD : IsUnit (quantumDim (d + 1) q) := isUnit_of_mul_isUnit_right (hz ▸ (q ^ (d + 1)).isUnit)
  rw [exists_isWeakBialgebra_iff T q.mul_inv n, ← neg_eq_zero (a := quantumDim d q * _),
    ← sq_mul_eq q hz, (hD.pow 2).mul_right_eq_zero]

end BraidKnotOctonion.QuantumTraceWeakCounit
