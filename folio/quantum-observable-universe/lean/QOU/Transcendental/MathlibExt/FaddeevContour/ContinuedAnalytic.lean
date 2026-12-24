/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevContour.Continued

/-!
# The continued state integral is analytic in all its parameters

Archimedean step: T3 `analyticAt_continued`
-/

set_option autoImplicit false

open Set Filter Topology

namespace Complex.Faddeev

attribute [local irreducible] extension stateIntegral

open QCalculus.ContiguityDescent

variable {ι E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]

theorem analyticAt_coeff_prod [DecidableEq ι] {a : ι → E → ℂ} {y₀ : E} (ha : ∀ i, AnalyticAt ℂ (a i) y₀) (s : Finset ι) :
    ∀ l, AnalyticAt ℂ (fun y => (∏ i ∈ s, (1 - Polynomial.C (a i y) * Polynomial.X)).coeff l) y₀ := by
  induction s using Finset.induction_on with
  | empty => intro l; simp only [Finset.prod_empty]; exact analyticAt_const
  | insert i s hi ih =>
    intro l
    simp only [Finset.prod_insert hi, sub_mul, one_mul, Polynomial.coeff_sub, mul_assoc, Polynomial.coeff_C_mul]
    refine (ih l).sub ((ha i).mul ?_)
    cases l with
    | zero => simp only [Polynomial.coeff_X_mul_zero]; exact analyticAt_const
    | succ l => simp only [Polynomial.coeff_X_mul]; exact ih l

variable [Fintype ι] {b z : E → ℂ} {A B : ι → E → ℂ} {y₀ : E}

theorem analyticAt_expMul_comp (hb : AnalyticAt ℂ b y₀) (hz : AnalyticAt ℂ z y₀) :
    AnalyticAt ℂ (fun y => expMul (b y) (z y)) y₀ := by
  have h : AnalyticAt ℂ (fun y => z y * (2 * Real.pi * I * b y)) y₀ := hz.mul (analyticAt_const.mul hb)
  exact AnalyticAt.comp (g := exp) analyticAt_cexp h

theorem analyticAt_coeff_cycle (hb0 : b y₀ ≠ 0) (hb : AnalyticAt ℂ b y₀) (hA : ∀ i, AnalyticAt ℂ (A i) y₀) (l : ℕ) :
    AnalyticAt ℂ (fun y => (cycle (b y) fun i => A i y).coeff l) y₀ := by
  classical
  exact analyticAt_coeff_prod (fun i => analyticAt_expMul_comp (hb.inv hb0) (hA i)) Finset.univ l

theorem analyticAt_raise (hb0 : b y₀ ≠ 0) (hb : AnalyticAt ℂ b y₀) (hA : ∀ i, AnalyticAt ℂ (A i) y₀) (N : ℕ) (i : ι) :
    AnalyticAt ℂ (fun y => raise (b y) (fun i => A i y) N i) y₀ := (hA i).add (analyticAt_const.mul (hb.inv hb0))

theorem analyticAt_denominator (hb0 : b y₀ ≠ 0) (hb : AnalyticAt ℂ b y₀) (hz : AnalyticAt ℂ z y₀)
    (hA : ∀ i, AnalyticAt ℂ (A i) y₀) (hB : ∀ i, AnalyticAt ℂ (B i) y₀) (N j : ℕ) :
    AnalyticAt ℂ (fun y => denominator (b y) (fun i => A i y) (fun i => B i y) (z y, N, j)) y₀ := by
  have h1 := analyticAt_expMul_comp (hb.inv hb0) hz.neg
  by_cases h : j = 0
  · simp only [denominator, h, if_true]; exact analyticAt_const.sub h1
  · simp only [denominator, h, if_false]
    exact (h1.mul (analyticAt_coeff_cycle hb0 hb hB _)).sub
      (analyticAt_coeff_cycle (A := fun i y => raise (b y) (fun i => A i y) N i) hb0 hb (analyticAt_raise hb0 hb hA N) _)

theorem analyticAt_numerator (hb0 : b y₀ ≠ 0) (hb : AnalyticAt ℂ b y₀) (hz : AnalyticAt ℂ z y₀)
    (hA : ∀ i, AnalyticAt ℂ (A i) y₀) (hB : ∀ i, AnalyticAt ℂ (B i) y₀) (l : Fin (Fintype.card ι)) (N j : ℕ) :
    AnalyticAt ℂ (fun y => numerator (b y) (fun i => A i y) (fun i => B i y) l (z y, N, j)) y₀ := by
  have h1 := analyticAt_expMul_comp (hb.inv hb0) hz.neg
  have hr := analyticAt_raise hb0 hb hA N
  by_cases h : j = 0
  · simp only [numerator, h, if_true]
    exact (h1.mul (analyticAt_coeff_cycle hb0 hb hB _)).sub
      (analyticAt_coeff_cycle (A := fun i y => raise (b y) (fun i => A i y) N i - (b y)⁻¹) hb0 hb
        (fun i => (hr i).sub (hb.inv hb0)) _)
  · simp only [numerator, h, if_false]
    have hu := fun l => analyticAt_coeff_cycle (A := fun i y => raise (b y) (fun i => A i y) N i) hb0 hb hr l
    have hv := fun l => analyticAt_coeff_cycle hb0 hb hB l
    exact h1.mul (((hv _).mul (hu _)).sub ((hu _).mul (hv _)))

