import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.Edges.JonesSubIntegral

/-!
# The leading term: `integral_limit`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `integral_limit`
-/

set_option autoImplicit false

open Complex Filter Topology Set
open MathlibExt.FigureEightGrowth
open QOU.BraidKnot.HabiroNewtonLadder (coloredJones41)

namespace MathlibExt.MurakamiYokota

/-- The constant in the leading term of the colored Jones polynomial. -/
noncomputable def leadC (u : ℂ) : ℂ := I / xiC u * (exp (-(u / 2)) / (1 - exp (-u)) *
  (2 * Real.pi / (expoDD u (saddle u) / xiC u)) ^ (1 / 2 : ℂ))

/-- **The leading term of the integral through the saddle point.** -/
theorem integral_limit {u : ℂ} {δ : ℝ} (hδ : 0 < δ) (hd : SmallData u δ) :
    Tendsto (fun N : ℕ => (√N : ℂ) * (exp (-(N * (expoC u (saddle u) / xiC u))) *
      ∫ y in (3 : ℝ)..(xiC u).im, kernelC u N ((saddle u).re + y * I))) atTop
      (𝓝 (exp (-(u / 2)) / (1 - exp (-u)) *
        (2 * Real.pi / (expoDD u (saddle u) / xiC u)) ^ (1 / 2 : ℂ))) := by
  have hpi1 := Real.pi_gt_d2
  have hpi2 := Real.pi_lt_d2
  norm_num at hpi1 hpi2
  have ha := hd.pos
  have hu1 : ‖u‖ ≤ 1 := hd.small.trans (by norm_num)
  obtain ⟨t1, t2, t5, t6, t3, t4⟩ := xiC_facts hd.small
  norm_num at t1 t2
  obtain ⟨x1, x2⟩ := abs_le.1 hd.re_le
  obtain ⟨m1, m2⟩ := abs_le.1 hd.im_mem
  obtain ⟨C, hC, hr⟩ := interpC_half_eq ha (ρ := u.re / 2) (by linarith)
  obtain ⟨K, d, -, -, hJ⟩ := jones_sub_integral hδ hd
  set x₀ := (saddle u).re
  set y₀ := (saddle u).im
  set θ := (xiC u).im
  set c₀ := exp (-(u / 2)) / (1 - exp (-u))
  set g : ℝ → ℂ := fun y => expoC u (x₀ + y * I) / xiC u with hg
  have hw0 : (x₀ : ℂ) + y₀ * I = saddle u := Complex.re_add_im _
  have hgy : g y₀ = expoC u (saddle u) / xiC u := by rw [hg]; dsimp only; rw [hw0]
  have hrw : ∀ x y : ℝ, ((x : ℂ) + y * I).re = x ∧ ((x : ℂ) + y * I).im = y := fun x y => by simp
  have hexp : Tendsto (fun N : ℕ => Real.exp (-(u.re / 41 * N))) atTop (𝓝 0) :=
    Real.tendsto_exp_neg_atTop_nhds_zero.comp ((tendsto_natCast_atTop_atTop
      (R := ℝ)).const_mul_atTop (by positivity : 0 < u.re / 41))
  have hhalf : ∀ᶠ N : ℕ in atTop, Real.exp (-(u.re / 41 * N)) < 1 / 2 :=
    hexp.eventually (gt_mem_nhds (by norm_num))
  set F : ℕ → ℝ → ℂ := fun N y => exp (-(N * g y)) * kernelC u N (x₀ + y * I) with hF
  have hx1 : |x₀| ≤ u.re / 2 := abs_le.2 ⟨by linarith, by linarith⟩
  have hFeq : ∀ N : ℕ, 0 < N → ∀ y : ℝ, ∃ r : ℂ, ‖r‖ ≤ C ∧ ‖r‖ ≤ C / N ∧ F N y =
      exp r * c₀ * (1 + exp (2 * Real.pi * I * (x₀ + y * I) / (xiC u / N)))⁻¹ := fun N hN y => by
    obtain ⟨r, r1, r2, r3⟩ := hr N hN (x₀ + y * I) (by rw [(hrw x₀ y).1]; linarith)
      (by rw [(hrw x₀ y).1]; linarith)
    refine ⟨r, r1, r2 (by rw [(hrw x₀ y).1]; exact hx1), ?_⟩
    rw [hF]; dsimp only
    unfold kernelC
    have e : expoC u (x₀ + y * I) / (xiC u / N) = N * g y := by
      rw [hg]; dsimp only; rw [div_div_eq_mul_div]; ring
    rw [r3, e, Complex.exp_add, Complex.exp_neg]
    have := exp_ne_zero (N * g y)
    field_simp
  have hinv : ∀ᶠ N : ℕ in atTop, ∀ y : ℝ, 2 ≤ y →
      ‖(1 + exp (2 * Real.pi * I * (x₀ + y * I) / (xiC u / N)))⁻¹‖ ≤ 2 := by
    filter_upwards [hhalf, eventually_gt_atTop 0] with N h1 hN y hy
    have h2 := (kernelC_left hd hN hy).trans h1.le
    have h3 := norm_sub_norm_le (1 : ℂ) (-exp (2 * Real.pi * I * (x₀ + y * I) / (xiC u / N)))
    rw [norm_one, norm_neg, sub_neg_eq_add] at h3
    rw [norm_inv]
    refine (inv_anti₀ (by norm_num : (0 : ℝ) < 1 / 2) (by linarith)).trans (by norm_num)
  have hs : ∀ t : ℝ, Tendsto (fun N : ℕ => y₀ + t / √(N : ℝ)) atTop (𝓝 y₀) := fun t => by
    have : Tendsto (fun N : ℕ => t / √(N : ℝ)) atTop (𝓝 0) :=
      tendsto_const_nhds.div_atTop ((tendsto_atTop_atTop.2 fun b => ⟨b ^ 2, fun x hx =>
        (le_abs_self b).trans (Real.abs_le_sqrt hx)⟩ : Tendsto Real.sqrt atTop atTop).comp
          tendsto_natCast_atTop_atTop)
    simpa using this.const_add y₀
  have hgc : ContinuousOn g (Icc 3 θ) := by
    refine ContinuousOn.div_const ?_ _
    refine continuousOn_expoC.comp (f := fun y : ℝ => (u, (x₀ : ℂ) + y * I)) (by fun_prop) ?_
    intro y _
    refine ⟨hu1, ?_⟩
    dsimp only
    rw [(hrw x₀ y).1]; linarith
  have key := laplace_complex_phase (g := g) (a := 3) (b := θ) (y₀ := y₀) (c := δ)
    (K := Real.exp C * ‖c₀‖ * 2) (κ := expoDD u (saddle u) / xiC u) (A := c₀) (F := F)
    (by linarith) ⟨by linarith, by linarith⟩ hδ hd.second_pos hgc
    (fun y hy => by
      have h := hd.quad y (by linarith [hy.1]) (by linarith [hy.2])
      rw [hgy, Complex.sub_re]
      unfold rateC at h
      simp only [hg]
      linarith)
    (by simpa only [hg, hw0] using hd.second)
    (by
      filter_upwards [hJ] with N hN y hy
      have h1 := (hN.1 y ⟨by linarith [hy.1], hy.2⟩).continuousWithinAt (s := Icc 3 θ)
      exact ((Complex.continuous_exp.continuousAt.comp_continuousWithinAt
        (((hgc y hy).const_mul (N : ℂ)).neg))).mul h1)
    (by
      filter_upwards [hinv, eventually_gt_atTop 0] with N h1 hN y hy
      obtain ⟨r, r1, -, r3⟩ := hFeq N hN y
      rw [r3, norm_mul, norm_mul, norm_exp]
      have := Real.exp_le_exp.2 ((re_le_norm r).trans r1)
      have := h1 y (by linarith [hy.1])
      gcongr)
    (fun t => by
      choose! r r1 r2 r3 using fun N : ℕ => fun hN : 0 < N => hFeq N hN (y₀ + t / √N)
      have l1 : Tendsto r atTop (𝓝 0) := by
        refine squeeze_zero_norm' ?_ (tendsto_const_nhds.div_atTop
          (tendsto_natCast_atTop_atTop (R := ℝ)) : Tendsto (fun N : ℕ => C / (N : ℝ)) atTop (𝓝 0))
        filter_upwards [eventually_gt_atTop 0] with N hN using r2 N hN
      have l2 : Tendsto (fun N : ℕ => exp (2 * Real.pi * I *
          (x₀ + ((y₀ + t / √N : ℝ) : ℂ) * I) / (xiC u / N))) atTop (𝓝 0) := by
        refine squeeze_zero_norm' ?_ hexp
        filter_upwards [eventually_gt_atTop 0, (hs t).eventually
          (lt_mem_nhds (by linarith : 2 < y₀))] with N hN h2 using kernelC_left hd hN h2.le
      have l3 := (((Complex.continuous_exp.tendsto 0).comp l1).mul_const c₀).mul
        ((l2.const_add 1).inv₀ (by norm_num))
      rw [Complex.exp_zero, one_mul, add_zero, inv_one, mul_one] at l3
      refine l3.congr' ?_
      filter_upwards [eventually_gt_atTop 0] with N hN
      rw [r3 N hN]; rfl)
  refine key.congr fun N => ?_
  rw [← hgy]
  refine congrArg (HMul.hMul (√N : ℂ)) ?_
  rw [← intervalIntegral.integral_const_mul]
  refine intervalIntegral.integral_congr fun y _ => ?_
  simp only [hF]
  rw [← mul_assoc, ← Complex.exp_add]
  congr 2; ring

end MathlibExt.MurakamiYokota
