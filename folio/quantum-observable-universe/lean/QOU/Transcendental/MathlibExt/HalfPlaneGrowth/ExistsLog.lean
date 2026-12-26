import Mathlib.Analysis.Complex.HasPrimitives
import Mathlib.Analysis.Calculus.LogDeriv

/-!
# Logarithms on a half-plane

A Möbius map carries the half-plane to the unit disc, where the logarithmic derivative has a
primitive.

Step of `QOU.Transcendental.MathlibExt.HalfPlaneGrowth`; bean qou-pddf.

Archimedean step: T2 exists_log
-/

set_option autoImplicit false

namespace HalfPlaneGrowth

open Filter Topology Set Complex Metric

/-- A nowhere vanishing holomorphic function on a half-plane has a holomorphic logarithm. -/
theorem exists_log {Z : ℂ → ℂ} {r : ℝ} (hZ : DifferentiableOn ℂ Z {s | r < s.re})
    (h0 : ∀ s : ℂ, r < s.re → Z s ≠ 0) :
    ∃ L : ℂ → ℂ, DifferentiableOn ℂ L {s | r < s.re} ∧ ∀ s : ℂ, r < s.re → exp (L s) = Z s := by
  set φ : ℂ → ℂ := fun w => r + (1 + w) / (1 - w)
  have h1 : ∀ w ∈ ball (0 : ℂ) 1, 1 - w ≠ 0 := fun w hw h => by
    rw [← sub_eq_zero.1 h] at hw; simp at hw
  have hφ : ∀ w ∈ ball (0 : ℂ) 1, r < (φ w).re := fun w hw => by
    have hw1 : normSq w < 1 := by
      rw [normSq_eq_norm_sq]; have := mem_ball_zero_iff.1 hw; have := norm_nonneg w; nlinarith
    have hp : 0 < normSq (1 - w) := normSq_pos.2 (h1 w hw)
    simp only [φ, add_re, ofReal_re, div_re]
    rw [← add_div, lt_add_iff_pos_right]
    refine div_pos ?_ hp
    rw [normSq_apply] at hw1
    simp only [add_re, one_re, sub_re, add_im, one_im, sub_im]; nlinarith
  have hφd : DifferentiableOn ℂ φ (ball 0 1) :=
    (differentiableOn_const _).add (((differentiableOn_const _).add differentiableOn_id).div
      ((differentiableOn_const _).sub differentiableOn_id) h1)
  have hh : DifferentiableOn ℂ (Z ∘ φ) (ball 0 1) := hZ.comp hφd hφ
  have hh0 : ∀ w ∈ ball (0 : ℂ) 1, (Z ∘ φ) w ≠ 0 := fun w hw => h0 _ (hφ w hw)
  obtain ⟨G, hG⟩ := ((hh.deriv isOpen_ball).div hh hh0).isExactOn_ball
  have hd : ∀ w ∈ ball (0 : ℂ) 1,
      HasDerivAt (fun w => (Z ∘ φ) w * exp (-G w)) 0 w := fun w hw => by
    have a := (hh.differentiableAt (isOpen_ball.mem_nhds hw)).hasDerivAt
    convert a.mul (hG w hw).neg.cexp using 1
    have := hh0 w hw
    simp only [Pi.div_apply]
    field_simp; ring
  have hk : ∀ w ∈ ball (0 : ℂ) 1, (Z ∘ φ) w * exp (-G w) = (Z ∘ φ) 0 * exp (-G 0) := fun w hw =>
    isOpen_ball.is_const_of_deriv_eq_zero (convex_ball _ _).isPreconnected
      (fun w hw => (hd w hw).differentiableAt.differentiableWithinAt)
      (fun w hw => (hd w hw).deriv) hw (mem_ball_self one_pos)
  set k := (Z ∘ φ) 0 * exp (-G 0)
  have hk0 : k ≠ 0 := mul_ne_zero (hh0 0 (mem_ball_self one_pos)) (exp_ne_zero _)
  set ψ : ℂ → ℂ := fun s => (s - r - 1) / (s - r + 1)
  have hne : ∀ s : ℂ, r < s.re → s - r + 1 ≠ 0 := fun s hs h => by
    have := congrArg re h; simp at this; linarith
  have hψ : ∀ s : ℂ, r < s.re → ψ s ∈ ball (0 : ℂ) 1 := fun s hs => by
    rw [mem_ball_zero_iff, norm_div, div_lt_one (norm_pos_iff.2 (hne s hs)),
      ← sq_lt_sq₀ (norm_nonneg _) (norm_nonneg _),
      ← normSq_eq_norm_sq, ← normSq_eq_norm_sq, normSq_apply, normSq_apply]
    simp only [sub_re, ofReal_re, one_re, sub_im, ofReal_im, one_im, add_re, add_im]
    nlinarith
  have hφψ : ∀ s : ℂ, r < s.re → φ (ψ s) = s := fun s hs => by
    have := hne s hs
    have h2 : 1 - ψ s ≠ 0 := h1 _ (hψ s hs)
    have e : 1 - ψ s = 2 / (s - r + 1) := by simp only [ψ]; field_simp; ring
    have e' : 1 + ψ s = 2 * (s - r) / (s - r + 1) := by simp only [ψ]; field_simp; ring
    simp only [φ, e, e']; field_simp; ring
  refine ⟨fun s => G (ψ s) + log k, ?_, fun s hs => ?_⟩
  · refine DifferentiableOn.add_const _ ?_
    have : DifferentiableOn ℂ G (ball 0 1) := fun w hw =>
      (hG w hw).differentiableAt.differentiableWithinAt
    refine this.comp ?_ hψ
    exact ((differentiableOn_id.sub_const _).sub_const _).div
      ((differentiableOn_id.sub_const _).add_const _) hne
  · have := hk _ (hψ s hs)
    rw [exp_add, exp_log hk0, ← this, Function.comp, hφψ s hs, mul_left_comm, ← exp_add]
    simp

end HalfPlaneGrowth