/-- The finite set of conditions is open. -/
theorem eventually_clear (hb0 : 0 < (b y₀).re) (hb : AnalyticAt ℂ b y₀) (hz : AnalyticAt ℂ z y₀)
    (hA : ∀ i, AnalyticAt ℂ (A i) y₀) (hB : ∀ i, AnalyticAt ℂ (B i) y₀) (K : ℕ)
    (h : Clear K (b y₀) (z y₀) (fun i => A i y₀) fun i => B i y₀) :
    ∀ᶠ y in 𝓝 y₀, Clear K (b y) (z y) (fun i => A i y) fun i => B i y := by
  have hbn := ne_zero_of_re_pos hb0
  have : ∀ᶠ y in 𝓝 y₀, ∀ k ∈ Finset.range (K + 1), ∀ N ∈ Finset.range (K + 1),
      denominator (b y) (fun i => A i y) (fun i => B i y) (z y - k * (b y)⁻¹, N, 0) ≠ 0 ∧
      denominator (b y) (fun i => A i y) (fun i => B i y) (z y - k * (b y)⁻¹, N, 1) ≠ 0 ∧
      Apart (b y) (fun i => A i y) (fun i => B i y) N := by
    refine (Finset.eventually_all _).2 fun k hk => (Finset.eventually_all _).2 fun N hN => ?_
    obtain ⟨h1, h2, h3⟩ := h k (Nat.lt_succ_iff.1 (Finset.mem_range.1 hk)) N (Nat.lt_succ_iff.1 (Finset.mem_range.1 hN))
    have hz' : AnalyticAt ℂ (fun y => z y - k * (b y)⁻¹) y₀ := hz.sub (analyticAt_const.mul (hb.inv hbn))
    refine ((analyticAt_denominator hbn hb hz' hA hB N 0).continuousAt.eventually_ne h1).and
      (((analyticAt_denominator hbn hb hz' hA hB N 1).continuousAt.eventually_ne h2).and ?_)
    refine eventually_all.2 fun i => eventually_all.2 fun j => ?_
    have hc : AnalyticAt ℂ (fun y => (b y + (b y)⁻¹ - (raise (b y) (fun i => A i y) N i - B j y), b y)) y₀ :=
      ((hb.add (hb.inv hbn)).sub ((analyticAt_raise hbn hb hA N i).sub (hB j))).prod hb
    exact hc.continuousAt.eventually (eventually_not_pole hb0 (h3 i j))
  exact this.mono fun y h k hk N hN => h k (Finset.mem_range.2 (Nat.lt_succ_of_le hk)) N (Finset.mem_range.2 (Nat.lt_succ_of_le hN))

theorem eventually_level (hb0 : 0 < (b y₀).re) (hb : ContinuousAt b y₀) (hz : ContinuousAt z y₀)
    (hA : ∀ i, ContinuousAt (A i) y₀) (hB : ∀ i, ContinuousAt (B i) y₀) : ∃ M : ℕ, ∀ᶠ y in 𝓝 y₀, 0 < (b y).re ∧
    (z y).re < M * (b y)⁻¹.re ∧
    Fintype.card ι * (b y)⁻¹.re < (z y - (∑ j, B j y - ∑ i, A i y)).re + M * (b y)⁻¹.re := by
  have hc := inv_re_pos hb0
  have hre : ∀ {f : E → ℂ}, ContinuousAt f y₀ → ContinuousAt (fun y => (f y).re) y₀ := fun h =>
    continuous_re.continuousAt.comp h
  have hi := hre (hb.inv₀ (ne_zero_of_re_pos hb0))
  have hd : ContinuousAt (fun y => z y - (∑ j, B j y - ∑ i, A i y)) y₀ :=
    hz.sub ((tendsto_finset_sum _ fun j _ => hB j).sub (tendsto_finset_sum _ fun j _ => hA j))
  obtain ⟨M, hM⟩ := exists_nat_gt (max ((z y₀).re / (b y₀)⁻¹.re)
    ((Fintype.card ι * (b y₀)⁻¹.re - (z y₀ - (∑ j, B j y₀ - ∑ i, A i y₀)).re) / (b y₀)⁻¹.re))
  have k1 := (le_max_left _ _).trans_lt hM
  have k2 := (le_max_right _ _).trans_lt hM
  rw [div_lt_iff₀ hc] at k1 k2
  exact ⟨M, ((hre hb).eventually (lt_mem_nhds hb0)).and
    ((ContinuousAt.eventually_lt (hre hz) (continuousAt_const.mul hi) k1).and
      (ContinuousAt.eventually_lt (continuousAt_const.mul hi) ((hre hd).add (continuousAt_const.mul hi)) (by linarith)))⟩

end Complex.Faddeev
