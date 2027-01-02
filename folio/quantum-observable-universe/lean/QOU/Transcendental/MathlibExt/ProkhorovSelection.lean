/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.MeasureTheory.Measure.Portmanteau
import Mathlib.MeasureTheory.Measure.TightNormed
import Mathlib.Probability.CDF
import Mathlib.Topology.Algebra.Module.Cardinality
import QOU.Transcendental.MathlibExt.ProkhorovSelection.Helly

/-!
# Selection from a tight sequence of probability measures on `ℝ`

A tight sequence of Borel probability measures on `ℝ` has a weakly convergent subsequence: the direct
half of Prokhorov's theorem on the line.

Helly's theorem, applied to the distribution functions, gives a subsequence and a limit `F` with
convergence at the points of continuity of `F`. Tightness makes `F` tend to `0` and `1` at the two
ends, so `F` is the distribution function of a probability measure. The half-open intervals whose end
points are points of continuity form a π-system that contains small neighbourhoods of every point, and
on them the measures converge.

Archimedean step: T2 `exists_subseq_tendsto_of_isTightMeasureSet`

-- Ref: [billingsley1995]; Yu. V. Prokhorov, Theory Probab. Appl. 1 (1956) 157–214, Theorem 1.12.
-/

set_option autoImplicit false

namespace MeasureTheory.ProbabilityMeasure

open Filter Topology Set ProbabilityTheory

/-- **Prokhorov's theorem on the line, direct half.** -/
theorem exists_subseq_tendsto_of_isTightMeasureSet (μs : ℕ → ProbabilityMeasure ℝ)
    (h : IsTightMeasureSet (range fun n => (μs n : Measure ℝ))) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∃ μ : ProbabilityMeasure ℝ,
      Tendsto (fun n => μs (φ n)) atTop (𝓝 μ) := by
  obtain ⟨φ, hφ, F, hF01, hF⟩ := Monotone.exists_subseq_tendsto_stieltjesFunction
    (fun n => cdf (μs n : Measure ℝ)) (fun n => monotone_cdf _)
    (fun n x => ⟨cdf_nonneg _ x, cdf_le_one _ x⟩)
  have hdense : Dense {x | ContinuousAt F x} := by
    have := F.mono.countable_not_continuousAt.dense_compl ℝ
    simpa [compl_setOf] using this
  -- uniform control of the tails
  have htail : ∀ ε : ℝ, 0 < ε → ∃ R : ℝ, ∀ n, (μs n : Measure ℝ).real {x | R < ‖x‖} ≤ ε := by
    intro ε hε
    have h₁ := tendsto_measure_norm_gt_of_isTightMeasureSet h
    obtain ⟨R, hR⟩ := (h₁.eventually (gt_mem_nhds (ENNReal.ofReal_pos.mpr hε))).exists
    refine ⟨R, fun n => ?_⟩
    have h₂ : (μs n : Measure ℝ) {x | R < ‖x‖} ≤ ENNReal.ofReal ε :=
      (le_iSup₂ (f := fun (μ : Measure ℝ) (_ : μ ∈ range fun n => (μs n : Measure ℝ)) =>
        μ {x | R < ‖x‖}) _ ⟨n, rfl⟩).trans hR.le
    exact ENNReal.toReal_le_of_le_ofReal hε.le h₂
  have htop : Tendsto F atTop (𝓝 1) := by
    refine tendsto_order.mpr ⟨fun a ha => ?_, fun a ha => Eventually.of_forall fun x =>
      (hF01 x).2.trans_lt ha⟩
    obtain ⟨R, hR⟩ := htail ((1 - a) / 2) (by linarith)
    obtain ⟨c, hc, hRc, -⟩ := hdense.exists_between (lt_add_one R)
    have hFc : 1 - (1 - a) / 2 ≤ F c := by
      refine ge_of_tendsto' (hF c hc) fun n => ?_
      have h₁ : (μs (φ n) : Measure ℝ).real (Iic c)ᶜ ≤ (1 - a) / 2 :=
        (measureReal_mono fun x hx => hRc.trans (lt_of_lt_of_le (not_le.mp hx) (le_abs_self x))).trans
          (hR _)
      rw [measureReal_compl measurableSet_Iic, show (μs (φ n) : Measure ℝ).real univ = 1 by simp [Measure.real], ← cdf_eq_real] at h₁
      linarith
    filter_upwards [eventually_ge_atTop c] with x hx
    linarith [F.mono hx]
  have hbot : Tendsto F atBot (𝓝 0) := by
    refine tendsto_order.mpr ⟨fun a ha => Eventually.of_forall fun x => ha.trans_le (hF01 x).1,
      fun a ha => ?_⟩
    obtain ⟨R, hR⟩ := htail (a / 2) (by linarith)
    obtain ⟨c, hc, -, hRc⟩ := hdense.exists_between (sub_one_lt (-R))
    have hFc : F c ≤ a / 2 := by
      refine le_of_tendsto' (hF c hc) fun n => ?_
      rw [cdf_eq_real]
      refine (measureReal_mono fun x hx => ?_).trans (hR (φ n))
      have hx' : x ≤ c := hx
      exact lt_of_lt_of_le (by linarith) (neg_le_abs x)
    filter_upwards [eventually_le_atBot c] with x hx
    linarith [F.mono hx]
  let μ : ProbabilityMeasure ℝ := ⟨F.measure, F.isProbabilityMeasure hbot htop⟩
  refine ⟨φ, hφ, μ, ?_⟩
  -- convergence on intervals with end points of continuity
  let S : Set (Set ℝ) := {s | ∃ a b, ContinuousAt F a ∧ ContinuousAt F b ∧ s = Ioc a b}
  have hS : IsPiSystem S := by
    rintro _ ⟨a, b, ha, hb, rfl⟩ _ ⟨a', b', ha', hb', rfl⟩ _
    refine ⟨max a a', min b b', ?_, ?_, Ioc_inter_Ioc⟩
    · rcases max_choice a a' with h | h <;> rw [h] <;> assumption
    · rcases min_choice b b' with h | h <;> rw [h] <;> assumption
  refine hS.tendsto_probabilityMeasure_of_tendsto_of_mem ?_ ?_ ?_
  · rintro _ ⟨a, b, -, -, rfl⟩
    exact measurableSet_Ioc
  · intro u hu x hx
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hu x hx
    obtain ⟨a, ha, hxa, hax⟩ := hdense.exists_between (sub_lt_self x hε)
    obtain ⟨b, hb, hxb, hbx⟩ := hdense.exists_between (lt_add_of_pos_right x hε)
    refine ⟨Ioc a b, ⟨a, b, ha, hb, rfl⟩, Ioc_mem_nhds hax hxb, fun y hy => hball ?_⟩
    rw [Metric.mem_ball, Real.dist_eq, abs_lt]
    constructor <;> linarith [hy.1, hy.2]
  · rintro _ ⟨a, b, ha, hb, rfl⟩
    have h₁ : ∀ ν : ProbabilityMeasure ℝ, ∀ G : StieltjesFunction ℝ, G.measure = (ν : Measure ℝ) →
        ν (Ioc a b) = Real.toNNReal (G b - G a) := by
      intro ν G hG
      change ((ν : Measure ℝ) (Ioc a b)).toNNReal = _
      rw [← hG, G.measure_Ioc]
      rfl
    rw [h₁ μ F rfl]
    simp only [fun n => h₁ (μs (φ n)) _ (measure_cdf (μs (φ n) : Measure ℝ))]
    exact (continuous_real_toNNReal.tendsto _).comp ((hF b hb).sub (hF a ha))

end MeasureTheory.ProbabilityMeasure
