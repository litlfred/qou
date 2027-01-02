import BraidKnotOctonion.QPlancherelRowLaw
import BraidKnotOctonion.QPlancherelCovariance
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Measure.Portmanteau
import Mathlib.MeasureTheory.Measure.DiracProba

/-!
# The limit shape of the q-Plancherel measure

Let `λ` have law `M_{n,q}`. For `q < 1` the sequence `(λ₀/n, λ₁/n, …)` of rescaled rows converges in
law, in the product space `ℕ → ℝ`, to the point mass at `((1 - q) qⁱ)ᵢ`. For `q > 1` the same holds
for the columns with `q⁻¹` in place of `q`.

A neighbourhood of a point of the product space constrains finitely many coordinates, and the mean
square error of all coordinates together is at most a constant times `n`
(`mean_sq_rows_le`, `mean_sq_cols_le`). After division by `n²` it tends to zero.

Archimedean step: T3 tendsto_shapeLaw

LaTeX label: `thm:q-plancherel-asymptotic-skeleton`

-- Ref: [feray-meliot2012] Theorem 1
-/

set_option autoImplicit false

open Finset MeasureTheory Filter Topology QOU.Mathlib QOU.QPlancherelLowerRows QOU.QPlancherelRowLaw

namespace QOU.QPlancherelProcess

/-- The law of `(r λ i / n)_i` in `ℕ → ℝ` when `λ` has law `M_{n,q}`. -/
noncomputable def shapeLaw {q : ℝ} (h0 : 0 < q) (r : YoungDiagram → ℕ → ℕ) (n : ℕ) :
    ProbabilityMeasure (ℕ → ℝ) :=
  ⟨∑ μ : Level n, ENNReal.ofReal (qPlancherel q μ.1) •
      Measure.dirac (fun i => (r μ.1 i : ℝ) / n), by
    constructor
    simp only [Measure.finsetSum_apply, Measure.smul_apply, measure_univ, smul_eq_mul, mul_one]
    have hq : ∀ k, 0 < k → IsUnit (qnum q k) := fun k hk => (qnum_pos h0 hk).ne'.isUnit
    rw [← ENNReal.ofReal_sum_of_nonneg fun μ _ => qPlancherel_nonneg h0 hq μ.1,
      (feray_meliot_proposition_2_1 hq n).2.2, ENNReal.ofReal_one]⟩

theorem integral_shapeLaw {q : ℝ} (h0 : 0 < q) (r : YoungDiagram → ℕ → ℕ) (n : ℕ)
    (f : BoundedContinuousFunction (ℕ → ℝ) ℝ) :
    ∫ x, f x ∂(shapeLaw h0 r n : Measure (ℕ → ℝ)) =
      mean q n fun μ => f fun i => (r μ i : ℝ) / n := by
  have hq : ∀ k, 0 < k → IsUnit (qnum q k) := fun k hk => (qnum_pos h0 hk).ne'.isUnit
  rw [shapeLaw, ProbabilityMeasure.coe_mk, integral_finsetSum_measure fun μ _ =>
    (f.integrable _).smul_measure ENNReal.ofReal_ne_top, mean]
  refine sum_congr rfl fun μ _ => ?_
  rw [integral_smul_measure, integral_dirac,
    ENNReal.toReal_ofReal (qPlancherel_nonneg h0 hq μ.1), smul_eq_mul]

