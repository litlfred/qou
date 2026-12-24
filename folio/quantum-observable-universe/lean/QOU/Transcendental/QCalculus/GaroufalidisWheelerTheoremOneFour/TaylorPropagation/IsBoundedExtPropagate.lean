/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.TaylorPropagation.TaylorCoefHasSum

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `IsBoundedExt.propagate`

Taylor coefficients along a line of parameters, and propagation of the extension from a small to a larger disc.

Archimedean step: T3 `IsBoundedExt.propagate`
-/

open Complex Metric Set MeasureTheory Filter Topology

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] {G g : E → ℂ → ℂ} {τ₀ : ℂ} {d M : ℝ}

/-- **Propagation across the real axis.** -/
theorem IsBoundedExt.propagate [ProperSpace E] (h0 : τ₀.im = 0) (hd : 0 < d) {y : E} {R ρ R₁ : ℝ} (hR₁ : 0 < R₁) (hR : R₁ < R) (hρ : 0 < ρ)
    (hGc : ∀ x ∈ ball y R, ∀ τ ∈ closedBall τ₀ d, τ.im ≠ 0 → ContinuousAt (fun q : E × ℂ => G q.1 q.2) (x, τ))
    (hGl : ∀ x ∈ ball y R, ∀ v : E, ∀ τ ∈ closedBall τ₀ d, τ.im ≠ 0 → DifferentiableAt ℂ (fun ζ : ℂ => G (x + ζ • v) τ) 0)
    (hext : ∀ x ∈ ball y ρ, IsBoundedExt G g τ₀ d M x) :
    ∃ g' M', ∀ x ∈ ball y R₁, IsBoundedExt G g' τ₀ (d / 8) M' x := by
  obtain ⟨R₂, h12, h2R⟩ := exists_between hR
  obtain ⟨R₃, h23, h3R⟩ := exists_between h2R
  have hR₂ := hR₁.trans h12
  have hR₃ := hR₂.trans h23
  obtain ⟨r, hr, hr1⟩ := exists_between (lt_min hρ hR₁)
  have hrρ := hr1.trans_le (min_le_left _ _)
  have hrR₁ := hr1.trans_le (min_le_right _ _)
  have hrR : r < R := hrR₁.trans hR
  have hd2 : 0 < d / 2 := by positivity
  have hM : 0 ≤ M := (norm_nonneg _).trans ((hext y (mem_ball_self hρ)).2.1 _ (mem_closedBall_self hd.le))
  obtain ⟨ε, hε, H⟩ := bound_of_off_real h0 hd2 hr hR₂ h23
  -- the bound away from the real axis
  let K : Set (E × ℂ) := closedBall y R₃ ×ˢ (sphere τ₀ (d / 2) ∩ {τ | ε ≤ |τ.im|})
  have hK : IsCompact K := (isCompact_closedBall y R₃).prod
    ((isCompact_sphere _ _).inter_right (isClosed_le continuous_const (continuous_abs.comp continuous_im)))
  have hKc : ContinuousOn (fun q : E × ℂ => G q.1 q.2) K := by
    rintro ⟨x, τ⟩ ⟨hx, hτ, hi⟩
    refine (hGc x (closedBall_subset_ball h3R hx) τ (closedBall_subset_closedBall (by linarith) (sphere_subset_closedBall hτ)) ?_).continuousWithinAt
    intro h; simp only [mem_setOf_eq, h, abs_zero] at hi; linarith
  obtain ⟨M₃, hM₃⟩ := hK.exists_bound_of_continuousOn hKc
  set N := max M M₃ with hN
  have hN0 : 0 ≤ N := hM.trans (le_max_left _ _)
  -- lines
  have line : ∀ v : E, ‖v‖ ≤ 1 → ∀ ζ : ℂ, dist (y + ζ • v) y ≤ ‖ζ‖ := fun v hv ζ => by
    rw [dist_eq_norm, add_sub_cancel_left, norm_smul]; exact mul_le_of_le_one_right (norm_nonneg _) hv
  have hcirc : ∀ θ, ‖circleMap 0 r θ‖ = r := fun θ => by simp [abs_of_pos hr]
  have hlin : ∀ v : E, ‖v‖ ≤ 1 → ∀ θ, y + circleMap 0 r θ • v ∈ ball y ρ := fun v hv θ =>
    mem_ball.2 ((line v hv _).trans_lt (by rwa [hcirc]))
  have hGcx : ∀ x ∈ ball y ρ ∩ ball y R, ∀ τ ∈ closedBall τ₀ d, τ.im ≠ 0 → ContinuousAt (fun x => G x τ) x := fun x hx τ hτ hi =>
    ContinuousAt.comp (f := fun x : E => (x, τ)) (hGc x hx.2 τ hτ hi) (by fun_prop)
  let a : E → ℕ → ℂ → ℂ := fun v n τ => taylorCoef (fun ζ => g (y + ζ • v) τ) r n
  have ha : ∀ v : E, ‖v‖ ≤ 1 → ∀ n, ∀ τ ∈ ball τ₀ d, DifferentiableAt ℂ (a v n) τ := fun v hv n τ hτ => by
    refine (differentiableAt_const _).mul ?_
    obtain ⟨s, hs, hsU⟩ := Metric.isOpen_ball.mem_nhds hτ |> Metric.mem_nhds_iff.1
    simp only [intervalIntegral.integral_of_le Real.two_pi_pos.le]
    have hc0 : ∀ θ, circleMap 0 r θ ≠ 0 := fun θ => norm_pos_iff.1 (by rw [hcirc]; exact hr)
    refine differentiableAt_integral_of_dominated (g := fun _ => r * (r⁻¹ ^ n * (r⁻¹ * M))) hs (fun τ hτ => ?_) (fun θ τ hτ => ?_) (fun τ hτ θ => ?_)
      (integrable_const _)
    · have c1 : Continuous fun θ => g (y + circleMap 0 r θ • v) τ := continuous_iff_continuousAt.2 fun θ => by
        have h1 := IsBoundedExt.continuousAt h0 hd (isOpen_ball.inter isOpen_ball) hGcx (fun x hx => hext x hx.1)
          (x := y + circleMap 0 r θ • v) ⟨hlin v hv θ, mem_ball.2 ((line v hv _).trans_lt (by rwa [hcirc]))⟩ (hsU hτ)
        have h2 : Continuous fun θ => (y + circleMap 0 r θ • v, τ) :=
          (continuous_const.add ((continuous_circleMap _ _).smul continuous_const)).prodMk continuous_const
        exact ContinuousAt.comp (f := fun θ => (y + circleMap 0 r θ • v, τ)) h1 h2.continuousAt
      have c2 : Continuous fun θ => (circleMap 0 r θ)⁻¹ := (continuous_circleMap _ _).inv₀ hc0
      have c3 : Continuous fun θ => deriv (circleMap 0 r) θ := by
        simp only [deriv_circleMap]; exact (continuous_circleMap _ _).mul continuous_const
      exact (c3.mul ((c2.pow n).mul (c2.mul c1))).aestronglyMeasurable
    · refine ((differentiableAt_const _).mul ((differentiableAt_const _).mul ((differentiableAt_const _).mul ?_))).differentiableWithinAt
      exact (hext _ (hlin v hv θ)).1.differentiableAt isOpen_ball (hsU hτ)
    · have h2 := (hext _ (hlin v hv θ)).2.1 _ (ball_subset_closedBall (hsU hτ))
      simp only [deriv_circleMap, norm_mul, norm_pow, norm_inv, hcirc, norm_I, mul_one]
      gcongr
  have hline : ∀ v : E, ‖v‖ ≤ 1 → ∀ τ ∈ closedBall τ₀ d, τ.im ≠ 0 →
      DifferentiableOn ℂ (fun ζ : ℂ => G (y + ζ • v) τ) (ball 0 R) := fun v hv τ hτ hi ζ hζ => by
    have h1 := hGl (y + ζ • v) (mem_ball.2 ((line v hv ζ).trans_lt (by simpa using hζ))) v τ hτ hi
    have h2 : DifferentiableAt ℂ (fun ζ' : ℂ => ζ' - ζ) ζ := by fun_prop
    have h3 : DifferentiableAt ℂ ((fun ξ : ℂ => G (y + ζ • v + ξ • v) τ) ∘ fun ζ' : ℂ => ζ' - ζ) ζ :=
      DifferentiableAt.comp ζ (by simpa using h1) h2
    refine (h3.congr_of_eventuallyEq (Eventually.of_forall fun ζ' => ?_)).differentiableWithinAt
    simp only [Function.comp]; congr 1; rw [add_assoc, ← add_smul]; congr 2; ring
  have hcoe : ∀ v : E, ‖v‖ ≤ 1 → ∀ n, ∀ τ ∈ closedBall τ₀ d, τ.im ≠ 0 → a v n τ = taylorCoef (fun ζ => G (y + ζ • v) τ) r n := by
    intro v hv n τ hτ hi
    simp only [a, taylorCoef]
    congr 1
    refine intervalIntegral.integral_congr fun θ _ => ?_
    simp only [(hext _ (hlin v hv θ)).2.2 τ hτ hi]
  have hbd : ∀ v : E, ‖v‖ ≤ 1 → ∀ n, ∀ τ ∈ closedBall τ₀ (d / 2 / 2), ‖a v n τ‖ ≤ N * R₂⁻¹ ^ n := by
    intro v hv n
    have hsub : closedBall τ₀ (d / 2) ⊆ ball τ₀ d := closedBall_subset_ball (by linarith)
    refine H N n (a v n) hN0 (DifferentiableOn.diffContOnCl fun τ hτ => ?_) (fun τ hτ => ?_) fun τ hτ hi => ?_
    · rw [closure_ball _ hd2.ne'] at hτ
      exact (ha v hv n τ (hsub hτ)).differentiableWithinAt
    · refine (taylorCoef_bound hr (M := M) (fun z hz => ?_) n).trans (by gcongr; exact le_max_left _ _)
      refine (hext _ (mem_ball.2 ((line v hv z).trans_lt ?_))).2.1 τ (ball_subset_closedBall (hsub (sphere_subset_closedBall hτ)))
      rw [mem_sphere_zero_iff_norm.1 hz]; exact hrρ
    · have hi' : τ.im ≠ 0 := by rintro h; rw [h, abs_zero] at hi; linarith
      have hτd := ball_subset_closedBall (hsub (sphere_subset_closedBall hτ))
      rw [hcoe v hv n τ hτd hi', taylorCoef_indep (hline v hv τ hτd hi') hr hrR hR₃ h3R]
      refine (taylorCoef_bound hR₃ (M := M₃) (fun z hz => ?_) n).trans (by gcongr; exact le_max_right _ _)
      refine hM₃ (y + z • v, τ) ⟨mem_closedBall.2 ((line v hv z).trans_eq (mem_sphere_zero_iff_norm.1 hz)), hτ, hi⟩
  -- the sum
  have hq : R₁ * R₂⁻¹ < 1 := by rw [← div_eq_mul_inv, div_lt_one hR₂]; exact h12
  have hsum : Summable fun n => N * (R₁ * R₂⁻¹) ^ n := (summable_geometric_of_lt_one (by positivity) hq).mul_left _
  let vv : E → E := fun x => ((‖x - y‖ : ℂ))⁻¹ • (x - y)
  have hvv : ∀ x, ‖vv x‖ ≤ 1 := fun x => by
    simp only [vv, norm_smul, norm_inv, norm_real, norm_norm]
    exact inv_mul_le_one
  have hx : ∀ x, y + ((‖x - y‖ : ℝ) : ℂ) • vv x = x := fun x => by
    by_cases h : ‖x - y‖ = 0
    · have := norm_eq_zero.1 h; simp [vv, (sub_eq_zero.1 this).symm]
    · have : ((‖x - y‖ : ℝ) : ℂ) ≠ 0 := by exact_mod_cast h
      simp only [vv, smul_smul, mul_inv_cancel₀ this, one_smul, add_sub_cancel]
  let g' : E → ℂ → ℂ := fun x τ => ∑' n, ((‖x - y‖ : ℝ) : ℂ) ^ n * a (vv x) n τ
  have hterm : ∀ x ∈ ball y R₁, ∀ n, ∀ τ ∈ closedBall τ₀ (d / 2 / 2), ‖((‖x - y‖ : ℝ) : ℂ) ^ n * a (vv x) n τ‖ ≤ N * (R₁ * R₂⁻¹) ^ n := by
    intro x hx n τ hτ
    have h1 := hbd _ (hvv x) n τ hτ
    have h2 : ‖x - y‖ ≤ R₁ := by rw [← dist_eq_norm]; exact (mem_ball.1 hx).le
    rw [norm_mul, norm_pow, norm_real, norm_norm, mul_pow]
    calc _ ≤ R₁ ^ n * (N * R₂⁻¹ ^ n) := by gcongr
      _ = _ := by ring
  refine ⟨g', ∑' n, N * (R₁ * R₂⁻¹) ^ n, fun x hxb => ⟨?_, fun τ hτ => ?_, fun τ hτ hi => ?_⟩⟩
  · have h1 : DifferentiableOn ℂ (g' x) (ball τ₀ (d / 2 / 2)) :=
      differentiableOn_tsum_of_summable_norm hsum (fun n τ hτ =>
        ((ha _ (hvv x) n τ (ball_subset_ball (by linarith) hτ)).const_mul _).differentiableWithinAt) isOpen_ball
        fun n τ hτ => hterm x hxb n τ (ball_subset_closedBall hτ)
    refine DifferentiableOn.diffContOnCl (h1.mono ?_)
    rw [closure_ball _ (by positivity)]
    exact closedBall_subset_ball (by linarith)
  · exact tsum_of_norm_bounded hsum.hasSum fun n => hterm x hxb n τ (closedBall_subset_closedBall (by linarith) hτ)
  · have hτd : τ ∈ closedBall τ₀ d := closedBall_subset_closedBall (by linarith) hτ
    have h1 := taylorCoef_hasSum (hline _ (hvv x) τ hτd hi) hr hrR (z := ((‖x - y‖ : ℝ) : ℂ))
      (by rw [norm_real, norm_norm, ← dist_eq_norm]; exact (mem_ball.1 hxb).trans hR)
    simp only [hx x] at h1
    rw [← h1.tsum_eq]
    exact tsum_congr fun n => by rw [hcoe _ (hvv x) n τ hτd hi]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
