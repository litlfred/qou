/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevContour.RecipTail

/-!
# The integrand decays exponentially along vertical lines

It decays upwards when `Re z < 0` and downwards when `Re (Σ B - Σ A) < Re z`.

Archimedean step: T3 `integrand_tail`
-/

set_option autoImplicit false

open Set Filter Topology

namespace Complex.Faddeev

variable {ι α : Type*} [Fintype ι]

/-- The exponents of the Gaussians: linear in `w`. -/
theorem prod_gauss_div (b w : ℂ) (A B : ι → ℂ) : (∏ j, gauss b (w + B j)) =
    (∏ i, gauss b (w + A i)) * (exp (2 * Real.pi * I * ((∑ j, B j - ∑ i, A i) * w)) *
      exp (Real.pi * I * (∑ j, (B j ^ 2 - (b + b⁻¹) * B j) - ∑ i, (A i ^ 2 - (b + b⁻¹) * A i)))) := by
  unfold gauss
  rw [← exp_sum, ← exp_sum, ← exp_add, ← exp_add]
  congr 1
  rw [← sub_eq_iff_eq_add', ← Finset.sum_sub_distrib, ← Finset.sum_sub_distrib, ← Finset.sum_sub_distrib,
    Finset.sum_mul, Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl fun j _ => by ring

theorem norm_exp_two_pi_I_mul (x : ℂ) : ‖exp (2 * Real.pi * I * x)‖ = Real.exp (-(2 * Real.pi * x.im)) := by
  rw [norm_exp, show 2 * Real.pi * I * x = ((2 * Real.pi : ℝ) : ℂ) * (x * I) by push_cast; ring, re_ofReal_mul, mul_I_re]
  congr 1; ring

theorem combine_bounds {u v c₁ c₂ g s k k₀ x y R : ℝ} (hu : u ≤ c₁ * (g * (s * k))) (hv : v * g ≤ c₂) (hk : k ≤ k₀)
    (hx : s * x = y) (hy : y ≤ R) (h1 : 0 ≤ c₁) (hv0 : 0 ≤ v) (hs : 0 ≤ s) (hk0 : 0 ≤ k) (hx0 : 0 ≤ x) (h2 : 0 ≤ c₂) :
    u * v * x ≤ c₁ * c₂ * k₀ * R := by
  have hy0 : 0 ≤ y := hx ▸ mul_nonneg hs hx0
  calc u * v * x ≤ c₁ * (g * (s * k)) * v * x := by gcongr
    _ = c₁ * (v * g) * k * y := by rw [← hx]; ring
    _ ≤ c₁ * c₂ * k₀ * R := by have := hk0.trans hk; gcongr

/-- **Exponential decay of the integrand** on a vertical strip, uniformly for parameters near their limits. -/
theorem integrand_tail {l : Filter α} {b z : α → ℂ} {A B : α → ι → ℂ} {b₀ z₀ : ℂ} {A₀ B₀ : ι → ℂ} (hb0 : 0 < b₀.re)
    (hb : Tendsto b l (𝓝 b₀)) (hz : Tendsto z l (𝓝 z₀)) (hA : Tendsto A l (𝓝 A₀)) (hB : Tendsto B l (𝓝 B₀))
    (h0 : z₀.re < 0) (h1 : (∑ j, B₀ j - ∑ i, A₀ i).re < z₀.re) (x₀ x₁ : ℝ) :
    ∃ C > 0, ∃ δ > 0, ∃ Y : ℝ, ∀ᶠ y in l, ∀ w : ℂ, x₀ ≤ w.re → w.re ≤ x₁ → Y ≤ |w.im| →
      ‖integrand (b y) (z y) (A y) (B y) w‖ ≤ C * Real.exp (-(δ * |w.im|)) := by
  have hA' := tendsto_pi_nhds.1 hA
  have hB' := tendsto_pi_nhds.1 hB
  have hbn := ne_zero_of_re_pos hb0
  choose CB hCB YB hEB using fun j => extension_tail hb0 (x₀ + (B₀ j).re - 1) (x₁ + (B₀ j).re + 1)
  choose CA hCA YA hEA using fun j => recip_tail hb0 (x₀ + (A₀ j).re - 1) (x₁ + (A₀ j).re + 1)
  set d₀ := ∑ j, B₀ j - ∑ i, A₀ i with hd₀
  set K : α → ℂ := fun y => ∑ j, (B y j ^ 2 - (b y + (b y)⁻¹) * B y j) - ∑ i, (A y i ^ 2 - (b y + (b y)⁻¹) * A y i) with hK
  set K₀ : ℂ := ∑ j, (B₀ j ^ 2 - (b₀ + b₀⁻¹) * B₀ j) - ∑ i, (A₀ i ^ 2 - (b₀ + b₀⁻¹) * A₀ i)
  have hd : Tendsto (fun y => ∑ j, B y j - ∑ i, A y i) l (𝓝 d₀) :=
    (tendsto_finset_sum _ fun j _ => hB' j).sub (tendsto_finset_sum _ fun j _ => hA' j)
  have hKt : Tendsto K l (𝓝 K₀) := by
    have hQ : Tendsto (fun y => b y + (b y)⁻¹) l (𝓝 (b₀ + b₀⁻¹)) := hb.add (hb.inv₀ hbn)
    exact (tendsto_finset_sum _ fun j _ => ((hB' j).pow 2).sub (hQ.mul (hB' j))).sub
      (tendsto_finset_sum _ fun j _ => ((hA' j).pow 2).sub (hQ.mul (hA' j)))
  set M := |x₀| + |x₁|
  have hM : 0 ≤ M := by positivity
  -- `δ` and the bounds on the parameters
  set δ := min (-z₀.re) (z₀.re - d₀.re) / 2 with hδ
  have hδ0 : 0 < δ := by rw [hδ]; have := lt_min (by linarith : 0 < -z₀.re) (sub_pos.2 h1); linarith
  have e1 : ∀ᶠ y in l, (z y).re < -δ := ((continuous_re.tendsto _).comp hz).eventually (gt_mem_nhds (by
    have := min_le_left (-z₀.re) (z₀.re - d₀.re); show z₀.re < -δ; linarith))
  have e2 : ∀ᶠ y in l, δ < (z y - (∑ j, B y j - ∑ i, A y i)).re :=
    ((continuous_re.tendsto _).comp (hz.sub hd)).eventually (lt_mem_nhds (by
      have := min_le_right (-z₀.re) (z₀.re - d₀.re); show δ < (z₀ - d₀).re; rw [sub_re]; linarith))
  have e3 : ∀ᶠ y in l, |(z y).im| < |z₀.im| + 1 :=
    ((continuous_im.abs.tendsto _).comp hz).eventually (gt_mem_nhds (by simp))
  have e4 : ∀ᶠ y in l, |(z y - (∑ j, B y j - ∑ i, A y i)).im| < |(z₀ - d₀).im| + 1 :=
    ((continuous_im.abs.tendsto _).comp (hz.sub hd)).eventually (gt_mem_nhds (by simp))
  have e5 : ∀ᶠ y in l, ‖exp (Real.pi * I * K y)‖ < ‖exp (Real.pi * I * K₀)‖ + 1 :=
    ((by fun_prop : Continuous fun x : ℂ => ‖exp (Real.pi * I * x)‖).tendsto _ |>.comp hKt).eventually
      (gt_mem_nhds (lt_add_one _))
  have near : ∀ {X : α → ι → ℂ} {X₀ : ι → ℂ}, (∀ j, Tendsto (fun y => X y j) l (𝓝 (X₀ j))) →
      ∀ᶠ y in l, ∀ j, dist (X y j) (X₀ j) < 1 := fun h =>
    eventually_all.2 fun j => (h j).eventually (Metric.ball_mem_nhds _ one_pos)
  have e6 := near hA'
  have e7 := near hB'
  have e8 := eventually_all.2 fun j => hb.eventually (hEB j)
  have e9 := eventually_all.2 fun j => hb.eventually (hEA j)
  set P := (∏ j, CB j) * ∏ i, CA i with hP
  have hP0 : 0 < P := mul_pos (Finset.prod_pos fun j _ => hCB j) (Finset.prod_pos fun j _ => hCA j)
  set N := (|z₀.im| + 1) + (|(z₀ - d₀).im| + 1) with hN
  set Y := ∑ j, ((|YB j| + |(B₀ j).im| + 1) + (|YA j| + |(A₀ j).im| + 1)) + 1 with hY
  have hYj : ∀ j, (|YB j| + |(B₀ j).im| + 1) + (|YA j| + |(A₀ j).im| + 1) ≤ Y := fun j => by
    have := Finset.single_le_sum (f := fun j => (|YB j| + |(B₀ j).im| + 1) + (|YA j| + |(A₀ j).im| + 1))
      (fun j _ => by positivity) (Finset.mem_univ j)
    simp only at this; linarith
  have hY1 : 0 < Y := by
    have : 0 ≤ ∑ j, ((|YB j| + |(B₀ j).im| + 1) + (|YA j| + |(A₀ j).im| + 1)) :=
      Finset.sum_nonneg fun j _ => by positivity
    linarith
  refine ⟨P * (‖exp (Real.pi * I * K₀)‖ + 1) * Real.exp (2 * Real.pi * (M * N)) + P * Real.exp (2 * Real.pi * (M * N)),
    by positivity, 2 * Real.pi * δ, by positivity, Y, ?_⟩
  filter_upwards [e1, e2, e3, e4, e5, e6, e7, e8, e9] with y e1 e2 e3 e4 e5 e6 e7 e8 e9 w a1 a2 hw
  have hwr : |w.re| ≤ M := by
    have := neg_abs_le x₀; have := le_abs_self x₁; have := abs_nonneg x₀; have := abs_nonneg x₁
    rw [abs_le]; constructor <;> linarith
  -- the exponential factor
  have hexp : ∀ x : ℂ, |x.im| ≤ N → x.re * w.im ≤ -(δ * |w.im|) →
      Real.exp (2 * Real.pi * (x * w).im) ≤ Real.exp (2 * Real.pi * (M * N)) * Real.exp (-(2 * Real.pi * δ * |w.im|)) := by
    intro x h1 h2
    rw [← Real.exp_add, mul_im]
    refine Real.exp_le_exp.2 ?_
    have h3 : x.im * w.re ≤ N * M := (le_abs_self _).trans (by rw [abs_mul]; gcongr)
    have hpi := Real.pi_pos
    nlinarith
  have loc : ∀ {X X₀ : ℂ}, dist X X₀ < 1 → (x₀ + X₀.re - 1 ≤ (w + X).re ∧ (w + X).re ≤ x₁ + X₀.re + 1) ∧
      |X.im| ≤ |X₀.im| + 1 := by
    intro X X₀ h
    rw [dist_eq_norm] at h
    have r1 := abs_lt.1 ((abs_re_le_norm _).trans_lt h)
    have r2 := ((abs_im_le_norm _).trans_lt h)
    rw [sub_re] at r1
    rw [sub_im] at r2
    refine ⟨by rw [add_re]; constructor <;> linarith, ?_⟩
    have := abs_sub_abs_le_abs_sub X.im X₀.im
    linarith
  have hEw : ‖exp (-(2 * Real.pi * I * z y * w))‖ = Real.exp (2 * Real.pi * (z y * w).im) := by
    rw [show -(2 * Real.pi * I * z y * w) = 2 * Real.pi * I * (-(z y * w)) by ring, norm_exp_two_pi_I_mul, neg_im]
    congr 1; ring
  rw [integrand, norm_mul, norm_mul, norm_prod, norm_prod, hEw]
  rcases le_total 0 w.im with hs | hs
  · rw [abs_of_nonneg hs] at hw
    have b1 : ∏ j, ‖extension (b y) (w + B y j)‖ ≤ ∏ j, CB j := Finset.prod_le_prod (fun _ _ => norm_nonneg _) fun j _ => by
      obtain ⟨⟨p1, p2⟩, p3⟩ := loc (e7 j)
      refine (e8 j _ p1 p2).1 ?_
      have := hYj j; have := le_abs_self (YB j); have := neg_abs_le (B y j).im
      have := abs_nonneg (YA j); have := abs_nonneg (A₀ j).im
      rw [add_im]; linarith
    have b2 : ∏ j, ‖recip (b y) (w + A y j)‖ ≤ ∏ j, CA j := Finset.prod_le_prod (fun _ _ => norm_nonneg _) fun j _ => by
      obtain ⟨⟨p1, p2⟩, p3⟩ := loc (e6 j)
      refine (e9 j _ p1 p2).1 ?_
      have := hYj j; have := le_abs_self (YA j); have := neg_abs_le (A y j).im
      have := abs_nonneg (YB j); have := abs_nonneg (B₀ j).im
      rw [add_im]; linarith
    have b3 := hexp (z y) (by rw [hN]; have := abs_nonneg (z₀ - d₀).im; linarith) (by rw [abs_of_nonneg hs]; nlinarith)
    refine (mul_le_mul (mul_le_mul b1 b2 (Finset.prod_nonneg fun _ _ => norm_nonneg _) (Finset.prod_nonneg fun j _ => (hCB j).le))
      b3 (Real.exp_pos _).le hP0.le).trans ?_
    rw [← mul_assoc]
    exact mul_le_mul_of_nonneg_right (le_add_of_nonneg_left (mul_nonneg (mul_nonneg hP0.le
      (add_nonneg (norm_nonneg _) zero_le_one)) (Real.exp_pos _).le)) (Real.exp_pos _).le
  · rw [abs_of_nonpos hs] at hw
    have b1 : ∏ j, ‖extension (b y) (w + B y j)‖ ≤ (∏ j, CB j) * ∏ j, ‖gauss (b y) (w + B y j)‖ := by
      rw [← Finset.prod_mul_distrib]
      refine Finset.prod_le_prod (fun _ _ => norm_nonneg _) fun j _ => ?_
      obtain ⟨⟨p1, p2⟩, p3⟩ := loc (e7 j)
      refine (e8 j _ p1 p2).2 ?_
      have := hYj j; have := le_abs_self (YB j); have := le_abs_self (B y j).im
      have := abs_nonneg (YA j); have := abs_nonneg (A₀ j).im
      rw [add_im]; linarith
    have b2 : (∏ j, ‖recip (b y) (w + A y j)‖) * ∏ j, ‖gauss (b y) (w + A y j)‖ ≤ ∏ j, CA j := by
      rw [← Finset.prod_mul_distrib]
      refine Finset.prod_le_prod (fun _ _ => by positivity) fun j _ => ?_
      obtain ⟨⟨p1, p2⟩, p3⟩ := loc (e6 j)
      refine (e9 j _ p1 p2).2 ?_
      have := hYj j; have := le_abs_self (YA j); have := le_abs_self (A y j).im
      have := abs_nonneg (YB j); have := abs_nonneg (B₀ j).im
      rw [add_im]; linarith
    set d := ∑ j, B y j - ∑ i, A y i with hdd
    have hg : ∏ j, ‖gauss (b y) (w + B y j)‖ = (∏ j, ‖gauss (b y) (w + A y j)‖) *
        (Real.exp (-(2 * Real.pi * (d * w).im)) * ‖exp (Real.pi * I * K y)‖) := by
      rw [← norm_prod, prod_gauss_div (b y) w (A y) (B y), norm_mul, norm_mul, norm_prod, norm_exp_two_pi_I_mul]
    have b3 := hexp (z y - d) (by rw [hN]; have := abs_nonneg z₀.im; linarith) (by rw [abs_of_nonpos hs]; nlinarith)
    rw [hg] at b1
    have hcomb : Real.exp (-(2 * Real.pi * (d * w).im)) * Real.exp (2 * Real.pi * (z y * w).im) =
        Real.exp (2 * Real.pi * ((z y - d) * w).im) := by
      have : ∀ u v : ℂ, -(2 * Real.pi * (u * w).im) + 2 * Real.pi * (v * w).im = 2 * Real.pi * ((v - u) * w).im :=
        fun u v => by rw [sub_mul, sub_im]; ring
      rw [← Real.exp_add, this]
    have := combine_bounds b1 b2 e5.le hcomb b3 (Finset.prod_nonneg fun j _ => (hCB j).le)
      (Finset.prod_nonneg fun j _ => norm_nonneg _) (Real.exp_pos _).le (norm_nonneg _) (Real.exp_pos _).le
      (Finset.prod_nonneg fun j _ => (hCA j).le)
    refine this.trans ?_
    rw [← mul_assoc]
    exact mul_le_mul_of_nonneg_right (le_add_of_nonneg_right (mul_nonneg hP0.le (Real.exp_pos _).le)) (Real.exp_pos _).le

end Complex.Faddeev
