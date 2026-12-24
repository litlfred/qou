import QOU.Transcendental.MassTheory.ArchimedeanLimitEndpoints.NotArchimedeanLimitOne
import QOU.Transcendental.MassTheory.ArchimedeanLimitNegative
import QOU.Transcendental.MassTheory.ArchimedeanLimitNegative.ArchimedeanLimitNegIoo

/-!
# `ArchimedeanLimitEndpoints`, step 3 of 5: `archimedeanLimit_neg_one`

Split from `QOU.Transcendental.MassTheory.ArchimedeanLimitEndpoints` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 archimedeanLimit_neg_one
-/

set_option autoImplicit false

namespace QOU.Archimedean

open _root_.DilogPartAConvergence _root_.DilogReflection
open _root_.QPochhammer

/-- **`ArchimedeanLimit (-1)`.** -/
theorem archimedeanLimit_neg_one : ArchimedeanLimit (-1) := by
  /- `LiTwo` is continuous on `[-1, 1]` (Weierstrass M-test). -/
  have continuousOn_LiTwo : ContinuousOn LiTwo (Set.Icc (-1) 1) := by
    have hone := summable_LiTwo_terms (x := 1) (by norm_num)
    unfold LiTwo
    refine continuousOn_tsum (fun k => (continuous_pow (k + 1)).div_const _ |>.continuousOn)
      (u := fun k : ℕ => (1 : ℝ) ^ (k + 1) / ((k : ℝ) + 1) ^ 2) hone ?_
    intro k x hx
    rw [Real.norm_eq_abs, abs_div, abs_pow, abs_of_pos (by positivity : (0 : ℝ) < ((k : ℝ) + 1) ^ 2)]
    apply div_le_div_of_nonneg_right _ (by positivity)
    exact pow_le_pow_left₀ (abs_nonneg x) (abs_le.2 ⟨by linarith [hx.1], hx.2⟩) _
  /- The rescaled log-products at `-1` and at `y ∈ (-1, 0)` differ by at most `1 + y`,
      uniformly in `q ∈ [0, 1)` and `n`. -/
  have rescaled_log_gap {q y : ℝ} (hq0 : 0 ≤ q) (hq1 : q < 1) (hy0 : y < 0) (hy1 : -1 < y)
      (n : ℕ) :
      |(1 - q) * Real.log (partialProductLocal q (-1) n) -
          (1 - q) * Real.log (partialProductLocal q y n)| ≤ 1 + y := by
    /- The gap between the log-denominators at `-1` and at `y ∈ (-1, 0)`. -/
    have log_denom_gap {q y : ℝ} (hq0 : 0 ≤ q) (hy0 : y < 0) (hy1 : -1 < y) (n : ℕ) :
        0 ≤ Real.log (denomPolyLocal q (-1) n) - Real.log (denomPolyLocal q y n) ∧
          Real.log (denomPolyLocal q (-1) n) - Real.log (denomPolyLocal q y n) ≤
            (1 + y) * ∑ k ∈ Finset.range n, q ^ k := by
      induction n with
      | zero => simp [denomPolyLocal]
      | succ n ih =>
        have hA := denomPolyLocal_pos_of_nonpos hq0 (by norm_num : (-1 : ℝ) ≤ 0) n
        have hB := denomPolyLocal_pos_of_nonpos hq0 hy0.le n
        have hqn : 0 ≤ q ^ n := pow_nonneg hq0 n
        set a := 1 - (-1) * q ^ n
        set b := 1 - y * q ^ n
        have hb1 : 1 ≤ b := by simp only [b]; nlinarith
        have hb0 : 0 < b := by linarith
        have hab : b ≤ a := by simp only [a, b]; nlinarith
        have ha0 : 0 < a := by linarith
        have hamb : a - b = (1 + y) * q ^ n := by simp only [a, b]; ring
        rw [denomPolyLocal, denomPolyLocal, Real.log_mul ha0.ne' hA.ne',
          Real.log_mul hb0.ne' hB.ne', Finset.sum_range_succ]
        have hlog0 : Real.log b ≤ Real.log a := Real.log_le_log hb0 hab
        have hlog1 : Real.log a - Real.log b ≤ (1 + y) * q ^ n := by
          rw [← Real.log_div ha0.ne' hb0.ne']
          have h1 := Real.log_le_sub_one_of_pos (div_pos ha0 hb0)
          have h2 : a / b - 1 = (a - b) / b := by field_simp
          have h3 : (a - b) / b ≤ a - b :=
            div_le_self (by linarith) hb1
          linarith
        obtain ⟨ih0, ih1⟩ := ih
        constructor
        · linarith
        · nlinarith
    obtain ⟨h0, h1⟩ := log_denom_gap hq0 hy0 hy1 n
    have hgeo : (∑ k ∈ Finset.range n, q ^ k) * (1 - q) = 1 - q ^ n := by
      have := geom_sum_mul q n
      linarith
    have hqn : 0 ≤ q ^ n := pow_nonneg hq0 n
    rw [partialProductLocal, partialProductLocal, Real.log_inv, Real.log_inv]
    have h1q : 0 ≤ 1 - q := by linarith
    set g := Real.log (denomPolyLocal q (-1) n) - Real.log (denomPolyLocal q y n)
    have he : (1 - q) * -Real.log (denomPolyLocal q (-1) n) -
        (1 - q) * -Real.log (denomPolyLocal q y n) = -((1 - q) * g) := by
      simp only [g]; ring
    rw [he, abs_neg, abs_of_nonneg (mul_nonneg h1q h0)]
    calc (1 - q) * g ≤ (1 - q) * ((1 + y) * ∑ k ∈ Finset.range n, q ^ k) :=
          mul_le_mul_of_nonneg_left h1 h1q
      _ = (1 + y) * (1 - q ^ n) := by rw [← hgeo]; ring
      _ ≤ 1 + y := by nlinarith
  refine ⟨fun ε hε => ?_⟩
  have hc : ContinuousWithinAt LiTwo (Set.Icc (-1) 1) (-1) :=
    continuousOn_LiTwo (-1) ⟨le_refl _, by norm_num⟩
  obtain ⟨η, hη, hcont⟩ := Metric.continuousWithinAt_iff.1 hc (ε / 3) (by positivity)
  set t := min (min (η / 2) (ε / 6)) (1 / 2) with ht
  have ht0 : 0 < t := lt_min (lt_min (by positivity) (by positivity)) (by norm_num)
  have htη : t ≤ η / 2 := le_trans (min_le_left _ _) (min_le_left _ _)
  have htε : t ≤ ε / 6 := le_trans (min_le_left _ _) (min_le_right _ _)
  have ht1 : t ≤ 1 / 2 := min_le_right _ _
  set y := -1 + t
  have hy0 : y < 0 := by simp only [y]; linarith
  have hy1 : -1 < y := by simp only [y]; linarith
  have hLi : |LiTwo y - LiTwo (-1)| < ε / 3 := by
    have hmem : y ∈ Set.Icc (-1 : ℝ) 1 := ⟨hy1.le, by linarith⟩
    have hd : dist y (-1) < η := by
      rw [Real.dist_eq]; simp only [y]; rw [abs_of_pos (by linarith)]; linarith
    simpa [Real.dist_eq] using hcont hmem hd
  obtain ⟨δ, hδ, hlim⟩ := (archimedeanLimit_neg_Ioo hy0 hy1).faddeev_limit (ε / 3)
    (by positivity)
  refine ⟨min δ (1 / 2), lt_min hδ (by norm_num), ?_⟩
  rintro q n ⟨hq1, hq2, hn⟩
  have hδ' : min δ (1 / 2) ≤ δ := min_le_left _ _
  have hq0 : 0 ≤ q := by linarith [min_le_right δ (1 / 2)]
  have hnδ : (n : ℝ) * (1 - q) > δ⁻¹ :=
    lt_of_le_of_lt (inv_anti₀ (lt_min hδ (by norm_num)) hδ') hn
  have hy := hlim q n ⟨by linarith, hq2, hnδ⟩
  rw [Real.norm_eq_abs] at hy ⊢
  have hg := rescaled_log_gap hq0 hq2 hy0 hy1 n
  have h1y : 1 + y ≤ ε / 6 := by simp only [y]; linarith
  calc |(1 - q) * Real.log (partialProductLocal q (-1) n) - LiTwo (-1)|
      ≤ |(1 - q) * Real.log (partialProductLocal q (-1) n) -
            (1 - q) * Real.log (partialProductLocal q y n)| +
          |(1 - q) * Real.log (partialProductLocal q y n) - LiTwo y| +
          |LiTwo y - LiTwo (-1)| := by
        have := abs_sub_le ((1 - q) * Real.log (partialProductLocal q (-1) n))
          ((1 - q) * Real.log (partialProductLocal q y n)) (LiTwo (-1))
        have := abs_sub_le ((1 - q) * Real.log (partialProductLocal q y n)) (LiTwo y)
          (LiTwo (-1))
        linarith
    _ < ε := by linarith

/-! ## `x = 1` with shifted index `k ≥ 1`: classical `(q; q)_n` limit (Owner Default B1) -/



end QOU.Archimedean
