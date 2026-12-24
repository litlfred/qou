/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevContour.StateIntegral
import QOU.Transcendental.MathlibExt.AnalyticIntegralThree
import QOU.Transcendental.MathlibExt.RamanujanMaster.ExpDecay

/-!
# The line integral of the integrand is analytic in the parameters

Archimedean step: T3 `analyticAt_lineIntegral`
-/

set_option autoImplicit false

open Set Filter Topology MeasureTheory

namespace Complex.Faddeev

attribute [local irreducible] extension

variable {ι : Type*} [Fintype ι]

/-- Near an admissible configuration the integrand on the line is analytic and has an integrable bound. -/
theorem analyticAt_lineIntegral {b z : ℂ × ℂ × ℂ → ℂ} {A B : ι → ℂ × ℂ × ℂ → ℂ} {y₀ : ℂ × ℂ × ℂ} {x : ℝ}
    (hb0 : 0 < (b y₀).re) (hb : AnalyticAt ℂ b y₀) (hz : AnalyticAt ℂ z y₀) (hA : ∀ i, AnalyticAt ℂ (A i) y₀)
    (hB : ∀ i, AnalyticAt ℂ (B i) y₀) (h0 : (z y₀).re < 0) (h1 : (∑ j, B j y₀ - ∑ i, A i y₀).re < (z y₀).re)
    (hx : ∀ᶠ y in 𝓝 y₀, 0 < (b y).re ∧ Offset (b y) (fun i => A i y) (fun i => B i y) x) :
    AnalyticAt ℂ (fun y => SeparatedContour.lineIntegral
      (integrand (b y) (z y) (fun i => A i y) (fun i => B i y)) x I) y₀ := by
  have hline : ∀ s : ℝ, ((x : ℂ) + s * I).re = x := fun s => by simp
  have hanear : ∀ᶠ y in 𝓝 y₀, ∀ w : ℂ, w.re = x → AnalyticAt ℂ (fun p : (ℂ × ℂ × ℂ) × ℂ =>
      integrand (b p.1) (z p.1) (fun i => A i p.1) (fun i => B i p.1) p.2) (y, w) := by
    filter_upwards [hx, hb.eventually_analyticAt, hz.eventually_analyticAt,
      eventually_all.2 fun i => (hA i).eventually_analyticAt, eventually_all.2 fun i => (hB i).eventually_analyticAt]
      with y hx hb hz hA hB w hw
    refine analyticAt_integrand (b := fun p : (ℂ × ℂ × ℂ) × ℂ => b p.1) (z := fun p => z p.1) (A := fun i p => A i p.1)
      (B := fun i p => B i p.1) (w := fun p => p.2) (y₀ := (y, w)) hx.1 (hb.comp_of_eq analyticAt_fst rfl)
      (hz.comp_of_eq analyticAt_fst rfl) analyticAt_snd (fun i => (hA i).comp_of_eq analyticAt_fst rfl)
      (fun i => (hB i).comp_of_eq analyticAt_fst rfl) (fun h => hx.2.2 w h hw) (not_mem_rightPoles hx.1 hx.2.1 hw.le)
  obtain ⟨C, hC, δ, hδ, Y, hT⟩ := integrand_tail (l := 𝓝 y₀) (b := b) (z := z) (A := fun y i => A i y)
    (B := fun y i => B i y) hb0 hb.continuousAt hz.continuousAt (tendsto_pi_nhds.2 fun i => (hA i).continuousAt)
    (tendsto_pi_nhds.2 fun i => (hB i).continuousAt) h0 h1 x x
  -- the bound on the compact part of the line
  have hK : IsCompact (Icc (-Y) Y) := isCompact_Icc
  have hcont : ∀ s : ℝ, ContinuousAt (fun p : (ℂ × ℂ × ℂ) × ℝ =>
      integrand (b p.1) (z p.1) (fun i => A i p.1) (fun i => B i p.1) ((x : ℂ) + p.2 * I)) (y₀, s) := fun s =>
    ContinuousAt.comp (g := fun p : (ℂ × ℂ × ℂ) × ℂ =>
      integrand (b p.1) (z p.1) (fun i => A i p.1) (fun i => B i p.1) p.2)
      (f := fun p : (ℂ × ℂ × ℂ) × ℝ => (p.1, (x : ℂ) + p.2 * I))
      (hanear.self_of_nhds _ (hline s)).continuousAt (by fun_prop)
  obtain ⟨M, hM⟩ := hK.exists_bound_of_continuousOn (f := fun s : ℝ =>
      integrand (b y₀) (z y₀) (fun i => A i y₀) (fun i => B i y₀) ((x : ℂ) + s * I)) fun s _ =>
    (ContinuousAt.comp (g := fun p : (ℂ × ℂ × ℂ) × ℝ =>
      integrand (b p.1) (z p.1) (fun i => A i p.1) (fun i => B i p.1) ((x : ℂ) + p.2 * I)) (f := fun s : ℝ => (y₀, s))
      (hcont s) (by fun_prop)).continuousWithinAt
  have hmid : ∀ᶠ y in 𝓝 y₀, ∀ s ∈ Icc (-Y) Y,
      ‖integrand (b y) (z y) (fun i => A i y) (fun i => B i y) ((x : ℂ) + s * I)‖ ≤ M + 1 := by
    refine hK.eventually_forall_of_forall_eventually fun s hs => ?_
    exact ((hcont s).norm.eventually_lt_const ((hM s hs).trans_lt (lt_add_one M))).mono fun _ h => h.le
  have hM1 : 0 ≤ M + 1 ∨ Y < 0 := by
    by_cases hY : 0 ≤ Y
    · exact Or.inl (by linarith [(norm_nonneg _).trans (hM 0 ⟨by linarith, hY⟩)])
    · exact Or.inr (not_le.1 hY)
  refine analyticAt_integral_three (g := fun s : ℝ => (|M + 1| * Real.exp (δ * Y) + C) * Real.exp (-(δ * |s|))) ?_ ?_ ?_
    ((RamanujanMaster.integrable_exp_neg_mul_abs hδ).const_mul _)
  · filter_upwards [hanear] with y hy
    refine Continuous.aestronglyMeasurable (Continuous.mul ?_ continuous_const)
    rw [continuous_iff_continuousAt]
    exact fun s => ContinuousAt.comp (g := fun p : (ℂ × ℂ × ℂ) × ℂ =>
      integrand (b p.1) (z p.1) (fun i => A i p.1) (fun i => B i p.1) p.2)
      (f := fun s : ℝ => (y, (x : ℂ) + s * I)) (hy _ (hline s)).continuousAt (by fun_prop)
  · filter_upwards [hanear] with y hy s
    exact (AnalyticAt.comp (g := fun p : (ℂ × ℂ × ℂ) × ℂ =>
      integrand (b p.1) (z p.1) (fun i => A i p.1) (fun i => B i p.1) p.2)
      (f := fun y => (y, (x : ℂ) + s * I)) (hy _ (hline s)) (by fun_prop)).mul analyticAt_const
  · filter_upwards [hT, hmid] with y hT hmid s
    rw [norm_mul, norm_I, mul_one, add_mul]
    have e0 := Real.exp_pos (-(δ * |s|))
    rcases le_total Y |s| with h | h
    · have := hT ((x : ℂ) + s * I) (hline s).ge (hline s).le (by simpa using h)
      simp only [add_im, ofReal_im, mul_im, ofReal_re, I_im, I_re, mul_one, mul_zero, zero_add, add_zero] at this
      refine this.trans (le_add_of_nonneg_left (by positivity))
    · refine ((hmid s (abs_le.1 h)).trans ?_).trans (le_add_of_nonneg_right (by positivity))
      rw [mul_assoc, ← Real.exp_add]
      have : 1 ≤ Real.exp (δ * Y + -(δ * |s|)) := Real.one_le_exp (by nlinarith)
      nlinarith [le_abs_self (M + 1), abs_nonneg (M + 1)]

end Complex.Faddeev
