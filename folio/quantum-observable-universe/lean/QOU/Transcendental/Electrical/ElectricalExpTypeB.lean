import MathlibExt.Electrical.ElectricalBraidTypeB
import Mathlib.Analysis.Normed.Algebra.Exponential
import Mathlib.Analysis.SpecialFunctions.Exponential

/-!
# The star-triangle move of type `B` for the analytic exponential

Proposition 5.7 of Lam–Pylyavskyy for the exponential series in a complete normed algebra over `ℝ`
or `ℂ`: the algebraic relation is `MathlibExt.Electrical.TypeB.typeB_move`, and here
`u(t) = exp(t e)` and `v(t) = exp(t f)` are computed.

## References

* T. Lam, P. Pylyavskyy, *Electrical networks and Lie theory*, Algebra Number Theory 9 (2015),
  Proposition 5.7 and Remark 5.1. [lam-pylyavskyy2015]
-/

namespace QOU.Transcendental.Electrical

open MathlibExt.Electrical.TypeB

/-- **Lam–Pylyavskyy, Proposition 5.7** (`τ = 1`) and **Remark 5.1** (any `τ`), for the exponential
series. For the generators of type `B₂` on `𝕜²` the hypothesis is `TypeB.gl2_relations`.
Ref: [lam-pylyavskyy2015] Proposition 5.7. Cited result: arxiv-1103.3475v3#proposition:5.7 -/
theorem proposition_5_7_analytic {𝕜 A : Type*} [RCLike 𝕜] [NormedRing A] [NormedAlgebra 𝕜 A]
    [CompleteSpace A] {τ : 𝕜} {e f : A} (h : SquareZeroPair τ (e - 1) f) {a b c d : 𝕜}
    (h₁ : piOne τ a b c d ≠ 0) (h₂ : piTwo τ a b c d ≠ 0) :
    NormedSpace.exp (a • e) * NormedSpace.exp (b • f) * NormedSpace.exp (c • e)
        * NormedSpace.exp (d • f)
      = NormedSpace.exp ((b * c ^ 2 * d / piTwo τ a b c d) • f)
        * NormedSpace.exp ((piTwo τ a b c d / piOne τ a b c d) • e)
        * NormedSpace.exp ((piOne τ a b c d ^ 2 / piTwo τ a b c d) • f)
        * NormedSpace.exp ((a * b * c / piOne τ a b c d) • e) := by
  have hsq : ∀ z : A, z * z = 0 → ∀ t : 𝕜, NormedSpace.exp (t • z) = 1 + t • z := by
    intro z hz t
    rw [NormedSpace.exp_eq_tsum (𝕂 := 𝕜)]
    change ∑' n : ℕ, ((n.factorial : 𝕜)⁻¹) • (t • z) ^ n = _
    rw [tsum_eq_sum (s := Finset.range 2)]
    · simp [Finset.sum_range_succ]
    · intro n hn
      have : 2 ≤ n := not_lt.mp (Finset.mem_range.not.mp hn)
      rw [pow_eq_zero_of_le this (by rw [pow_two, smul_mul_smul_comm, hz, smul_zero]), smul_zero]
  letI : NormedAlgebra ℚ A := NormedAlgebra.restrictScalars ℚ 𝕜 A
  have he : ∀ t : 𝕜, NormedSpace.exp (t • e)
      = NormedSpace.exp t • (1 + t • (e - 1)) := by
    intro t
    have h3 : t • e = algebraMap 𝕜 A t + t • (e - 1) := by
      rw [Algebra.algebraMap_eq_smul_one, ← smul_add]; congr 1; abel
    rw [h3, NormedSpace.exp_add_of_commute (Algebra.commutes t _), hsq _ h.n_sq,
      ← NormedSpace.algebraMap_exp_comm]
    exact (Algebra.smul_def _ _).symm
  simp only [he, hsq f h.f_sq, div_eq_mul_inv]
  exact typeB_move h (NormedSpace.exp : 𝕜 → 𝕜) (fun x y => NormedSpace.exp_add)
    (mul_inv_cancel₀ h₁) (mul_inv_cancel₀ h₂)

end QOU.Transcendental.Electrical
