import QOU.Transcendental.MathlibExt.Polylog.ClausenHorn.ZetaRLeOfLe

/-!
# `ClausenHorn`, step 5 of 19: `hasSum_neg_log_sinc_core`

Split from `QOU.Transcendental.MathlibExt.Polylog.ClausenHorn` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ClausenHorn.lean`.

Archimedean step: T2 hasSum_neg_log_sinc_core
-/

namespace Polylog.ClausenHorn
open Real Set Filter Topology
open scoped Nat

/-! ### The log-sinc power series -/

/-- Core double-series computation: for `0 < |u| < 1`,
`−log(sin(πu)/(πu)) = Σ_{m≥0} ζ(2(m+1)) (u²)^{m+1} / (m+1)`. -/
lemma hasSum_neg_log_sinc_core {u : ℝ} (hu : |u| < 1) (hu0 : u ≠ 0) :
    HasSum (fun m : ℕ => zetaR (2 * (m + 1)) * (u ^ 2) ^ (m + 1) / (m + 1))
      (-Real.log (Real.sin (π * u) / (π * u))) := by
  set a : ℕ → ℝ := fun j => u ^ 2 / ((j : ℝ) + 1) ^ 2 with ha
  have hu2 : u ^ 2 < 1 := (sq_lt_one_iff_abs_lt_one u).2 hu
  have ha0 : ∀ j, 0 ≤ a j := fun j => by positivity
  have ha1 : ∀ j, a j < 1 := fun j => by
    simp only [ha]
    rw [div_lt_one (by positivity)]
    have : (1 : ℝ) ≤ ((j : ℝ) + 1) ^ 2 :=
      one_le_pow₀ (by linarith [(Nat.cast_nonneg j : (0 : ℝ) ≤ j)])
    linarith
  set F : ℕ × ℕ → ℝ := fun p => a p.2 ^ (p.1 + 1) / (p.1 + 1) with hF
  have hF0 : 0 ≤ F := fun p => by
    simp only [hF, Pi.zero_apply]
    exact div_nonneg (pow_nonneg (ha0 _) _) (by positivity)
  have hinner : ∀ m : ℕ, HasSum (fun j => F (m, j))
      (zetaR (2 * (m + 1)) * (u ^ 2) ^ (m + 1) / (m + 1)) := by
    intro m
    have h := (hasSum_zetaR_succ (s := 2 * (m + 1)) (by omega)).mul_left
      ((u ^ 2) ^ (m + 1) / (m + 1))
    convert h using 1
    · funext j
      simp only [hF, ha]
      rw [div_pow, ← pow_mul, ← pow_mul]
      field_simp
    · ring
  have houter : ∀ j : ℕ, HasSum (fun m => F (m, j)) (-Real.log (1 - a j)) := by
    intro j
    have h := Real.hasSum_pow_div_log_of_abs_lt_one (x := a j)
      (by rw [abs_of_nonneg (ha0 j)]; exact ha1 j)
    simpa [hF] using h
  have hsumm : Summable F := by
    rw [summable_prod_of_nonneg hF0]
    refine ⟨fun m => (hinner m).summable, ?_⟩
    refine Summable.of_nonneg_of_le (fun m => tsum_nonneg (fun j => hF0 _)) (fun m => ?_)
      ((summable_geometric_of_lt_one (sq_nonneg u) hu2).mul_left (zetaR 2))
    rw [(hinner m).tsum_eq]
    have hm1 : (1 : ℝ) ≤ (m : ℝ) + 1 := by linarith [(Nat.cast_nonneg m : (0 : ℝ) ≤ m)]
    calc zetaR (2 * (m + 1)) * (u ^ 2) ^ (m + 1) / (m + 1)
        ≤ zetaR (2 * (m + 1)) * (u ^ 2) ^ (m + 1) :=
          div_le_self (mul_nonneg (zetaR_nonneg _) (pow_nonneg (sq_nonneg u) _)) hm1
      _ ≤ zetaR 2 * (u ^ 2) ^ m :=
          mul_le_mul (zetaR_le_of_le (by norm_num) (by omega))
            (pow_le_pow_of_le_one (sq_nonneg u) hu2.le (by omega))
            (pow_nonneg (sq_nonneg u) _) (zetaR_nonneg 2)
  have hS := hsumm.hasSum
  have h1 := hS.prod_fiberwise hinner
  have h2 : HasSum (fun j => -Real.log (1 - a j)) (∑' p, F p) := by
    have : HasSum (F ∘ (Equiv.prodComm ℕ ℕ)) (∑' p, F p) :=
      (Equiv.prodComm ℕ ℕ).hasSum_iff.2 hS
    exact this.prod_fiberwise (fun j => houter j)
  have hπu : π * u ≠ 0 := mul_ne_zero pi_ne_zero hu0
  have hsin : Real.sin (π * u) ≠ 0 := by
    have hb := abs_lt.1 hu
    rw [Ne, Real.sin_eq_zero_iff_of_lt_of_lt (by nlinarith [pi_pos]) (by nlinarith [pi_pos])]
    exact hπu
  have hP : Tendsto (fun n => ∏ j ∈ Finset.range n, (1 - a j)) atTop
      (𝓝 (Real.sin (π * u) / (π * u))) := by
    refine ((Real.tendsto_euler_sin_prod u).div_const (π * u)).congr (fun n => ?_)
    rw [mul_div_cancel_left₀ _ hπu]
  have hlog : Tendsto (fun n => ∑ j ∈ Finset.range n, -Real.log (1 - a j)) atTop
      (𝓝 (-Real.log (Real.sin (π * u) / (π * u)))) := by
    refine (hP.log (div_ne_zero hsin hπu)).neg.congr (fun n => ?_)
    rw [Real.log_prod _ _ (fun j _ => (sub_pos.2 (ha1 j)).ne'), Finset.sum_neg_distrib]
  have huniq := tendsto_nhds_unique h2.tendsto_sum_nat hlog
  rwa [huniq] at h1

end Polylog.ClausenHorn
