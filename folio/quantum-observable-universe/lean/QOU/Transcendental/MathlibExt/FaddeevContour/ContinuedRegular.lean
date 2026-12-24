/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevContour.ContinuedAnalytic

/-!
# The continued state integral is analytic in its parameters and meromorphic in `z`

Archimedean step: T3 `analyticAt_continued`
-/

set_option autoImplicit false

open Set Filter Topology

namespace Complex.Faddeev

attribute [local irreducible] extension stateIntegral

open QCalculus.ContiguityDescent

variable {ι : Type*} [Fintype ι]

/-- **Analyticity**, for three parameters. -/
theorem analyticAt_continued {b z : ℂ × ℂ × ℂ → ℂ} {A B : ι → ℂ × ℂ × ℂ → ℂ} {y₀ : ℂ × ℂ × ℂ}
    (hb0 : 0 < (b y₀).re) (hb : AnalyticAt ℂ b y₀) (hz : AnalyticAt ℂ z y₀) (hA : ∀ i, AnalyticAt ℂ (A i) y₀)
    (hB : ∀ i, AnalyticAt ℂ (B i) y₀) (h : ∀ K, Clear K (b y₀) (z y₀) (fun i => A i y₀) fun i => B i y₀) :
    AnalyticAt ℂ (fun y => continued (b y) (z y) (fun i => A i y) fun i => B i y) y₀ := by
  have hbn := ne_zero_of_re_pos hb0
  obtain ⟨M, hM⟩ := eventually_level hb0 hb.continuousAt hz.continuousAt (fun i => (hA i).continuousAt)
    fun i => (hB i).continuousAt
  set K := (Fintype.card ι + 1) * ((Fintype.card ι + 2) * M) + 1 with hK
  have hKe : K = Fintype.card ι * ((Fintype.card ι + 2) * M) + (Fintype.card ι + 2) * M + 1 := by rw [hK, Nat.succ_mul]
  have hz' : ∀ k : ℕ, AnalyticAt ℂ (fun y => z y - k * (b y)⁻¹) y₀ := fun k => hz.sub (analyticAt_const.mul (hb.inv hbn))
  have key := descend_induction (fun f => AnalyticAt ℂ f y₀) (b := b) (z := z) (A := A) (B := B) (y₀ := y₀) (K := K)
    (fun F hF => Finset.analyticAt_fun_sum _ fun l _ => hF l) (fun F G hF hG => hF.mul hG)
    (fun l k hk N hN j => (analyticAt_numerator hbn hb (hz' k) hA hB l N j).div
      (analyticAt_denominator hbn hb (hz' k) hA hB N j) (by
        rw [denominator_phase]
        split_ifs
        exacts [(h K k hk N hN).1, (h K k hk N hN).2.1]))
    (fun k N hN a1 a2 => analyticAt_stateIntegral (z := fun y => z y - k * (b y)⁻¹)
      (A := fun i y => raise (b y) (fun i => A i y) N i) hb0 hb (hz' k) (analyticAt_raise hbn hb hA N) hB a1 a2
      (h K 0 (Nat.zero_le _) N hN).2.2.disjoint) hb0
    (m := (Fintype.card ι + 2) * M) (k := 0) (N := 0) 0 (by omega) (by omega)
    (by
      have := reach_base hb0 (r := Fintype.card ι) (d := ∑ j, B j y₀ - ∑ i, A i y₀) M (N := 0) hM.self_of_nhds.2.1 (by simpa using hM.self_of_nhds.2.2)
      simpa using this)
  refine key.congr ?_
  filter_upwards [hM, eventually_clear hb0 hb hz hA hB K (h K)] with y h1 h2
  rw [continued_eq h1.1 h1.2.1 h1.2.2 h2]
  simp

theorem eventually_expMul_ne {c γ δ : ℂ} (hc : c ≠ 0) (hγ : γ ≠ 0) (z₀ u : ℂ) :
    ∀ᶠ z in 𝓝[≠] z₀, expMul c (-(z - u)) * γ - δ ≠ 0 := by
  have h1 : HasDerivAt (fun z : ℂ => -(z - u) * (2 * Real.pi * I * c)) (-1 * (2 * Real.pi * I * c)) z₀ :=
    (((hasDerivAt_id z₀).sub_const u).neg).mul_const _
  have h2 := (h1.cexp.mul_const γ).eventually_ne (c := δ)
    (mul_ne_zero (mul_ne_zero (exp_ne_zero _) (mul_ne_zero (by norm_num) (mul_ne_zero two_pi_I_ne_zero hc))) hγ)
  exact h2.mono fun z h => sub_ne_zero.2 h

/-- **Meromorphy in `z`** at every point, off resonance. -/
theorem meromorphicAt_continued {b : ℂ} {A B : ι → ℂ} (hb : 0 < b.re) (h : ∀ N, Apart b A B N) (z₀ : ℂ) :
    MeromorphicAt (fun z => continued b z A B) z₀ := by
  have hbn := ne_zero_of_re_pos hb
  obtain ⟨M, hM⟩ := eventually_level (b := fun _ => b) (z := fun z => z) (A := fun i _ => A i) (B := fun i _ => B i)
    (y₀ := z₀) hb continuousAt_const continuousAt_id (fun _ => continuousAt_const) fun _ => continuousAt_const
  set K := (Fintype.card ι + 1) * ((Fintype.card ι + 2) * M) + 1 with hK
  have hKe : K = Fintype.card ι * ((Fintype.card ι + 2) * M) + (Fintype.card ι + 2) * M + 1 := by rw [hK, Nat.succ_mul]
  have hz' : ∀ k : ℕ, AnalyticAt ℂ (fun z : ℂ => z - k * b⁻¹) z₀ := fun k => by fun_prop
  have cst : ∀ {c : ℂ}, AnalyticAt ℂ (fun _ : ℂ => c) z₀ := analyticAt_const
  have key := descend_induction (fun f => MeromorphicAt f z₀) (b := fun _ => b) (z := fun z => z) (A := fun i _ => A i)
    (B := fun i _ => B i) (y₀ := z₀) (K := K)
    (fun F hF => by simpa using SeparatedContour.meromorphicAt_sum Finset.univ (fun _ => 1) fun l _ => hF l)
    (fun F G hF hG => hF.mul hG)
    (fun l k hk N hN j => (analyticAt_numerator (A := fun i _ => A i) (B := fun i _ => B i) hbn cst (hz' k)
      (fun _ => cst) (fun _ => cst) l N j).meromorphicAt.div (analyticAt_denominator (A := fun i _ => A i)
        (B := fun i _ => B i) hbn cst (hz' k) (fun _ => cst) (fun _ => cst) N j).meromorphicAt)
    (fun k N hN a1 a2 => by
      have := analyticAt_stateIntegral (b := fun _ => b) (z := fun y => y.1 - k * b⁻¹) (A := fun i _ => raise b A N i)
        (B := fun i _ => B i) (y₀ := (z₀, 0, 0)) hb analyticAt_const (analyticAt_fst.sub analyticAt_const) (fun _ => analyticAt_const)
        (fun _ => analyticAt_const) a1 a2 (h N).disjoint
      exact (AnalyticAt.comp (g := fun y : ℂ × ℂ × ℂ => stateIntegral b (y.1 - k * b⁻¹) (raise b A N) B)
        (f := fun z : ℂ => (z, (0 : ℂ), (0 : ℂ))) this (by fun_prop)).meromorphicAt) hb
    (m := (Fintype.card ι + 2) * M) (k := 0) (N := 0) 0 (by omega) (by omega)
    (by
      have := reach_base hb (r := Fintype.card ι) (d := ∑ j, B j - ∑ i, A i) M (N := 0) hM.self_of_nhds.2.1 (by simpa using hM.self_of_nhds.2.2)
      simpa using this)
  refine key.congr ?_
  have hv : (cycle b B).coeff (Fintype.card ι) ≠ 0 := by
    rw [cycle, linProd_coeff_card]
    exact Finset.prod_ne_zero_iff.2 fun i _ => neg_ne_zero.2 (exp_ne_zero _)
  have hclear : ∀ᶠ z in 𝓝[≠] z₀, ∀ k ∈ Finset.range (K + 1), ∀ N ∈ Finset.range (K + 1),
      denominator b A B (z - k * b⁻¹, N, 0) ≠ 0 ∧ denominator b A B (z - k * b⁻¹, N, 1) ≠ 0 := by
    refine (Finset.eventually_all _).2 fun k _ => (Finset.eventually_all _).2 fun N _ => ?_
    filter_upwards [eventually_expMul_ne (γ := 1) (δ := 1) (inv_ne_zero hbn) one_ne_zero z₀ (k * b⁻¹),
      eventually_expMul_ne (γ := (cycle b B).coeff (Fintype.card ι))
        (δ := (cycle b (raise b A N)).coeff (Fintype.card ι)) (inv_ne_zero hbn) hv z₀ (k * b⁻¹)] with z h1 h2
    refine ⟨fun h => h1 ?_, by simpa [denominator] using h2⟩
    simp only [denominator, if_true] at h
    linear_combination -h
  filter_upwards [hM.filter_mono nhdsWithin_le_nhds, hclear] with z h1 h2
  rw [continued_eq h1.1 h1.2.1 h1.2.2 fun k hk N hN => ⟨(h2 k (Finset.mem_range.2 (Nat.lt_succ_of_le hk)) N
    (Finset.mem_range.2 (Nat.lt_succ_of_le hN))).1, (h2 k (Finset.mem_range.2 (Nat.lt_succ_of_le hk)) N
    (Finset.mem_range.2 (Nat.lt_succ_of_le hN))).2, h N⟩]
  simp

end Complex.Faddeev
