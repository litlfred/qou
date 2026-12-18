import QOU.Transcendental.Zeta.GammaMultiplication
import QOU.Transcendental.Zeta.GammaMultiplication.GaussMultiplication
import QOU.Transcendental.Core.GammaLocatedCut

/-!
# Gauss multiplication for every `n` on located cuts

For `n ≥ 1` and `0 < s ≤ 1/n`, the Gauss–Euler sequences satisfy
`Σ_{k<n} logΓseq(s + k/n) − logΓseq(n s) → (n−1)/2 · log (2π) + (1/2 − n s) log n`
as a located cut: `∏ Γ(s + k/n) = (2π)^{(n−1)/2} n^{1/2 − n s} Γ(n s)` with no `Γ` left in the
limit. It combines the proved real formula `GaussReal.prod_Gamma_add_div` with the cut
`GammaLocatedCut.logGamma_shift_convergesTo`. It proves the field of
`CriticalStripInputs.GaussMultiplicationCut`; `n = 2` is `GammaDuplicationCut`.

Literature: Gauss (1812); Artin, *The Gamma Function* §3. Archimedean step: T2 `gauss_multiplication_convergesTo`.

No `[Coev E]`, no `axiom`, no empirical value.
-/

namespace QOU.Transcendental.Zeta.GaussMultiplicationCut

open Filter Topology QOU.Core.CutLimit QOU.Transcendental.GammaLocatedCut

/-- **Gauss multiplication as a located cut.** -/
theorem gauss_multiplication_convergesTo {n : ℕ} {s : ℝ} (hn : 1 ≤ n) (h0 : 0 < s)
    (h1 : s ≤ 1 / (n : ℝ)) :
    ConvergesTo
      (fun m : ℕ => (∑ k ∈ Finset.range n,
          Real.BohrMollerup.logGammaSeq (s + (k : ℝ) / n) (m + 1))
        - Real.BohrMollerup.logGammaSeq ((n : ℝ) * s) (m + 1))
      (((n : ℝ) - 1) / 2 * Real.log (2 * Real.pi) + (1 / 2 - (n : ℝ) * s) * Real.log n) := by
  have hnR : (1 : ℝ) ≤ n := by exact_mod_cast hn
  have hnpos : (0 : ℝ) < n := by linarith
  have hns : (n : ℝ) * s ≤ 1 := by
    have := mul_le_mul_of_nonneg_left h1 hnpos.le
    rwa [mul_one_div_cancel hnpos.ne'] at this
  have hk : ∀ k ∈ Finset.range n, s + (k : ℝ) / n ≤ 1 := by
    intro k hk
    have hk' : (k : ℝ) + 1 ≤ n := by exact_mod_cast Finset.mem_range.1 hk
    have h2 : s ≤ 1 / (n : ℝ) := h1
    have : (k : ℝ) / n + 1 / n ≤ 1 := by
      rw [← add_div, div_le_one hnpos]; exact hk'
    linarith
  -- limits of each summand
  have hc : ∀ k ∈ Finset.range n, Tendsto
      (fun m : ℕ => Real.BohrMollerup.logGammaSeq (s + (k : ℝ) / n) (m + 1)) atTop
      (𝓝 (Real.log (Real.Gamma (s + (k : ℝ) / n)))) := by
    intro k hkk
    have hpos : 0 < s + (k : ℝ) / n := by positivity
    have c := logGamma_shift_convergesTo (y := s + (k : ℝ) / n) hpos (hk k hkk) 0
    simp only [Finset.range_zero, Finset.sum_empty, zero_add, Nat.cast_zero, add_zero] at c
    rw [convergesTo_iff_tendstoEps] at c
    refine Metric.tendsto_atTop.2 fun ε hε => ?_
    obtain ⟨N, hN⟩ := c ε hε
    exact ⟨N, fun m hm => by simpa [Real.dist_eq] using hN m hm⟩
  have hd : Tendsto (fun m : ℕ => Real.BohrMollerup.logGammaSeq ((n : ℝ) * s) (m + 1)) atTop
      (𝓝 (Real.log (Real.Gamma ((n : ℝ) * s)))) := by
    have c := logGamma_shift_convergesTo (y := (n : ℝ) * s) (by positivity) hns 0
    simp only [Finset.range_zero, Finset.sum_empty, zero_add, Nat.cast_zero, add_zero] at c
    rw [convergesTo_iff_tendstoEps] at c
    refine Metric.tendsto_atTop.2 fun ε hε => ?_
    obtain ⟨N, hN⟩ := c ε hε
    exact ⟨N, fun m hm => by simpa [Real.dist_eq] using hN m hm⟩
  have hT := (tendsto_finset_sum _ hc).sub hd
  -- identify the limit
  have hid : (∑ k ∈ Finset.range n, Real.log (Real.Gamma (s + (k : ℝ) / n)))
      - Real.log (Real.Gamma ((n : ℝ) * s)) =
      ((n : ℝ) - 1) / 2 * Real.log (2 * Real.pi) + (1 / 2 - (n : ℝ) * s) * Real.log n := by
    have hG : ∀ k ∈ Finset.range n, Real.Gamma (s + (k : ℝ) / n) ≠ 0 := fun k _ =>
      (Real.Gamma_pos_of_pos (by positivity)).ne'
    have hP := congrArg Real.log
      (QOU.Transcendental.Zeta.GammaMultiplication.GaussReal.prod_Gamma_add_div n hn h0)
    rw [Real.log_prod (s := Finset.range n) (f := fun k : ℕ => Real.Gamma (s + (k : ℝ) / n)) hG] at hP
    have h2pi : 0 < 2 * Real.pi := by positivity
    have hGn := Real.Gamma_pos_of_pos (show 0 < (n : ℝ) * s by positivity)
    rw [Real.log_mul (by positivity) hGn.ne', Real.log_mul (by positivity) (by positivity),
      Real.log_rpow h2pi, Real.log_rpow hnpos] at hP
    linarith
  rw [hid] at hT
  refine convergesTo_of_tendstoEps fun ε hε => ?_
  obtain ⟨N, hN⟩ := Metric.tendsto_atTop.1 hT ε hε
  exact ⟨N, fun m hm => by have := hN m hm; rw [Real.dist_eq] at this; exact this⟩

end QOU.Transcendental.Zeta.GaussMultiplicationCut
