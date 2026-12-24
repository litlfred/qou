import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.Defs

/-!
# `GaroufalidisWheelerHypergeometricConnection`, step 22 of 61: `quadrant_symm`

One archimedean step per module; the overview is in
`GaroufalidisWheelerHypergeometricConnection.lean`.

Archimedean step: T2 quadrant_symm
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection

open Finset Filter Topology
open MathlibExt.QEulerSeries QOU.QCalculus.QPartialFractions
open MathlibExt.QPochhammerTheta (jacobiTheta jacobiThetaTerm jacobiTheta_div_q jacobiTheta_one qPochInf)
open QOU.Core.QGammaTower (cPoch)
open QOU.Core.QPochhammerThetaTerm (tri tri_sub_one)
open QOU.QCalculus.GaroufalidisWheelerSlash (e e_add e_ne_zero)
open QOU.QCalculus.GaroufalidisWheelerConnection (differentiable_e pochInf_eq_zero theta_diff
  theta_product theta_shift)
open QOU.QCalculus.GaroufalidisWheelerHypergeometric

variable {q : ℂ}

/-- the quadrant sum `Σ_{k,l ≥ 0} x^k y^l q^{kl}` is symmetric -/
theorem quadrant_symm (hq : ‖q‖ < 1) {x y : ℂ} (hx : ‖x‖ < 1) (hy : ‖y‖ < 1) :
    Summable (fun k : ℕ => x ^ k * (1 - y * q ^ k)⁻¹) ∧
    ∑' k : ℕ, x ^ k * (1 - y * q ^ k)⁻¹ = ∑' k : ℕ, y ^ k * (1 - x * q ^ k)⁻¹ := by
  have hg : ∀ {z : ℂ}, ‖z‖ < 1 → ∀ k : ℕ, ‖z * q ^ k‖ < 1 := by
    intro z hz k
    rw [norm_mul, norm_pow]
    exact (mul_le_of_le_one_right (norm_nonneg _) (pow_le_one₀ (norm_nonneg _) hq.le)).trans_lt hz
  have hs : Summable fun p : ℕ × ℕ => x ^ p.1 * y ^ p.2 * q ^ (p.1 * p.2) := by
    have h := summable_mul_of_summable_norm
      ((summable_geometric_of_lt_one (norm_nonneg x) hx).congr fun k => (norm_pow x k).symm)
      ((summable_geometric_of_lt_one (norm_nonneg y) hy).congr fun k => (norm_pow y k).symm)
    refine Summable.of_norm_bounded h.norm fun p => ?_
    rw [norm_mul, norm_pow q]
    exact mul_le_of_le_one_right (norm_nonneg _) (pow_le_one₀ (norm_nonneg _) hq.le)
  have e1 : ∀ k : ℕ, ∑' l : ℕ, x ^ k * y ^ l * q ^ (k * l) = x ^ k * (1 - y * q ^ k)⁻¹ := by
    intro k
    rw [← tsum_geometric_of_norm_lt_one (hg hy k), ← tsum_mul_left]
    exact tsum_congr fun l => by rw [mul_pow, ← pow_mul]; ring
  have e2 : ∀ l : ℕ, ∑' k : ℕ, x ^ k * y ^ l * q ^ (k * l) = y ^ l * (1 - x * q ^ l)⁻¹ := by
    intro l
    rw [← tsum_geometric_of_norm_lt_one (hg hx l), ← tsum_mul_left]
    exact tsum_congr fun k => by rw [mul_pow, ← pow_mul, mul_comm l k]; ring
  refine ⟨hs.prod.congr e1, ?_⟩
  rw [← tsum_congr e1, ← tsum_congr e2]
  exact (Summable.tsum_comm (f := fun k l => x ^ k * y ^ l * q ^ (k * l)) hs).symm

end QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection
