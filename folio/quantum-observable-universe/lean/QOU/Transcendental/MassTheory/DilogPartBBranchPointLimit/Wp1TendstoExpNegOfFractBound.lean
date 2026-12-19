import QOU.Transcendental.MassTheory.DilogPartBBranchPointLimit.ExpSubOneLe

/-!
# `DilogPartBBranchPointLimit`, step 12 of 14: `wp1_tendsto_expNeg_of_fractBound`

Split from `QOU.Transcendental.MassTheory.DilogPartBBranchPointLimit` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DilogPartBBranchPointLimit.lean`.

Archimedean step: T2 wp1_tendsto_expNeg_of_fractBound
-/

namespace QOU.Archimedean
open _root_.DilogPartAConvergence _root_.DilogReflection
open _root_.DilogPartBBranchPointSum
open Filter Topology _root_.QPochhammer

/-- **Unconditional Dilog Part B W-P1 limit for `x = e^{−α}`, `α` badly approximable.**
    For any `α > 0` admitting a fractional-part badly-approximable bound
    `{jα} ≥ c/j` (`j ≥ 1`), the maximal-cell branch-point scaling `q_j = e^{1/(j+1)}`,
    `n_j = ⌊(j+1)α⌋` realizes the W-P1 limit `→ π²/6 − Li₂(e^{−α})` **unconditionally**:
    the bound supplies the `K = 2` quadratic gap `c/e³·(q_j−1)² ≤ 1 − x q_j^{n_j}`,
    discharging the Diophantine hypothesis of `wp1_tendsto_of_powerBound`.  This is the
    analysis half, decoupled from the number theory: any badly-approximable `α` (the
    fract-bound is the sole input) yields the limit — quadratic surds are one instance
    (`wp1_tendsto_expNegSqrt`).  The bound alone gives `{jα} > 0` (branch below 1), so
    no separate irrationality hypothesis is needed. -/
theorem wp1_tendsto_expNeg_of_fractBound {A : ℝ} (hApos : 0 < A)
    (hbadly : ∃ c : ℝ, 0 < c ∧ ∀ j : ℕ, 1 ≤ j → c / (j : ℝ) ≤ Int.fract ((j : ℝ) * A)) :
    ∃ (q : ℕ → ℝ) (n : ℕ → ℕ),
      Tendsto (fun j => (1 - q j) * ∑ k ∈ Finset.range (n j),
          Real.log (1 - Real.exp (-A) * (q j) ^ k))
        atTop (𝓝 (Real.pi ^ 2 / 6 - LiTwo (Real.exp (-A)))) := by
  obtain ⟨c₀, hc₀, hbad⟩ := hbadly
  set x : ℝ := Real.exp (-A) with hx
  have hx0 : 0 < x := Real.exp_pos _
  set m : ℕ → ℕ := fun j => j + 1 with hm
  have hmR : ∀ j, ((m j : ℝ)) = (j : ℝ) + 1 := fun j => by simp [hm]
  have hm1 : ∀ j, (1 : ℝ) ≤ (m j : ℝ) := fun j => by
    rw [hmR]; linarith [Nat.cast_nonneg (α := ℝ) j]
  have hm_pos : ∀ j, (0 : ℝ) < (m j : ℝ) := fun j => lt_of_lt_of_le one_pos (hm1 j)
  have hmge1 : ∀ j, 1 ≤ m j := fun j => by simp [hm]
  set q : ℕ → ℝ := fun j => Real.exp (1 / (m j : ℝ)) with hq
  set n : ℕ → ℕ := fun j => (⌊A * (m j : ℝ)⌋).toNat with hn
  have hAm_pos : ∀ j, 0 < A * (m j : ℝ) := fun j => mul_pos hApos (hm_pos j)
  have hn_cast : ∀ j, ((n j : ℝ)) = (⌊A * (m j : ℝ)⌋ : ℝ) := fun j => by
    simp only [hn]
    exact_mod_cast Int.toNat_of_nonneg (Int.floor_nonneg.mpr (hAm_pos j).le)
  have hfr_eq : ∀ j, A * (m j : ℝ) - (n j : ℝ) = Int.fract (A * (m j : ℝ)) := fun j => by
    rw [hn_cast j, Int.fract]
  -- x·q^n = exp(−fract/m)
  have hxqn : ∀ j, x * (q j) ^ (n j)
      = Real.exp (-(Int.fract (A * (m j : ℝ)) / (m j : ℝ))) := by
    intro j
    have hpow : (q j) ^ (n j) = Real.exp ((n j : ℝ) / (m j : ℝ)) := by
      simp only [hq]
      rw [← Real.exp_nat_mul, mul_one_div]
    rw [hx, hpow, ← Real.exp_add]
    congr 1
    have hmne : (↑(m j) : ℝ) ≠ 0 := (hm_pos j).ne'
    rw [← hfr_eq j]; field_simp; ring
  -- fract facts (positivity now comes from the badly-approximable bound, not irrationality)
  have hfr_pos : ∀ j, 0 < Int.fract (A * (m j : ℝ)) := fun j => by
    have h := hbad (m j) (hmge1 j)
    rw [mul_comm] at h
    linarith [div_pos hc₀ (hm_pos j), h]
  have hfr_lt1 : ∀ j, Int.fract (A * (m j : ℝ)) < 1 := fun j => Int.fract_lt_one _
  have hfr_nn : ∀ j, 0 ≤ Int.fract (A * (m j : ℝ)) := fun j => (hfr_pos j).le
  -- the wp1_tendsto_of_powerBound hypotheses (K = 2)
  have hq1 : ∀ j, 1 < q j := fun j => by
    rw [hq]; exact Real.one_lt_exp_iff.mpr (one_div_pos.mpr (hm_pos j))
  have hqlim : Tendsto q atTop (𝓝 1) := by
    have hmT : Tendsto (fun j => (m j : ℝ)) atTop atTop := by
      have h : Tendsto (fun j : ℕ => (j : ℝ) + 1) atTop atTop :=
        tendsto_atTop_add_const_right _ _ tendsto_natCast_atTop_atTop
      exact h.congr (fun j => (hmR j).symm)
    have h1m0 : Tendsto (fun j => 1 / (m j : ℝ)) atTop (𝓝 0) := by
      simp only [one_div]
      exact hmT.inv_tendsto_atTop
    have := (Real.continuous_exp.tendsto 0).comp h1m0
    rw [Real.exp_zero] at this
    refine this.congr (fun j => ?_)
    simp [hq, Function.comp]
  have hbelow : ∀ j, x * (q j) ^ (n j) < 1 := fun j => by
    rw [hxqn j]; exact Real.exp_lt_one_iff.mpr
      (neg_neg_of_pos (div_pos (hfr_pos j) (hm_pos j)))
  have hub : ∀ j, 1 - x * (q j) ^ (n j) ≤ (q j - 1) / q j := by
    intro j
    have hqinv : (q j - 1) / q j = 1 - Real.exp (-(1 / (m j : ℝ))) := by
      rw [hq, Real.exp_neg, sub_div, div_self (Real.exp_pos _).ne', one_div]
    rw [hxqn j, hqinv]
    have hle : Real.exp (-(1 / (m j : ℝ)))
        ≤ Real.exp (-(Int.fract (A * (m j : ℝ)) / (m j : ℝ))) := by
      apply Real.exp_le_exp.mpr
      rw [neg_le_neg_iff, div_le_div_iff_of_pos_right (hm_pos j)]
      exact (hfr_lt1 j).le
    linarith [hle]
  have hEpos : (0 : ℝ) < Real.exp 1 := Real.exp_pos _
  have hlb : ∀ j, (c₀ / (Real.exp 1) ^ 3) * (q j - 1) ^ 2 ≤ 1 - x * (q j) ^ (n j) := by
    intro j
    set fr := Int.fract (A * (m j : ℝ)) with hfrdef
    -- gap ≥ (fr/m)·e⁻¹
    have htm0 : 0 ≤ fr / (m j : ℝ) := div_nonneg (hfr_nn j) (hm_pos j).le
    have htm1 : fr / (m j : ℝ) ≤ 1 := by
      rw [div_le_one (hm_pos j)]; linarith [hfr_lt1 j, hm1 j]
    have hgap : (fr / (m j : ℝ)) * Real.exp (-1) ≤ 1 - x * (q j) ^ (n j) := by
      rw [hxqn j]; exact one_sub_exp_neg_ge htm0 htm1
    -- fr ≥ c₀/m, hence fr/m ≥ c₀/m²
    have hfr_ge : c₀ / (m j : ℝ) ≤ fr := by
      rw [hfrdef, mul_comm]; exact hbad (m j) (hmge1 j)
    have hfr_ge' : c₀ ≤ fr * (m j : ℝ) := by
      rw [div_le_iff₀ (hm_pos j)] at hfr_ge; linarith [hfr_ge]
    have htge : c₀ / (m j : ℝ) ^ 2 ≤ fr / (m j : ℝ) := by
      have h1 : fr / (m j : ℝ) = fr * (m j : ℝ) / (m j : ℝ) ^ 2 := by
        rw [pow_two]; field_simp
      rw [h1, div_le_div_iff_of_pos_right (by positivity)]
      exact hfr_ge'
    -- q − 1 ≤ e/m and (q−1)² ≤ e²/m²
    have hqm1_ub : q j - 1 ≤ Real.exp 1 / (m j : ℝ) := by
      rw [hq]
      have hb := exp_sub_one_le (show (0 : ℝ) ≤ 1 / (m j : ℝ) from by positivity)
        (show (1 : ℝ) / (m j : ℝ) ≤ 1 from by rw [div_le_one (hm_pos j)]; exact hm1 j)
      calc Real.exp (1 / (m j : ℝ)) - 1 ≤ (1 / (m j : ℝ)) * Real.exp 1 := hb
        _ = Real.exp 1 / (m j : ℝ) := by ring
    have hqm1_pos : 0 < q j - 1 := by
      rw [hq]; linarith [Real.one_lt_exp_iff.mpr (one_div_pos.mpr (hm_pos j))]
    have hsq_ub : (q j - 1) ^ 2 ≤ (Real.exp 1) ^ 2 / (m j : ℝ) ^ 2 := by
      have h1 : (q j - 1) ^ 2 ≤ (Real.exp 1 / (m j : ℝ)) ^ 2 :=
        sq_le_sq' (by nlinarith [hqm1_pos, hEpos, hm_pos j]) hqm1_ub
      rwa [div_pow] at h1
    have hc_eq : (c₀ / (Real.exp 1) ^ 3) * ((Real.exp 1) ^ 2 / (m j : ℝ) ^ 2)
        = (c₀ / (m j : ℝ) ^ 2) * Real.exp (-1) := by
      rw [Real.exp_neg]
      field_simp
    calc (c₀ / (Real.exp 1) ^ 3) * (q j - 1) ^ 2
        ≤ (c₀ / (Real.exp 1) ^ 3) * ((Real.exp 1) ^ 2 / (m j : ℝ) ^ 2) :=
          mul_le_mul_of_nonneg_left hsq_ub (by positivity)
      _ = (c₀ / (m j : ℝ) ^ 2) * Real.exp (-1) := hc_eq
      _ ≤ (fr / (m j : ℝ)) * Real.exp (-1) :=
          mul_le_mul_of_nonneg_right htge (Real.exp_pos _).le
      _ ≤ 1 - x * (q j) ^ (n j) := hgap
  exact ⟨q, n, wp1_tendsto_of_powerBound hx0 (by positivity) 2 hq1 hqlim hbelow hub hlb⟩

end QOU.Archimedean
