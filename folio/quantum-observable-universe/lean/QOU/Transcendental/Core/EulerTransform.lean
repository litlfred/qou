import QOU.Core.NewtonDifference
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Analysis.Complex.Basic
import Mathlib.Algebra.Order.Antidiag.Prod
import Mathlib.Topology.Algebra.InfiniteSum.Real

/-!
# Euler's transform of an absolutely convergent alternating series

Archimedean step: T2 QOU.Transcendental.Core.EulerTransform.hasSum_euler

For an absolutely summable sequence `a`,
`Σ_n 2^{−n−1} Δ_n a = Σ_i (−1)^i a_i`, where `Δ_n a = Σ_{i ≤ n} (−1)^i C(n,i) a_i`
(`QOU.Core.NewtonDifference.fwdDiff`). This is Euler's series transformation, in the
absolutely convergent case used by Sondow (Proc. AMS 120 (1994) 421–424, §3).

**Proof.** The double family `F(i, m) = 2^{−i−m−1} C(i+m, i) (−1)^i a_i` is absolutely
summable: for fixed `i`, `Σ_m C(m+i, i) 2^{−m} = 2^{i+1}`, so the `i`-th fibre has norm sum
`‖a_i‖`. Summed over `m` first it gives `Σ_i (−1)^i a_i`; summed along the antidiagonals
`i + m = n` it gives `2^{−n−1} Δ_n a`. The only analytic step is this rearrangement of an
absolutely convergent double series.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Core.EulerTransform

open QOU.Core.NewtonDifference Finset

/-- **Euler's transform** of an absolutely convergent alternating series:
`Σ_n 2^{−n−1} Δ_n a = Σ_i (−1)^i a_i`. -/
theorem hasSum_euler {a : ℕ → ℂ} (ha : Summable fun i => ‖a i‖) :
    HasSum (fun n : ℕ => (1 / 2 : ℂ) ^ (n + 1) * fwdDiff n a) (∑' i, (-1 : ℂ) ^ i * a i) := by
  -- the geometric identity `Σ_m 2^{−i−m−1} C(m+i, i) = 1`, over any normed field
  have geom : ∀ (𝕜 : Type) [NormedField 𝕜] [CompleteSpace 𝕜], (‖(1 / 2 : 𝕜)‖ < 1) →
      (2 : 𝕜) ≠ 0 → ∀ i : ℕ, HasSum (fun m : ℕ => (1 / 2 : 𝕜) ^ (i + m + 1) * ((m + i).choose i : 𝕜)) 1 :=
    fun 𝕜 _ _ h1 h2 i => by
      have := (hasSum_choose_mul_geometric_of_norm_lt_one i h1).mul_left ((1 / 2 : 𝕜) ^ (i + 1))
      convert this using 1
      · funext m; rw [show i + m + 1 = (i + 1) + m by omega, pow_add]; ring
      · rw [show (1 : 𝕜) - 1 / 2 = 1 / 2 by field_simp; norm_num,
          mul_one_div_cancel (pow_ne_zero _ (one_div_ne_zero h2))]
  have gR := geom ℝ
    (by rw [Real.norm_eq_abs, abs_of_pos (by norm_num)]; norm_num) two_ne_zero
  have gC := geom ℂ (by rw [norm_div, norm_one, Complex.norm_ofNat]; norm_num) two_ne_zero
  set F : ℕ × ℕ → ℂ := fun p => (1 / 2 : ℂ) ^ (p.1 + p.2 + 1) * ((p.1 + p.2).choose p.1 : ℂ) *
    ((-1 : ℂ) ^ p.1 * a p.1) with hF
  have hnorm : ∀ p : ℕ × ℕ, ‖F p‖ =
      (1 / 2 : ℝ) ^ (p.1 + p.2 + 1) * ((p.2 + p.1).choose p.1 : ℝ) * ‖a p.1‖ := fun p => by
    rw [hF]
    simp only [norm_mul, norm_pow, norm_neg, norm_one, one_pow, one_mul, Complex.norm_natCast,
      norm_div, Complex.norm_ofNat]
    rw [add_comm p.2 p.1]
  have hsumN : Summable fun p : ℕ × ℕ => ‖F p‖ := by
    refine (summable_prod_of_nonneg fun p => norm_nonneg _).2 ⟨fun i => ?_, ?_⟩
    · simp only [hnorm]; exact ((gR i).mul_right ‖a i‖).summable
    · simp only [hnorm]
      refine ha.congr fun i => ?_
      rw [((gR i).mul_right ‖a i‖).tsum_eq, one_mul]
  have hsum : HasSum F (∑' p, F p) := hsumN.of_norm.hasSum
  -- fibres over `i`
  have hfib : ∀ i : ℕ, HasSum (fun m => F (i, m)) ((-1 : ℂ) ^ i * a i) := fun i => by
    have := (gC i).mul_right ((-1 : ℂ) ^ i * a i)
    rw [one_mul] at this
    convert this using 1
    funext m; simp only [hF]; rw [add_comm m i]
  have h1 := hsum.prod_fiberwise hfib
  -- antidiagonals `i + m = n`
  have hanti : HasSum (fun n : ℕ => ∑ p ∈ antidiagonal n, F p) (∑' p, F p) := by
    have hs := (Finset.HasAntidiagonal.sigmaAntidiagonalEquivProd (A := ℕ)).hasSum_iff.2 hsum
    refine hs.sigma fun n => ?_
    rw [← Finset.sum_coe_sort]
    exact hasSum_fintype _
  have hrow : ∀ n : ℕ, ∑ p ∈ antidiagonal n, F p = (1 / 2 : ℂ) ^ (n + 1) * fwdDiff n a := fun n => by
    rw [Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk, fwdDiff, Finset.mul_sum]
    refine Finset.sum_congr rfl fun k hk => ?_
    have hk' : k + (n - k) = n := by have := Finset.mem_range.1 hk; omega
    simp only [hF, hk']
    ring
  simp only [hrow] at hanti
  rw [h1.tsum_eq]
  exact hanti

end QOU.Transcendental.Core.EulerTransform
