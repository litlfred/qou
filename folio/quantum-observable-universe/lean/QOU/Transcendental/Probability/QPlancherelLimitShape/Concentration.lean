import QOU.Transcendental.Probability.QPlancherelLimitShape.ShapeLaw

/-!
# A mean square bound makes the rescaled shape converge

A neighbourhood of a point of `ℕ → ℝ` constrains finitely many coordinates, and the mean square error
of all coordinates together is at most a constant times `n`. After division by `n²` it tends to zero.

Archimedean step: T3 tendsto_shapeLaw

LaTeX label: `thm:q-plancherel-asymptotic-skeleton`
-/

set_option autoImplicit false

open Finset MeasureTheory Filter Topology QOU.Mathlib QOU.QPlancherelLowerRows QOU.QPlancherelRowLaw

namespace QOU.QPlancherelProcess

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

end QOU.QPlancherelProcess
