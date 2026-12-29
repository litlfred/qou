import QOU.Transcendental.MathlibExt.PerronSum.HasSumPerron

/-!
# The summatory function as an absolutely convergent integral

The difference of the order one formula at `n + 1` and at `n` is the summatory function itself,
so no truncation and no error term is needed.

Step of `QOU.Transcendental.MathlibExt.PerronSum`; bean qou-pddf.

Archimedean step: T2 sum_eq_integral
-/

set_option autoImplicit false

namespace PerronSum

open Filter Topology Asymptotics Set Complex MeasureTheory

/-- **The summatory function as one absolutely convergent integral.** -/
theorem sum_eq_integral {f : ℕ → ℂ} {c : ℝ} (hc : 0 < c) (hf : LSeriesSummable f c) {n : ℕ}
    (hn : 0 < n) :
    ∑ k ∈ Finset.Icc 1 n, f k = (1 / (2 * Real.pi) : ℝ) • ∫ t : ℝ, LSeries f (c + t * I) *
      ((((n : ℂ) + 1) ^ ((c : ℂ) + t * I + 1) - (n : ℂ) ^ ((c : ℂ) + t * I + 1)) *
      (((c : ℂ) + t * I) * ((c : ℂ) + t * I + 1))⁻¹) := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have h1 := hasSum_perron hc (by positivity : (0 : ℝ) < n + 1) hf
  have h2 := hasSum_perron hc hn' hf
  have h := h1.sub h2
  have hint : ∀ x : ℝ, 0 < x → Integrable fun t : ℝ => LSeries f (c + t * I) *
      ((x : ℂ) ^ ((c : ℂ) + t * I + 1) * (((c : ℂ) + t * I) * ((c : ℂ) + t * I + 1))⁻¹) :=
    fun x hx => by
    have hx0 : (x : ℂ) ≠ 0 := by exact_mod_cast hx.ne'
    have hsum : ∀ t : ℝ, ‖LSeries f (c + t * I)‖ ≤ ∑' k, ‖LSeries.term f c k‖ := fun t => by
      refine tsum_of_norm_bounded hf.norm.hasSum fun k => le_of_eq ?_
      simp [LSeries.norm_term_eq]
    have hmeas : Continuous fun t : ℝ => LSeries f (c + t * I) := by
      refine continuous_tsum (fun k => ?_) hf.norm fun k t => le_of_eq (by simp [LSeries.norm_term_eq])
      rcases eq_or_ne k 0 with rfl | hk
      · simpa using continuous_const
      · have hk' : (k : ℂ) ≠ 0 := by exact_mod_cast hk
        simp only [LSeries.term_of_ne_zero hk]
        refine continuous_const.div ?_ fun t => ?_
        · exact Continuous.const_cpow (by fun_prop) (Or.inl hk')
        · rw [Ne, cpow_eq_zero_iff]; simp [hk]
    refine Integrable.bdd_mul ?_ hmeas.aestronglyMeasurable (Filter.Eventually.of_forall hsum)
    refine Integrable.bdd_mul (integrable_inv hc)
      (Continuous.const_cpow (by fun_prop) (Or.inl hx0)).aestronglyMeasurable
      (show ∀ᵐ t : ℝ ∂volume, ‖(x : ℂ) ^ ((c : ℂ) + t * I + 1)‖ ≤ x ^ (c + 1) from
        Filter.Eventually.of_forall fun t => le_of_eq ?_)
    rw [norm_cpow_eq_rpow_re_of_pos hx]; simp
  rw [← smul_sub, ← integral_sub (hint _ (by positivity)) (hint _ hn')] at h
  have hfin : HasSum (fun k : ℕ => (if k = 0 then 0 else f k * ((max ((n + 1 : ℝ) - k) 0 : ℝ) : ℂ))
      - (if k = 0 then 0 else f k * ((max ((n : ℝ) - k) 0 : ℝ) : ℂ)))
      (∑ k ∈ Finset.Icc 1 n, f k) := by
    set g : ℕ → ℂ := fun k =>
      (if k = 0 then 0 else f k * ((max ((n + 1 : ℝ) - k) 0 : ℝ) : ℂ))
      - (if k = 0 then 0 else f k * ((max ((n : ℝ) - k) 0 : ℝ) : ℂ)) with hg
    have hfg : ∑ k ∈ Finset.Icc 1 n, f k = ∑ k ∈ Finset.Icc 1 n, g k := by
      refine Finset.sum_congr rfl fun k hk => ?_
      obtain ⟨a, b⟩ := Finset.mem_Icc.1 hk
      have b' : (k : ℝ) ≤ n := by exact_mod_cast b
      simp only [hg]
      rw [if_neg (by omega), if_neg (by omega), max_eq_left (by linarith),
        max_eq_left (by linarith)]
      push_cast; ring
    · rw [hfg]
      refine hasSum_sum_of_ne_finset_zero fun k hk => ?_
      rcases eq_or_ne k 0 with rfl | h0
      · simp [g]
      have : n + 1 ≤ k := by
        by_contra h; exact hk (Finset.mem_Icc.2 ⟨by omega, by omega⟩)
      have b' : (n : ℝ) + 1 ≤ k := by exact_mod_cast this
      simp only [hg]
      rw [if_neg h0, if_neg h0, max_eq_right (by linarith), max_eq_right (by linarith)]
      simp
  rw [hfin.unique h]
  congr 2
  ext t
  push_cast; ring

end PerronSum
