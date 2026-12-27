/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.MathlibExt.LaplaceCubic.AbsLaplaceCubicLe
import QOU.Transcendental.MathlibExt.LaplaceCubic.AbsRiemannSumSubIntegralLe

/-!
# Laplace's method for a lattice sum, with a cubic remainder

Let `f` have a continuous derivative `f′` on `[−a, a]` (`a > 0`), and let `κ > 0`, `C, L ≥ 0` with,
for `|x| ≤ a`,

  `|f(x) − κx²/2| ≤ C|x|³`,   `f(x) ≥ κx²/4`,   `|f′(x)| ≤ L|x|`.

Take a lattice step `h > 0` with `n·h = 2a`. Then for every `N > 0`

  `|√N · h·Σ_{k<n} e^{−N f(−a+kh)} − √(2π/κ)| ≤ (16C/κ² + 4/(κa))/√N + √N·h·4L/κ`.

The first term is the integral form (`abs_laplace_cubic_le`). The second is the Riemann-sum step
(`abs_riemann_sum_sub_integral_le`): `∫|g′| ≤ N L ∫|x| e^{−Nκx²/4} ≤ 4L/κ` for `g = e^{−Nf}`,
independent of `N`. For the saddle sums the step is `h = π/N` (`θ_k = kπ/N`), so the second
term is `4πL/(κ√N)` and the whole error is `O(1/√N)`.

Archimedean step: T3 abs_lattice_laplace_cubic_le
-/

namespace MathlibExt

open Real MeasureTheory Set intervalIntegral

