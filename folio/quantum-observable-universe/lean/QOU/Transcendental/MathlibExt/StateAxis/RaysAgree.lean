import Mathlib.Analysis.Complex.CauchyIntegral

/-!
# Limits on the two sides of a quadrant

One step towards the state integral with `φ_b^{A+D}` for `b²` on the imaginary axis.

Archimedean step: T3 rays_agree
-/

set_option autoImplicit false

namespace Complex.StateAxis

open MeasureTheory Filter Topology Set

/-- **A bounded holomorphic function on a quadrant has the same limit at `0` along both sides.** By Cauchy's theorem for `g(e^ζ)` on a long
rectangle: the difference of the integrals over the long sides stays bounded, but it grows like the length times the difference of the limits. -/
theorem rays_agree {g : ℂ → ℂ} {r C : ℝ} {A B : ℂ} (r0 : 0 < r)
    (dg : ∀ σ : ℂ, σ ≠ 0 → 0 ≤ σ.re → 0 ≤ σ.im → ‖σ‖ ≤ r → DifferentiableAt ℂ g σ ∧ ‖g σ‖ ≤ C)
    (hA : Tendsto (fun t : ℝ => g t) (𝓝[>] 0) (𝓝 A)) (hB : Tendsto (fun t : ℝ => g (t * I)) (𝓝[>] 0) (𝓝 B)) : A = B := by
  by_contra hne
  have pi := Real.pi_pos
  obtain ⟨d, hd⟩ : ∃ d, d = ‖A - B‖ := ⟨_, rfl⟩
  have d0 : 0 < d := by rw [hd]; exact norm_pos_iff.2 (sub_ne_zero.2 hne)
  have ev : ∀ᶠ t : ℝ in 𝓝[>] 0, dist (g t) A < d / 4 ∧ dist (g (t * I)) B < d / 4 :=
    (Metric.tendsto_nhds.1 hA _ (by positivity)).and (Metric.tendsto_nhds.1 hB _ (by positivity))
  obtain ⟨t₀, t0, ht⟩ := mem_nhdsGT_iff_exists_Ioc_subset.1 ev
  have t0 : 0 < t₀ := t0
  obtain ⟨a, ha⟩ : ∃ a, a = Real.log (min t₀ r) := ⟨_, rfl⟩
  have ea : Real.exp a = min t₀ r := by rw [ha, Real.exp_log (lt_min t0 r0)]
  have xa : ∀ x : ℝ, x ≤ a → Real.exp x ≤ t₀ ∧ Real.exp x ≤ r := fun x hx => by
    have := (Real.exp_le_exp.2 hx).trans_eq ea
    exact ⟨this.trans (min_le_left _ _), this.trans (min_le_right _ _)⟩
  -- the points of the strip
  have pt : ∀ ζ : ℂ, ζ.re ≤ a → 0 ≤ ζ.im → ζ.im ≤ Real.pi / 2 → DifferentiableAt ℂ g (exp ζ) ∧ ‖g (exp ζ)‖ ≤ C := fun ζ h1 h2 h3 => by
    refine dg _ (exp_ne_zero _) ?_ ?_ (by rw [norm_exp]; exact (xa _ h1).2)
    · rw [exp_re]; exact mul_nonneg (Real.exp_pos _).le (Real.cos_nonneg_of_neg_pi_div_two_le_of_le (by linarith) h3)
    · rw [exp_im]; exact mul_nonneg (Real.exp_pos _).le (Real.sin_nonneg_of_nonneg_of_le_pi h2 (by linarith))
  have key : ∀ L : ℝ, 0 < L → L * (d / 2) ≤ C * Real.pi := fun L hL => by
    have dG : DifferentiableOn ℂ (fun ζ => g (exp ζ)) (uIcc (a - L) a ×ℂ uIcc 0 (Real.pi / 2)) := fun ζ hζ => by
      rw [mem_reProdIm, uIcc_of_le (by linarith), uIcc_of_le (by positivity)] at hζ
      exact ((pt ζ hζ.1.2 hζ.2.1 hζ.2.2).1.comp ζ differentiableAt_exp).differentiableWithinAt
    have c := integral_boundary_rect_eq_zero_of_differentiableOn (fun ζ => g (exp ζ)) ((a - L : ℝ) : ℂ) (a + (Real.pi / 2 : ℝ) * I)
      (by simpa using dG)
    simp only [ofReal_re, ofReal_im, add_re, add_im, mul_re, mul_im, I_re, I_im, mul_zero, mul_one, zero_mul, sub_zero, add_zero,
      zero_add, ofReal_zero] at c
    obtain ⟨X, hX⟩ : ∃ X, X = ∫ x in (a - L)..a, g (exp x) := ⟨_, rfl⟩
    obtain ⟨Y, hY⟩ : ∃ Y, Y = ∫ x in (a - L)..a, g (exp (x + (Real.pi / 2 : ℝ) * I)) := ⟨_, rfl⟩
    obtain ⟨U, hU⟩ : ∃ U, U = ∫ y in (0 : ℝ)..(Real.pi / 2), g (exp (a + y * I)) := ⟨_, rfl⟩
    obtain ⟨V, hV⟩ : ∃ V, V = ∫ y in (0 : ℝ)..(Real.pi / 2), g (exp ((a - L : ℝ) + y * I)) := ⟨_, rfl⟩
    rw [← hX, ← hY, ← hU, ← hV, smul_eq_mul, smul_eq_mul] at c
    have side : ∀ x : ℝ, x ≤ a → ‖∫ y in (0 : ℝ)..(Real.pi / 2), g (exp (x + y * I))‖ ≤ C * (Real.pi / 2) := fun x hx => by
      have := intervalIntegral.norm_integral_le_of_norm_le_const (a := 0) (b := Real.pi / 2) (f := fun y : ℝ => g (exp (x + y * I))) (C := C)
        fun y hy => by
          rw [uIoc_of_le (by positivity)] at hy
          exact (pt (x + y * I) (by simpa using hx) (by simpa using hy.1.le) (by simpa using hy.2)).2
      rwa [sub_zero, abs_of_pos (by positivity)] at this
    have u := side a le_rfl
    have v := side (a - L) (by linarith)
    rw [← hU] at u
    rw [← hV] at v
    have xy : ‖X - Y‖ ≤ C * Real.pi := by
      rw [show X - Y = I * V - I * U by linear_combination c]
      refine (norm_sub_le _ _).trans ?_
      rw [norm_mul, norm_mul, norm_I]; linarith
    -- the long sides
    have top : ∀ x : ℝ, exp (x + (Real.pi / 2 : ℝ) * I) = (Real.exp x : ℂ) * I := fun x => by
      rw [exp_add, ofReal_exp]; congr 1; push_cast; exact exp_pi_div_two_mul_I
    have co : ∀ y ∈ Icc 0 (Real.pi / 2), ContinuousOn (fun x : ℝ => g (exp (x + y * I))) (uIcc (a - L) a) := fun y hy x hx => by
      rw [uIcc_of_le (by linarith)] at hx
      have := ((pt (x + y * I) (by simpa using hx.2) (by simpa using hy.1) (by simpa using hy.2)).1.continuousAt)
      exact (ContinuousAt.comp (f := fun x : ℝ => exp (x + y * I)) (x := x) this (by fun_prop)).continuousWithinAt
    have c1 := co 0 ⟨le_rfl, by positivity⟩
    have c2 := co (Real.pi / 2) ⟨by positivity, le_rfl⟩
    simp only [ofReal_zero, zero_mul, add_zero] at c1
    have near : ‖∫ x in (a - L)..a, (g (exp x) - g (exp (x + (Real.pi / 2 : ℝ) * I)) - (A - B))‖ ≤ d / 2 * L := by
      have := intervalIntegral.norm_integral_le_of_norm_le_const (a := a - L) (b := a)
        (f := fun x : ℝ => g (exp x) - g (exp (x + (Real.pi / 2 : ℝ) * I)) - (A - B)) (C := d / 2) fun x hx => by
          rw [uIoc_of_le (by linarith)] at hx
          have k := ht ⟨Real.exp_pos x, (xa x hx.2).1⟩
          have k1 := k.1.le
          have k2 := k.2.le
          rw [dist_eq_norm, ofReal_exp] at k1
          rw [dist_eq_norm] at k2
          beta_reduce
          rw [top, show g (exp x) - g ((Real.exp x : ℂ) * I) - (A - B) = (g (exp x) - A) - (g ((Real.exp x : ℂ) * I) - B) by ring]
          exact (norm_sub_le _ _).trans (by linarith)
      rwa [show a - (a - L) = L by ring, abs_of_pos hL] at this
    rw [intervalIntegral.integral_sub (c1.intervalIntegrable.sub c2.intervalIntegrable) intervalIntegrable_const,
      intervalIntegral.integral_sub c1.intervalIntegrable c2.intervalIntegrable, ← hX, ← hY, intervalIntegral.integral_const,
      show a - (a - L) = L by ring, real_smul] at near
    have n : ‖(L : ℂ) * (A - B)‖ = L * d := by rw [norm_mul, norm_real, Real.norm_of_nonneg hL.le, hd]
    have := norm_sub_norm_le ((L : ℂ) * (A - B)) (X - Y)
    rw [n, norm_sub_rev ((L : ℂ) * (A - B))] at this
    linarith
  have C0 : 0 ≤ C := (norm_nonneg _).trans (pt a (by simp) (by simp) (by simp; positivity)).2
  have := key (2 / d * (C * Real.pi + 1)) (by positivity)
  rw [show 2 / d * (C * Real.pi + 1) * (d / 2) = C * Real.pi + 1 by field_simp] at this
  linarith

end Complex.StateAxis
