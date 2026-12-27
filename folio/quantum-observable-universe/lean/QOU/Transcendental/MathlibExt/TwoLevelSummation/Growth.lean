import QOU.Transcendental.MathlibExt.TwoLevelSummation.Growth.PhiGrowthNotLt

/-!
# The growth order of the `q`-Borel transform of the square is exactly two

Remark 4.12 of Di Vizio, Ramis, Sauloy and Zhang.

Archimedean step: T2 borel_square_growth
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel

open Finset Filter Topology
open QOU.Core.QPochhammerThetaTerm (tri two_mul_tri)

variable {q : ℂ}

/-- **Remark 4.12 of Di Vizio, Ramis, Sauloy and Zhang**, for complex `q` with `|q| > 1`.

The `q`-Borel transform of `ŷ²`, `ŷ = Σ q^(n(n-1)/2) xⁿ`, is a meromorphic function on `ℂ`. Its
poles are the points of `q^ℕ`, all simple, and its growth at infinity off `q^ℕ` is
`q`-exponential (Definition 4.10) of order two and of no smaller order. In particular it is not of
order one, which the summation at one level needs.

Cited result: equations-aux-q-differences#remark:4.12 -/
theorem borel_square_growth (hq : 1 < ‖q‖) :
    (∀ ξ : ℂ, ‖ξ‖ < 1 → HasSum (fun m => PowerSeries.coeff m (eulerSeries q ^ 2) *
      (q ^ (m * (m - 1) / 2))⁻¹ * ξ ^ m) (phi q ξ)) ∧
    MeromorphicOn (phi q) Set.univ ∧
    AnalyticOnNhd ℂ (phi q) {ξ | ∀ n : ℕ, ξ ≠ q ^ n} ∧
    (∀ m : ℕ, meromorphicOrderAt (phi q) (q ^ m) = -1) ∧
    HasQExpGrowth q {ξ | ∀ n : ℕ, ξ ≠ q ^ n} (phi q) 2 ∧
    ∀ k : ℝ, 0 < k → k < 2 → ¬HasQExpGrowth q {ξ | ∀ n : ℕ, ξ ≠ q ^ n} (phi q) k := by
  have hopen : IsOpen {ξ : ℂ | ∀ n : ℕ, ξ ≠ q ^ n} := by
    have hc : IsClosed (Set.range fun n : ℕ => q ^ n) := by
      suffices hcm : IsClosedMap (fun n : ℕ => q ^ n) from hcm.isClosed_range
      have ht : Tendsto (fun n : ℕ => q ^ n) (cocompact ℕ) (cocompact ℂ) := by
        rw [Filter.cocompact_eq_cofinite, Nat.cofinite_eq_atTop]
        refine tendsto_norm_atTop_iff_cobounded.1 ?_ |>.mono_right
            (Metric.cobounded_eq_cocompact).le
        simp only [norm_pow]
        exact tendsto_pow_atTop_atTop_of_one_lt hq
      exact (isProperMap_iff_tendsto_cocompact.2 ⟨continuous_of_discreteTopology, ht⟩).isClosedMap
    convert hc.isOpen_compl using 1
    ext ξ; simp [eq_comm]
  have han : AnalyticOnNhd ℂ (phi q) {ξ | ∀ n : ℕ, ξ ≠ q ^ n} := fun ξ hξ =>
    DifferentiableOn.analyticAt (fun z hz => (phi_differentiableAt hq hz).differentiableWithinAt)
      (hopen.mem_nhds hξ)
  refine ⟨fun ξ hξ => hasSum_phi hq hξ, fun ξ _ => ?_, han, fun m => (phi_order hq m).2,
      phi_growth_two hq,
    fun k hk hk2 => phi_growth_not_lt hq hk hk2⟩
  by_cases h : ∀ n : ℕ, ξ ≠ q ^ n
  · exact (han ξ h).meromorphicAt
  · obtain ⟨m, hm⟩ := not_forall.1 h
    rw [not_not.1 hm]
    exact (phi_order hq m).1

end MathlibExt.TwoLevel