theorem abs_lattice_laplace_cubic_le {f f' : ℝ → ℝ} {a κ C L N h : ℝ} {n : ℕ} (ha : 0 < a)
    (hκ : 0 < κ) (hC : 0 ≤ C) (hL : 0 ≤ L) (hN : 0 < N) (hh : 0 < h) (hnh : (n : ℝ) * h = 2 * a)
    (hd : ∀ x ∈ Icc (-a) a, HasDerivAt f (f' x) x) (hf' : ContinuousOn f' (Icc (-a) a))
    (hcub : ∀ x ∈ Icc (-a) a, |f x - κ * x ^ 2 / 2| ≤ C * |x| ^ 3)
    (hlow : ∀ x ∈ Icc (-a) a, κ * x ^ 2 / 4 ≤ f x)
    (hder : ∀ x ∈ Icc (-a) a, |f' x| ≤ L * |x|) :
    |Real.sqrt N * (h * ∑ k ∈ Finset.range n, Real.exp (-(N * f (-a + k * h))))
        - Real.sqrt (2 * π / κ)|
      ≤ (16 * C / κ ^ 2 + 4 / (κ * a)) / Real.sqrt N + Real.sqrt N * h * (4 * L / κ) := by
  have haa : -a ≤ a := by linarith
  have hend : -a + n * h = a := by rw [hnh]; ring
  have hfc : ContinuousOn f (Icc (-a) a) := fun x hx => (hd x hx).continuousAt.continuousWithinAt
  set c : ℝ := N * κ / 4 with hcdef
  have hc0 : 0 < c := by positivity
  set g' : ℝ → ℝ := fun x => Real.exp (-(N * f x)) * (-(N * f' x)) with hg'
  have hgd : ∀ x ∈ Icc (-a) (-a + n * h),
      HasDerivAt (fun x => Real.exp (-(N * f x))) (g' x) x := by
    intro x hx; rw [hend] at hx
    exact (((hd x hx).const_mul N).neg).exp
  have hg'c : ContinuousOn g' (Icc (-a) (-a + n * h)) := by
    rw [hend]
    exact ((hfc.const_smul N).neg.rexp).mul ((hf'.const_smul N).neg)
  have hR := abs_riemann_sum_sub_integral_le hh n hgd hg'c
  rw [hend] at hR
  -- `∫ |g′| ≤ 4L/κ`
  have hpt : ∀ x ∈ Icc (-a) a, |g' x| ≤ N * L * (|x| * Real.exp (-c * x ^ 2)) := by
    intro x hx
    have he : Real.exp (-(N * f x)) ≤ Real.exp (-c * x ^ 2) := by
      apply Real.exp_le_exp.mpr
      have := mul_le_mul_of_nonneg_left (hlow x hx) hN.le
      rw [hcdef]; nlinarith
    simp only [hg', abs_mul, abs_neg, abs_of_pos (Real.exp_pos _), abs_of_pos hN]
    calc Real.exp (-(N * f x)) * (N * |f' x|) ≤ Real.exp (-c * x ^ 2) * (N * (L * |x|)) :=
          mul_le_mul he (mul_le_mul_of_nonneg_left (hder x hx) hN.le) (by positivity)
            (Real.exp_pos _).le
      _ = _ := by ring
  have hHc : Continuous fun x : ℝ => |x| * Real.exp (-c * x ^ 2) := by fun_prop
  have hint : ∫ x in (-a)..a, |g' x| ≤ N * L * ∫ x in (-a)..a, |x| * Real.exp (-c * x ^ 2) := by
    rw [← intervalIntegral.integral_const_mul]
    apply intervalIntegral.integral_mono_on haa
    · exact ((hend ▸ hg'c).abs).intervalIntegrable_of_Icc haa
    · exact (hHc.const_smul (N * L)).intervalIntegrable _ _
    · intro x hx; simpa [mul_assoc] using hpt x hx
  have hmom : ∫ x in (-a)..a, |x| * Real.exp (-c * x ^ 2) ≤ 1 / c := by
    rw [← intervalIntegral.integral_add_adjacent_intervals (b := 0) (hHc.intervalIntegrable _ _)
      (hHc.intervalIntegrable _ _)]
    have hneg : ∫ x in (-a)..0, |x| * Real.exp (-c * x ^ 2)
        = ∫ x in (0:ℝ)..a, |x| * Real.exp (-c * x ^ 2) := by
      have := intervalIntegral.integral_comp_neg (a := (0:ℝ)) (b := a)
        (fun x => |x| * Real.exp (-c * x ^ 2))
      simp only [abs_neg, neg_sq, neg_zero] at this
      exact this.symm
    have hhalf : ∫ x in (0:ℝ)..a, |x| * Real.exp (-c * x ^ 2)
        = ∫ x in (0:ℝ)..a, x * Real.exp (-c * x ^ 2) := by
      apply intervalIntegral.integral_congr
      intro x hx
      rw [uIcc_of_le ha.le] at hx
      simp only [abs_of_nonneg hx.1]
    rw [hneg, hhalf, integral_mul_exp_neg_mul_sq hc0.ne']
    have hE : 0 < Real.exp (-c * a ^ 2) := Real.exp_pos _
    have : -(Real.exp (-c * a ^ 2) - Real.exp (-c * 0 ^ 2)) / (2 * c)
        = (1 - Real.exp (-c * a ^ 2)) / (2 * c) := by
      rw [show (0:ℝ) ^ 2 = 0 by ring, mul_zero, Real.exp_zero]; ring
    rw [this, show 1 / c = 2 * (1 / (2 * c)) by field_simp]
    have : (1 - Real.exp (-c * a ^ 2)) / (2 * c) ≤ 1 / (2 * c) := by
      apply div_le_div_of_nonneg_right _ (by positivity); linarith
    linarith
  have hgv : ∫ x in (-a)..a, |g' x| ≤ 4 * L / κ := by
    calc _ ≤ N * L * ∫ x in (-a)..a, |x| * Real.exp (-c * x ^ 2) := hint
      _ ≤ N * L * (1 / c) := mul_le_mul_of_nonneg_left hmom (by positivity)
      _ = 4 * L / κ := by rw [hcdef]; field_simp
  -- combine
  have hI := abs_laplace_cubic_le ha hκ hC hN hfc hcub hlow
  have hsN : 0 < Real.sqrt N := Real.sqrt_pos.mpr hN
  set S := h * ∑ k ∈ Finset.range n, Real.exp (-(N * f (-a + k * h))) with hS
  set J := ∫ x in (-a)..a, Real.exp (-(N * f x)) with hJ
  have hR' : |S - J| ≤ h * (4 * L / κ) :=
    hR.trans (mul_le_mul_of_nonneg_left hgv hh.le)
  calc |Real.sqrt N * S - Real.sqrt (2 * π / κ)|
      ≤ |Real.sqrt N * S - Real.sqrt N * J| + |Real.sqrt N * J - Real.sqrt (2 * π / κ)| :=
        abs_sub_le _ _ _
    _ = Real.sqrt N * |S - J| + |Real.sqrt N * J - Real.sqrt (2 * π / κ)| := by
        rw [← mul_sub, abs_mul, abs_of_pos hsN]
    _ ≤ Real.sqrt N * (h * (4 * L / κ)) + (16 * C / κ ^ 2 + 4 / (κ * a)) / Real.sqrt N :=
        add_le_add (mul_le_mul_of_nonneg_left hR' hsN.le) hI
    _ = _ := by ring

end MathlibExt
