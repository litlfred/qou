import QOU.Transcendental.MathlibExt.StateAxis.BentCornerEq
import QOU.Transcendental.MathlibExt.StateAxis.CornerChange
import QOU.Transcendental.MathlibExt.StateAxis.EdgeLe
import QOU.Transcendental.MathlibExt.StateAxis.AxisDiffShift

/-!
# The value of the extension and the horizontal segment

One step towards the state integral with `φ_b^{A+D}` for `b²` on the imaginary axis.

Archimedean step: T3 bent_corner
-/

set_option autoImplicit false

namespace Complex.StateAxis

open MeasureTheory Filter Topology Set

open Complex.Faddeev in
/-- **Up to smaller terms, the value `G(−b⁻¹, b)` is the integral over a horizontal segment** through the critical point `r = −1 + ic`. The error
is governed by the exponent at the four points `r + s₀(±1 − i)`, `r ± 2s₀`. -/
theorem bent_corner {G : ℂ → ℂ → ℂ} (hG : IsPower 2 1 G) {c : ℝ} (c0 : 0.257 < c) (c1 : c < 0.2745)
    (crit : upperDer 2 (-1) (-1 + c * I) = 0) {s₀ M : ℝ} (s0 : 0 < s₀) (s1 : s₀ ≤ c / 4)
    (m1 : upper 2 (-1) (-1 + c * I + s₀ * (1 - I)) ≤ M) (m2 : upper 2 (-1) (-1 + c * I + s₀ * (-1 - I)) ≤ M)
    (m3 : upper 2 (-1) (-1 + c * I + ((2 * s₀ : ℝ) : ℂ)) ≤ M) (m4 : upper 2 (-1) (-1 + c * I + ((-(2 * s₀) : ℝ) : ℂ)) ≤ M) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ (t : ℝ) (b : ℂ), 0 < t → 2 * Real.pi * t ≤ 1 → 0 < b.re → b ^ 2 = t * I →
      ‖G (-b⁻¹) b - (1 + I) / (4 * b.re) * ∫ x in (-(2 * s₀))..(2 * s₀),
        powKernel 2 1 b (((-1 : ℝ) : ℂ) / b) ((1 + b ^ 2 + (-1 + c * I + x)) / (2 * b))‖ ≤ C * (b.re⁻¹ * Real.exp (M / t)) := by
  have pi := Real.pi_pos
  obtain ⟨K, hK⟩ : ∃ K, K = Real.exp 54 + 8 * Real.exp 49 := ⟨_, rfl⟩
  have K1 : Real.exp 54 ≤ K := by rw [hK]; linarith [Real.exp_pos 49]
  have K0 : 0 < K := (Real.exp_pos 54).trans_le K1
  have o : 1 ≤ Real.exp 1 := Real.one_le_exp zero_le_one
  refine ⟨K * Real.exp 1 * 13, by positivity, fun t b ht t1 hr hb => ?_⟩
  have tt : t ≤ 1 / 6 := by nlinarith [Real.pi_gt_d2]
  obtain ⟨eb, et⟩ := axis_root ht hb
  obtain ⟨h₁, e1⟩ : ∃ h₁, h₁ = (t + c - 1 / 2) / (4 * b.re) := ⟨_, rfl⟩
  obtain ⟨h₂, e2⟩ : ∃ h₂, h₂ = (t + c) / (4 * b.re) := ⟨_, rfl⟩
  have b0 : b ≠ 0 := by rintro rfl; simp at hr
  obtain ⟨p0, p1⟩ := bent_low c0 c1 crit s0.le (by linarith) hK rfl ht t1 hr hb e1 e2
  have p2 := bent_high c0 c1 crit s0.le (by linarith) hK rfl ht t1 hr hb e1 e2
  have p3 := bent_seg c0 c1 crit s0.le (by linarith) hK rfl ht t1 hr hb e1 e2
  obtain ⟨R, hR⟩ : ∃ R, R = Real.exp (M / t) := ⟨_, rfl⟩
  have R0 : 0 < R := hR ▸ Real.exp_pos _
  have r1 : Real.exp (upper 2 (-1) (-1 + c * I + s₀ * (1 - I)) / t) ≤ R := by rw [hR]; gcongr
  have r2 : Real.exp (upper 2 (-1) (-1 + c * I + s₀ * (-1 - I)) / t) ≤ R := by rw [hR]; gcongr
  -- the integrand in the coordinate `z`
  obtain ⟨F, hF⟩ : ∃ F : ℂ → ℂ, ∀ z, F z = powKernel 2 1 b (((-1 : ℝ) : ℂ) / b) ((1 + b ^ 2 + z) / (2 * b)) := ⟨_, fun _ => rfl⟩
  have FB : ∀ z : ℂ, 0 ≤ z.im → z.re ≤ 1 → upper 2 (-1) z ≤ M → ‖F z‖ ≤ K * R := fun z h1 h2 h3 => by
    rw [hF, hR]
    refine (kernel_upper (A := 2) (D := 1) rfl (-1) ht t1 hr hb (z := z) (by field_simp) h1 h2).trans ?_
    gcongr
  have imz : ∀ w z : ℂ, 2 * b * w = 1 + b ^ 2 + z → 2 * b.re * (w.re + w.im) - t = z.im := fun w z h => by
    have k := congrArg im h
    rw [hb, show 2 * b * w = ((2 * b.re : ℝ) : ℂ) * ((1 + I) * w) by nth_rw 1 [eb]; push_cast; ring, im_ofReal_mul] at k
    simp at k
    linarith
  have dF : DifferentiableOn ℂ F (Metric.ball (-1 + c * I) c) := fun z hz => by
    have h : 0 ≤ z.im := by
      rw [mem_ball_iff_norm] at hz
      have := (abs_lt.1 ((abs_im_le_norm _).trans_lt hz)).1
      simp at this; linarith
    have d := axis_diff_shift 2 1 (((-1 : ℝ) : ℂ) / b) ht hb hr (w := (1 + b ^ 2 + z) / (2 * b))
      (Or.inr (by rw [imz _ z (by field_simp)]; exact h))
    rw [show F = _ from funext hF]
    exact (d.comp z (f := fun z : ℂ => (1 + b ^ 2 + z) / (2 * b)) (by fun_prop)).differentiableWithinAt
  have cc := corner_change (B := K * R) s0 (by linarith) dF
    (fun u hu => by
      have E := (edge_le (c := c) s0 (by linarith) (by linarith) hu).1
      refine FB _ ?_ ?_ (E.trans (max_le m1 m3))
      · have : (-1 + c * I + s₀ * (1 - I) + u * (1 + I)).im = c - s₀ + u := by simp; ring
        rw [this]; linarith [hu.1]
      · have : (-1 + c * I + s₀ * (1 - I) + u * (1 + I)).re = -1 + s₀ + u := by simp
        rw [this]; linarith [hu.2])
    (fun u hu => by
      have E := (edge_le (c := c) s0 (by linarith) (by linarith) hu).2
      refine FB _ ?_ ?_ (E.trans (max_le m2 m4))
      · have : (-1 + c * I + s₀ * (-1 - I) + u * (-1 + I)).im = c - s₀ + u := by simp; ring
        rw [this]; linarith [hu.1]
      · have : (-1 + c * I + s₀ * (-1 - I) + u * (-1 + I)).re = -1 - s₀ - u := by simp; ring
        rw [this]; linarith [hu.1])
  have val := bent_corner_eq hG ht t1 hr hb (by linarith) (by linarith) s0 (by linarith) e1 e2 hF p0
  obtain ⟨β, hβ⟩ : ∃ β, β = b.re := ⟨_, rfl⟩
  have hr' := hr
  rw [← hβ] at hr p1 p2 p3 val ⊢
  obtain ⟨u, hu⟩ : ∃ u, u = s₀ / (2 * β) := ⟨_, rfl⟩
  rw [← hu] at p1 p3 val
  simp_rw [← hF]
  obtain ⟨L, hL⟩ : ∃ L, L = ∫ y in Iic (h₂ - u), powKernel 2 1 b (((-1 : ℝ) : ℂ) / b) (h₂ + y * I) := ⟨_, rfl⟩
  obtain ⟨U, hU⟩ : ∃ U, U = ∫ y in Ioi h₂, powKernel 2 1 b (((-1 : ℝ) : ℂ) / b) (h₁ + y * I) := ⟨_, rfl⟩
  obtain ⟨S, hS⟩ : ∃ S, S = ∫ x in h₁..(h₂ - u), powKernel 2 1 b (((-1 : ℝ) : ℂ) / b) (x + h₂ * I) := ⟨_, rfl⟩
  obtain ⟨A₁, h3⟩ : ∃ A₁, A₁ = ∫ s in (0 : ℝ)..s₀, F (-1 + c * I + s * (1 - I)) := ⟨_, rfl⟩
  obtain ⟨A₂, h4⟩ : ∃ A₂, A₂ = ∫ s in (0 : ℝ)..s₀, F (-1 + c * I + s * (-1 - I)) := ⟨_, rfl⟩
  obtain ⟨H, h5⟩ : ∃ H, H = ∫ x in (-(2 * s₀))..(2 * s₀), F (-1 + c * I + x) := ⟨_, rfl⟩
  rw [← hL] at p1
  rw [← hU] at p2
  rw [← hS] at p3
  rw [← h3, ← h4, ← h5] at cc
  rw [← hL, ← hU, ← hS, ← h3, ← h4] at val
  rw [← h5, val, show L + U + I * S + (1 + I) / (4 * β) * ((1 - I) * A₁ - (-1 - I) * A₂) - (1 + I) / (4 * β) * H =
    L + U + I * S + (1 + I) / (4 * β) * ((1 - I) * A₁ - (-1 - I) * A₂ - H) by ring]
  have n1 : ‖((1 + I) / (4 * β) : ℂ)‖ ≤ (2 * β)⁻¹ := by
    rw [norm_div, norm_mul, norm_real, Real.norm_of_nonneg hr.le, Complex.norm_ofNat, div_le_iff₀ (by positivity)]
    refine (norm_add_le _ _).trans (le_of_eq ?_)
    rw [norm_one, norm_I]; field_simp; norm_num
  have kr : K * R ≤ K * Real.exp 1 * R := by
    have : K * 1 ≤ K * Real.exp 1 := by gcongr
    rw [mul_one] at this
    gcongr
  refine (norm_add_le _ _).trans ((add_le_add norm_add₃_le le_rfl).trans ?_)
  have q1 : ‖L‖ ≤ K * Real.exp 1 * R * (2 * β)⁻¹ := p1.trans (by gcongr)
  have q2 : ‖U‖ ≤ K * Real.exp 1 * R * (10 * β⁻¹) := p2.trans (by gcongr)
  have q3 : ‖I * S‖ ≤ K * Real.exp 1 * R * (8 * β)⁻¹ :=
    p3.trans ((mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left r2 K0.le) (by positivity)).trans (by gcongr))
  have q4 : ‖(1 + I) / (4 * β) * ((1 - I) * A₁ - (-1 - I) * A₂ - H)‖ ≤ (2 * β)⁻¹ * (K * Real.exp 1 * R) := by
    rw [norm_mul]
    refine mul_le_mul n1 (cc.trans ?_) (norm_nonneg _) (by positivity)
    have : 4 * s₀ ≤ 1 := by linarith
    calc 4 * s₀ * (K * R) ≤ 1 * (K * R) := by gcongr
      _ ≤ _ := by rw [one_mul]; exact kr
  refine (add_le_add (add_le_add (add_le_add q1 q2) q3) q4).trans ?_
  have : K * Real.exp 1 * R * (2 * β)⁻¹ + K * Real.exp 1 * R * (10 * β⁻¹) + K * Real.exp 1 * R * (8 * β)⁻¹ +
      (2 * β)⁻¹ * (K * Real.exp 1 * R) = K * Real.exp 1 * (1 / 2 + 10 + 1 / 8 + 1 / 2) * (β⁻¹ * R) := by rw [mul_inv, mul_inv]; ring
  rw [this, ← hR]
  gcongr
  norm_num

end Complex.StateAxis
