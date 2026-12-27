import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.MedianRay.IsBorelLaplaceSumRay

/-!
# The mean of two ray integrals is a median sum, and the series is modular resurgent

`raySeries G p K = K Σ bc(p,n) M_n w^n`, with `M_n` the moments of `G`. If `G` has a second
expansion `G(t) t^{p+2} = Σ b_m e^{-iλm/t}`, the median sum of this series across `arg = π/2` is
the mean of the ray integrals on the two sides of `w`, and the series is modular resurgent, with
the Stokes constants `2πi K b_m / Γ(-p)` at `iλm`.

Archimedean step: T2 isMedianSum_raySeries
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

section

variable {G : ℂ → ℂ} {p lam : ℝ} {b : ℕ → ℂ} {ℓ : ℕ}

/-- **The median sum** across `arg = π/2`. -/
theorem isMedianSum_raySeries (hG : RayDecay G) (hD : DualExp G p lam b) (hp : |p| ≤ ℓ)
    (hb : Summable fun m : ℕ => ‖b m‖ / (m : ℝ) ^ (ℓ + 1)) (K : ℂ) {w : ℂ} (hw : 0 < w.im)
    {b₁ b₂ : ℝ} (h1 : 0 < b₁) (h2 : b₁ < w.arg) (h3 : w.arg < b₂) (h4 : b₂ < π) :
    IsMedianSum (raySeries G p K) (π / 2) w
      ((K * ray G (p + 1) p b₁ w + K * ray G (p + 1) p b₂ w) / 2) := by
  have hw0 : w ≠ 0 := fun h0 => by simp [h0] at hw
  have hsmall : ∀ᶠ ε in 𝓝[>] (0 : ℝ), 0 < ε ∧ ε < w.arg - b₁ ∧ ε < b₂ - w.arg := by
    filter_upwards [self_mem_nhdsWithin, nhdsWithin_le_nhds (Iio_mem_nhds (sub_pos.2 h2)),
      nhdsWithin_le_nhds (Iio_mem_nhds (sub_pos.2 h3))] with ε e1 e2 e3 using ⟨e1, e2, e3⟩
  refine ⟨_, _, ?_, ?_, rfl⟩
  · filter_upwards [hsmall] with ε ⟨e1, e2, e3⟩
    have e4 := isBorelLaplaceSum_ray hG hD hp hb K (θ := π / 2 + ε) (β := w.arg - ε) hw0 (by ring)
      (by linarith) (by linarith) (by
        rw [sub_sub_cancel]
        exact (Real.sin_pos_of_pos_of_lt_pi e1 (by linarith)).ne')
    rwa [← ray_eq hG (p + 1) p h1 (show b₁ ≤ w.arg - ε by linarith) (by linarith) hw
      (.inl (by linarith))] at e4
  · filter_upwards [hsmall] with ε ⟨e1, e2, e3⟩
    have e4 := isBorelLaplaceSum_ray hG hD hp hb K (θ := π / 2 - ε) (β := w.arg + ε) hw0 (by ring)
      (by linarith) (by linarith) (by
        rw [sub_add_cancel_left, Real.sin_neg, neg_ne_zero]
        exact (Real.sin_pos_of_pos_of_lt_pi e1 (by linarith)).ne')
    rwa [ray_eq hG (p + 1) p (by linarith) (show w.arg + ε ≤ b₂ by linarith) h4 hw
      (.inr (by linarith))] at e4

end

end QOU.MassTheory.McSpiritRolenModularResurgence
