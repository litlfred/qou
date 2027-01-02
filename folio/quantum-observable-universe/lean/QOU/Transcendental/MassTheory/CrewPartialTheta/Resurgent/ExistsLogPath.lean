import QOU.Transcendental.MassTheory.CrewPartialTheta.Resurgent.ContinuesAlongSum

/-!
# `exists_log_path`

A step of `Resurgent`.

Archimedean step: T2 exists_log_path
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open QOU.MassTheory.McSpiritRolenModularResurgence (HasGerm)
open scoped Real

namespace MathlibExt.PartialTheta

/-- A continuous logarithm along a path which avoids `0`. -/
theorem exists_log_path {z : ℝ → ℂ} (hz : Continuous z) (h0 : ∀ t ∈ Icc (0 : ℝ) 1, z t ≠ 0) :
    ∃ L : ℝ → ℂ, ContinuousOn L (Icc 0 1) ∧ L 0 = 0 ∧ ∀ t ∈ Icc (0 : ℝ) 1, exp (L t) = z t / z 0 :=
        by
  obtain ⟨t₀, ht₀, hmin⟩ := isCompact_Icc.exists_isMinOn (nonempty_Icc.2 zero_le_one)
    hz.norm.continuousOn (s := Icc (0 : ℝ) 1)
  have hm : 0 < ‖z t₀‖ := norm_pos_iff.2 (h0 t₀ ht₀)
  have huc := isCompact_Icc.uniformContinuousOn_of_continuous (s := Icc (0 : ℝ) 1) hz.continuousOn
  obtain ⟨δ, hδ, hd⟩ := Metric.uniformContinuousOn_iff.1 huc ‖z t₀‖ hm
  obtain ⟨K, hK⟩ := exists_nat_gt (1 / δ)
  have hK0 : (0 : ℝ) < K := (by positivity : (0 : ℝ) < 1 / δ).trans hK
  have hKδ : 1 / (K : ℝ) < δ := by rwa [one_div_lt hK0 hδ]
  set u : ℕ → ℝ → ℝ := fun j t => min t (j / K) with hu
  have hmem : ∀ j, ∀ t ∈ Icc (0 : ℝ) 1, u j t ∈ Icc (0 : ℝ) 1 := fun j t ht =>
    ⟨le_min ht.1 (by positivity), (min_le_left _ _).trans ht.2⟩
  have hslit : ∀ j, ∀ t ∈ Icc (0 : ℝ) 1, z (u (j + 1) t) / z (u j t) ∈ slitPlane := fun j t ht => by
    have h1 : dist (u (j + 1) t) (u j t) < δ := by
      refine lt_of_le_of_lt ?_ hKδ
      have e : ((j + 1 : ℕ) : ℝ) / K = j / K + 1 / K := by push_cast; ring
      have : (0 : ℝ) < 1 / K := by positivity
      simp only [hu, Real.dist_eq, e]
      rw [abs_le]
      constructor <;> rcases le_total t (j / K) with h | h <;>
        rcases le_total t (j / K + 1 / K) with h' | h' <;> simp only
            [min_eq_left, min_eq_right, h, h'] <;>
        linarith
    have h2 := hd _ (hmem (j + 1) t ht) _ (hmem j t ht) h1
    have h3 : z (u j t) ≠ 0 := h0 _ (hmem j t ht)
    have h4 : ‖z (u (j + 1) t) / z (u j t) - 1‖ < 1 := by
      rw [div_sub_one h3, norm_div, div_lt_one (norm_pos_iff.2 h3), ← dist_eq_norm]
      exact h2.trans_le (hmin (hmem j t ht))
    have h5 := QOU.MassTheory.McSpiritRolenModularResurgence.one_sub_mem
      (x := 1 - z (u (j + 1) t) / z (u j t)) (by rwa [norm_sub_rev])
    simpa using h5
  refine ⟨fun t => ∑ j ∈ Finset.range K, log (z (u (j + 1) t) / z (u j t)), ?_, ?_, fun t ht => ?_⟩
  · refine continuousOn_finset_sum _ fun j _ => ?_
    have hc : ∀ j, Continuous fun t => z (u j t) := fun j =>
      hz.comp (continuous_id.min continuous_const)
    exact ((hc (j + 1)).continuousOn.div (hc j).continuousOn fun t ht => h0 _ (hmem j t ht)).clog
      fun t ht => hslit j t ht
  · refine Finset.sum_eq_zero fun j _ => ?_
    have : ∀ i, u i 0 = 0 := fun i => min_eq_left (by positivity)
    rw [this, this, div_self (h0 0 ⟨le_rfl, zero_le_one⟩), log_one]
  · rw [exp_sum]
    have h1 : ∀ j ∈ Finset.range K, exp (log (z (u (j + 1) t) / z (u j t))) =
        z (u (j + 1) t) / z (u j t) := fun j _ => exp_log (slitPlane_ne_zero (hslit j t ht))
    rw [Finset.prod_congr rfl h1]
    have h2 : ∀ n : ℕ, ∏ j ∈ Finset.range n, z (u (j + 1) t) / z (u j t) = z (u n t) / z (u 0 t) :=
      fun n => by
        induction n with
        | zero => simp [div_self (h0 _ (hmem 0 t ht))]
        | succ n ih =>
          have := h0 _ (hmem n t ht)
          have := h0 _ (hmem 0 t ht)
          rw [Finset.prod_range_succ, ih]; field_simp
    rw [h2]
    have h3 : u K t = t := min_eq_left (by rw [div_self hK0.ne']; exact ht.2)
    have h4 : u 0 t = 0 := by simp only [hu]; simp [ht.1]
    rw [h3, h4]

end MathlibExt.PartialTheta
