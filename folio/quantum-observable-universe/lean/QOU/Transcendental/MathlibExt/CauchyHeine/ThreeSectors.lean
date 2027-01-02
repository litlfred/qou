import Mathlib.MeasureTheory.Integral.CircleIntegral
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Periodic
import QOU.Transcendental.MathlibExt.CauchyHeine.SectorRight
import QOU.Transcendental.MathlibExt.CauchyHeine.SectorHalf

/-!
# Cauchy's formula for three sectors

One step of the chain in `CauchyHeine.lean`.

Let `gL`, `gU`, `gD` be bounded and holomorphic on the left half disc and on the two right quarter
discs. For `0 < t < r` the integral of `g/(τ + t)` over the three boundaries is `2πi gL(−t)`.

*Why.* On the quarter discs `g/(τ + t)` is holomorphic. On the half disc subtract the value at `−t`:
the difference quotient is holomorphic, and `1/(τ + t)` has integral `2πi` over the circle.

Archimedean step: T3 three_sectors
-/

set_option autoImplicit false

namespace Complex.CauchyHeine

open MeasureTheory Set Filter Topology

/-- **Cauchy's formula for three sectors.** -/
theorem three_sectors {r t C : ℝ} {gL gU gD : ℂ → ℂ} (ht : 0 < t) (htr : t < r)
    (dL : ∀ τ : ℂ, τ ≠ 0 → ‖τ‖ ≤ r → τ.re ≤ 0 → DifferentiableAt ℂ gL τ)
    (dU : ∀ τ : ℂ, τ ≠ 0 → ‖τ‖ ≤ r → 0 ≤ τ.re → 0 ≤ τ.im → DifferentiableAt ℂ gU τ)
    (dD : ∀ τ : ℂ, τ ≠ 0 → ‖τ‖ ≤ r → 0 ≤ τ.re → τ.im ≤ 0 → DifferentiableAt ℂ gD τ)
    (hC : ∀ τ : ℂ, τ ≠ 0 → ‖τ‖ ≤ r → (τ.re ≤ 0 → ‖gL τ‖ ≤ C) ∧
      (0 ≤ τ.re → 0 ≤ τ.im → ‖gU τ‖ ≤ C) ∧ (0 ≤ τ.re → τ.im ≤ 0 → ‖gD τ‖ ≤ C)) :
    sectorBdry r (Real.pi / 2) (3 * Real.pi / 2) (fun τ => gL τ / (τ + t)) +
      sectorBdry r 0 (Real.pi / 2) (fun τ => gU τ / (τ + t)) +
      sectorBdry r (-(Real.pi / 2)) 0 (fun τ => gD τ / (τ + t)) =
      2 * Real.pi * I * gL (-(t : ℂ)) := by
  have hr : 0 < r := ht.trans htr
  have hpi := Real.pi_pos
  have pn : ∀ ρ ∈ Ioc 0 r, ∀ θ : ℝ, ‖(ρ : ℂ) * exp (θ * I)‖ = ρ := fun ρ hρ θ => by
    rw [norm_mul, norm_exp_ofReal_mul_I, norm_real, Real.norm_of_nonneg hρ.1.le, mul_one]
  have p0 : ∀ ρ ∈ Ioc 0 r, ∀ θ : ℝ, (ρ : ℂ) * exp (θ * I) ≠ 0 := fun ρ hρ θ => by
    rw [← norm_pos_iff, pn ρ hρ]; exact hρ.1
  have pre : ∀ ρ θ : ℝ, ((ρ : ℂ) * exp (θ * I)).re = ρ * Real.cos θ := fun ρ θ => by
    rw [re_ofReal_mul, exp_ofReal_mul_I_re]
  have pim : ∀ ρ θ : ℝ, ((ρ : ℂ) * exp (θ * I)).im = ρ * Real.sin θ := fun ρ θ => by
    rw [im_ofReal_mul, exp_ofReal_mul_I_im]
  have reR : ∀ ρ ∈ Ioc 0 r, ∀ θ ∈ Icc (-(Real.pi / 2)) (Real.pi / 2),
      0 ≤ ((ρ : ℂ) * exp (θ * I)).re := fun ρ hρ θ hθ => by
    rw [pre]; exact mul_nonneg hρ.1.le (Real.cos_nonneg_of_mem_Icc hθ)
  have imU : ∀ ρ ∈ Ioc 0 r, ∀ θ ∈ Icc 0 (Real.pi / 2), 0 ≤ ((ρ : ℂ) * exp (θ * I)).im :=
    fun ρ hρ θ hθ => by
      rw [pim]; exact mul_nonneg hρ.1.le (Real.sin_nonneg_of_nonneg_of_le_pi hθ.1 (by linarith [hθ.2]))
  have imD : ∀ ρ ∈ Ioc 0 r, ∀ θ ∈ Icc (-(Real.pi / 2)) 0, ((ρ : ℂ) * exp (θ * I)).im ≤ 0 :=
    fun ρ hρ θ hθ => by
      rw [pim]; exact mul_nonpos_of_nonneg_of_nonpos hρ.1.le
        (Real.sin_nonpos_of_nonpos_of_neg_pi_le hθ.2 (by linarith [hθ.1]))
  have hU := sectorBdry_right (g := gU) (α := 0) (β := (Real.pi / 2)) (B := C) hr ht (by positivity) (by linarith) le_rfl fun ρ hρ θ hθ => by
    have h1 := reR ρ hρ θ ⟨by linarith [hθ.1], hθ.2⟩
    exact ⟨dU _ (p0 ρ hρ θ) ((pn ρ hρ θ).le.trans hρ.2) h1 (imU ρ hρ θ hθ),
      (hC _ (p0 ρ hρ θ) ((pn ρ hρ θ).le.trans hρ.2)).2.1 h1 (imU ρ hρ θ hθ)⟩
  have hD := sectorBdry_right (g := gD) (α := (-(Real.pi / 2))) (β := 0) (B := C) hr ht (by linarith) le_rfl (by positivity) fun ρ hρ θ hθ => by
    have h1 := reR ρ hρ θ ⟨hθ.1, by linarith [hθ.2]⟩
    exact ⟨dD _ (p0 ρ hρ θ) ((pn ρ hρ θ).le.trans hρ.2) h1 (imD ρ hρ θ hθ),
      (hC _ (p0 ρ hρ θ) ((pn ρ hρ θ).le.trans hρ.2)).2.2 h1 (imD ρ hρ θ hθ)⟩
  have h1U := sectorBdry_right (g := fun _ => 1) (α := 0) (β := (Real.pi / 2)) (B := 1) hr ht (by positivity) (by linarith) le_rfl
    fun ρ _ θ _ => ⟨by fun_prop, by simp⟩
  have h1D := sectorBdry_right (g := fun _ => 1) (α := (-(Real.pi / 2))) (β := 0) (B := 1) hr ht (by linarith) le_rfl (by positivity)
    fun ρ _ θ _ => ⟨by fun_prop, by simp⟩
  have hL := sectorBdry_half ht htr dL fun τ h0 h1 => (hC τ h0 h1).1
  set z : ℂ := -(t : ℂ)
  have hzn : ‖z‖ = t := by simp only [z]; rw [norm_neg, norm_real, Real.norm_of_nonneg ht.le]
  have sub : ∀ τ : ℂ, τ + t = τ - z := fun τ => by simp only [z]; ring
  have e1 : exp (((Real.pi / 2 : ℝ) : ℂ) * I) = I := by push_cast; exact exp_pi_div_two_mul_I
  have e2 : exp (((3 * Real.pi / 2 : ℝ) : ℂ) * I) = -I := by
    rw [show ((3 * Real.pi / 2 : ℝ) : ℂ) * I = Real.pi * I + ((Real.pi / 2 : ℝ) : ℂ) * I by push_cast; ring,
      exp_add, e1, exp_pi_mul_I]; ring
  have e3 : exp (((-(Real.pi / 2) : ℝ) : ℂ) * I) = -I := by
    rw [ofReal_neg, neg_mul, exp_neg, e1, inv_I]
  have arc : ∀ θ : ℝ, (r : ℂ) * exp (θ * I) ≠ z := fun θ h => by
    have := congrArg norm h; rw [pn r ⟨hr, le_rfl⟩, hzn] at this; linarith
  -- the integral of `1/(τ + t)` over the circle
  have circ : sectorBdry r (Real.pi / 2) (3 * Real.pi / 2) (fun τ => 1 / (τ + t)) =
      2 * Real.pi * I := by
    have h := circleIntegral.integral_sub_inv_of_mem_ball (c := 0) (w := z) (R := r) (by
      rw [mem_ball_zero_iff, hzn]; exact htr)
    rw [circleIntegral] at h
    simp only [deriv_circleMap, circleMap, zero_add, smul_eq_mul] at h
    have per : Function.Periodic (fun θ : ℝ => (r : ℂ) * exp (θ * I) * I * ((r : ℂ) * exp (θ * I) - z)⁻¹)
        (2 * Real.pi) := fun θ => by
      have : exp (((θ + 2 * Real.pi : ℝ) : ℂ) * I) = exp (θ * I) := by
        rw [show ((θ + 2 * Real.pi : ℝ) : ℂ) * I = θ * I + 2 * Real.pi * I by push_cast; ring,
          exp_add, exp_two_pi_mul_I, mul_one]
      simp only [this]
    have p := per.intervalIntegral_add_eq 0 (-(Real.pi / 2))
    rw [zero_add, h, show -(Real.pi / 2) + 2 * Real.pi = 3 * Real.pi / 2 by ring] at p
    have c1 : Continuous fun θ : ℝ => (r : ℂ) * exp (θ * I) * I * ((r : ℂ) * exp (θ * I) - z)⁻¹ :=
      (by fun_prop : Continuous fun θ : ℝ => (r : ℂ) * exp (θ * I) * I).mul
        (Continuous.inv₀ (by fun_prop) fun θ => sub_ne_zero.2 (arc θ))
    have i := fun a b => c1.intervalIntegrable (μ := volume) a b
    rw [← intervalIntegral.integral_add_adjacent_intervals (i _ 0) (i 0 _),
      ← intervalIntegral.integral_add_adjacent_intervals (i 0 (Real.pi / 2)) (i (Real.pi / 2) _)] at p
    have conv : ∀ a b : ℝ, ∫ θ in a..b, 1 / ((r : ℂ) * exp (θ * I) + t) * (r * exp (θ * I) * I) =
        ∫ θ in a..b, (r : ℂ) * exp (θ * I) * I * ((r : ℂ) * exp (θ * I) - z)⁻¹ := fun a b =>
      intervalIntegral.integral_congr fun θ _ => by simp only [sub]; ring
    simp only [sectorBdry, conv, e1, e2, e3] at h1U h1D ⊢
    linear_combination -p - h1U - h1D
  rw [hU, hD, hL, circ]
  ring

end Complex.CauchyHeine