/-- A mean square bound of order `n` for the parts `r λ i` about `n pᵢ` makes the rescaled shape
converge to the sequence `p`. -/
theorem tendsto_shapeLaw {q : ℝ} (h0 : 0 < q) (r : YoungDiagram → ℕ → ℕ) (p : ℕ → ℝ) (K : ℝ)
    (hK : ∀ n N : ℕ, mean q n (fun μ => ∑ i ∈ range N, ((r μ i : ℝ) - n * p i) ^ 2) ≤ K * n) :
    Tendsto (shapeLaw h0 r) atTop (𝓝 (diracProba p)) := by
  have hq : ∀ k, 0 < k → IsUnit (qnum q k) := fun k hk => (qnum_pos h0 hk).ne'.isUnit
  refine ProbabilityMeasure.tendsto_iff_forall_integral_tendsto.mpr fun f => ?_
  have hdir : ∫ x, f x ∂(diracProba p : Measure (ℕ → ℝ)) = f p := integral_dirac _ _
  rw [hdir, Metric.tendsto_atTop]
  intro ε hε
  -- a cylinder around `p` on which `f` is close to `f p`
  have hU : {x | |f x - f p| < ε / 2} ∈ 𝓝 p := by
    have := f.continuous.continuousAt.preimage_mem_nhds (Metric.ball_mem_nhds (f p) (half_pos hε))
    exact this
  rw [nhds_pi, Filter.mem_pi] at hU
  obtain ⟨I, hI, t, ht, hsub⟩ := hU
  have hδ : ∃ δ > 0, ∀ i ∈ I, Metric.ball (p i) δ ⊆ t i := by
    have : ∀ᶠ δ in 𝓝[>] (0 : ℝ), ∀ i ∈ I, Metric.ball (p i) δ ⊆ t i := by
      rw [eventually_all_finite hI]
      intro i _
      obtain ⟨d, hd, hs⟩ := Metric.mem_nhds_iff.mp (ht i)
      filter_upwards [Ioo_mem_nhdsGT hd] with δ h using (Metric.ball_subset_ball h.2.le).trans hs
    obtain ⟨δ, h, h'⟩ := (this.and self_mem_nhdsWithin).exists
    exact ⟨δ, h', h⟩
  obtain ⟨δ, hδ0, hδ⟩ := hδ
  obtain ⟨N, hN⟩ : ∃ N, ∀ i ∈ I, i < N := by
    obtain ⟨N, hN⟩ := hI.bddAbove
    exact ⟨N + 1, fun i hi => Nat.lt_succ_of_le (hN hi)⟩
  set C := 2 * ‖f‖ / δ ^ 2 with hC
  have hC0 : 0 ≤ C := by positivity
  -- pointwise bound
  have hpt : ∀ n : ℕ, 0 < n → ∀ μ : YoungDiagram, |f (fun i => (r μ i : ℝ) / n) - f p| ≤
      ε / 2 + C / n ^ 2 * ∑ i ∈ range N, ((r μ i : ℝ) - n * p i) ^ 2 := by
    intro n hn μ
    have hn' : (0 : ℝ) < n := Nat.cast_pos.mpr hn
    have hS : 0 ≤ ∑ i ∈ range N, ((r μ i : ℝ) - n * p i) ^ 2 := sum_nonneg fun _ _ => sq_nonneg _
    by_cases h : ∀ i ∈ I, |(r μ i : ℝ) / n - p i| < δ
    · have h1 : |f (fun i => (r μ i : ℝ) / n) - f p| < ε / 2 :=
        hsub fun i hi => hδ i hi (by simpa [Real.dist_eq] using h i hi)
      have : 0 ≤ C / n ^ 2 * ∑ i ∈ range N, ((r μ i : ℝ) - n * p i) ^ 2 := by positivity
      linarith
    · push Not at h
      obtain ⟨i, hi, hle⟩ := h
      have h2 : |f (fun i => (r μ i : ℝ) / n) - f p| ≤ 2 * ‖f‖ := by
        have := f.dist_le_two_norm (fun i => (r μ i : ℝ) / n) p
        rwa [Real.dist_eq] at this
      have h3 : δ ^ 2 * n ^ 2 ≤ ∑ i ∈ range N, ((r μ i : ℝ) - n * p i) ^ 2 := by
        refine le_trans ?_ (single_le_sum (f := fun i => ((r μ i : ℝ) - n * p i) ^ 2)
          (fun _ _ => sq_nonneg _) (mem_range.mpr (hN i hi)))
        have e : (r μ i : ℝ) - n * p i = ((r μ i : ℝ) / n - p i) * n := by field_simp
        show _ ≤ ((r μ i : ℝ) - n * p i) ^ 2
        rw [e, mul_pow, ← sq_abs ((r μ i : ℝ) / n - p i)]
        gcongr
      have h4 : 2 * ‖f‖ ≤ C / n ^ 2 * ∑ i ∈ range N, ((r μ i : ℝ) - n * p i) ^ 2 := by
        calc 2 * ‖f‖ = C / n ^ 2 * (δ ^ 2 * n ^ 2) := by rw [hC]; field_simp
          _ ≤ _ := by gcongr
      linarith
  obtain ⟨M, hM⟩ := exists_nat_gt (2 * (C * K) / ε)
  refine ⟨M + 1, fun n hn => ?_⟩
  have hn0 : 0 < n := by omega
  have hn' : (0 : ℝ) < n := Nat.cast_pos.mpr hn0
  rw [integral_shapeLaw, Real.dist_eq]
  have hsum : ∑ μ : Level n, qPlancherel q μ.1 = 1 := (feray_meliot_proposition_2_1 hq n).2.2
  have e1 : mean q n (fun μ => f fun i => (r μ i : ℝ) / n) - f p =
      ∑ μ : Level n, qPlancherel q μ.1 * (f (fun i => (r μ.1 i : ℝ) / n) - f p) := by
    simp only [mul_sub, sum_sub_distrib, ← sum_mul, hsum, one_mul, mean]
  have e2 : ∑ μ : Level n, qPlancherel q μ.1 * (ε / 2 + C / n ^ 2 *
      ∑ i ∈ range N, ((r μ.1 i : ℝ) - n * p i) ^ 2) =
      ε / 2 + C / n ^ 2 * mean q n (fun μ => ∑ i ∈ range N, ((r μ i : ℝ) - n * p i) ^ 2) := by
    simp only [mul_add, sum_add_distrib, ← sum_mul, hsum, one_mul, mean]
    congr 1
    rw [Finset.mul_sum (a := C / (n : ℝ) ^ 2)]
    exact sum_congr rfl fun _ _ => mul_left_comm _ _ _
  have b : |mean q n (fun μ => f fun i => (r μ i : ℝ) / n) - f p| ≤
      ε / 2 + C / n ^ 2 * (K * n) := by
    rw [e1]
    refine (abs_sum_le_sum_abs _ _).trans ?_
    refine le_trans (sum_le_sum fun μ _ => ?_) (e2.le.trans ?_)
    · rw [abs_mul, abs_of_nonneg (qPlancherel_nonneg h0 hq μ.1)]
      exact mul_le_mul_of_nonneg_left (hpt n hn0 μ.1) (qPlancherel_nonneg h0 hq μ.1)
    · gcongr
      exact hK n N
  have e3 : C / (n : ℝ) ^ 2 * (K * n) = C * K / n := by field_simp
  have hMn : 2 * (C * K) / ε < n := hM.trans_le (by exact_mod_cast (by omega : M ≤ n))
  have b2 : C * K / n < ε / 2 := by
    rw [div_lt_iff₀ hε] at hMn
    rw [div_lt_iff₀ hn']
    linarith
  rw [e3] at b
  linarith

/-- **Limit shape of the q-Plancherel measure, `q < 1`.** The law of the rescaled rows
`(λ₀/n, λ₁/n, …)` converges weakly to the point mass at the geometric sequence `((1 - q) qⁱ)ᵢ`. -/
theorem tendsto_rowShape {q : ℝ} (h0 : 0 < q) (h1 : q < 1) :
    Tendsto (shapeLaw h0 YoungDiagram.rowLen) atTop (𝓝 (diracProba fun i => (1 - q) * q ^ i)) := by
  have hq : ∀ k, 0 < k → IsUnit (qnum q k) := fun k hk => (qnum_pos h0 hk).ne'.isUnit
  have h2 : 0 < 1 - q ^ 2 := by nlinarith
  refine tendsto_shapeLaw h0 _ _ (4 * q / (1 - q ^ 2)) fun n N => ?_
  have := mean_sq_rows_le h0 h1 hq n N
  rw [div_mul_eq_mul_div, le_div_iff₀ h2, mul_comm]
  exact this

/-- **Limit shape of the q-Plancherel measure, `q > 1`.** The law of the rescaled columns converges
weakly to the point mass at `((1 - q⁻¹) q⁻ⁱ)ᵢ`. -/
theorem tendsto_columnShape {q : ℝ} (h1 : 1 < q) :
    Tendsto (shapeLaw (one_pos.trans h1) YoungDiagram.colLen) atTop
      (𝓝 (diracProba fun i => (1 - q⁻¹) * q⁻¹ ^ i)) := by
  have h0 : 0 < q := one_pos.trans h1
  have hq : ∀ k, 0 < k → IsUnit (qnum q k) := fun k hk => (qnum_pos h0 hk).ne'.isUnit
  have h3 : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ h1
  have h4 : 0 < q⁻¹ := inv_pos.mpr h0
  have h2 : 0 < 1 - q⁻¹ ^ 2 := by nlinarith
  refine tendsto_shapeLaw h0 _ _ (4 * q⁻¹ / (1 - q⁻¹ ^ 2)) fun n N => ?_
  have := mean_sq_cols_le (Units.mk0 q h0.ne') h1 hq n N
  simp only [Units.val_inv_eq_inv_val, Units.val_mk0] at this
  rw [div_mul_eq_mul_div, le_div_iff₀ h2, mul_comm]
  exact this

/-- **The limit shape for `q ≠ 1`.** The statement of `thm:q-plancherel-asymptotic-skeleton`: rows
for `q < 1`, columns for `q > 1`. -/
theorem limit_shape {q : ℝ} (h0 : 0 < q) :
    (q < 1 → Tendsto (shapeLaw h0 YoungDiagram.rowLen) atTop
      (𝓝 (diracProba fun i => (1 - q) * q ^ i))) ∧
    (1 < q → Tendsto (shapeLaw h0 YoungDiagram.colLen) atTop
      (𝓝 (diracProba fun i => (1 - q⁻¹) * q⁻¹ ^ i))) :=
  ⟨fun h1 => tendsto_rowShape h0 h1, fun h1 => tendsto_columnShape h1⟩

end QOU.QPlancherelProcess
