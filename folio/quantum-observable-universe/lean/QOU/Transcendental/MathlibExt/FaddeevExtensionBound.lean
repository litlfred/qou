import QOU.Transcendental.MathlibExt.FaddeevStateIntegral
import QOU.Transcendental.MathlibExt.FaddeevIntegral.KernelFamilyFaddeev
import QOU.Transcendental.MathlibExt.FaddeevIntegral.NormIntegrandLe
import QOU.Transcendental.MathlibExt.FaddeevIntegral.LineBelowEventually
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExpNegIntegralHeight
import QOU.Transcendental.MathlibExt.FaddeevIntegral.HalfPlaneValueEq
import QOU.Transcendental.MathlibExt.FaddeevIntegral.HalfPlaneValueAdd
import QOU.Transcendental.MathlibExt.FaddeevExtensionBound.StripBound
import QOU.Transcendental.MathlibExt.FaddeevExtensionBound.BoundOfStrip

/-!
# Bounds for the Faddeev function on vertical strips, locally uniform in `b`

-- Ref: [garoufalidis-wheeler-modular] §3.3 and §5.5.

On a strip `0 < x₀ ≤ Re w ≤ x₁`, `extension b w` is bounded for `Im w ≥ 0`, and is at most a
constant times the Gaussian `gauss b w` for `Im w ≤ 0`; the constant works for all `b` near `b₀`.

*Why.* Inside `0 < Re w < Re (b + b⁻¹)` the function is `e^{−I(w)}` with `I` Faddeev's integral, and
`|I(w)|` is bounded above any height, so `|e^{−I}|` is bounded above and below there. The inversion
relation turns the lower bound at `b + b⁻¹ − w` into the bound by the Gaussian. The shift equation
in `b` moves both bounds to the right, since its factors `1 − e^{±2πi b w}` are bounded.

Archimedean step: T3 extension_bound
-/

set_option autoImplicit false

namespace Complex.Faddeev

open Set Filter Topology MeasureTheory

/-- **The bounds on vertical strips**, locally uniform in `b`. -/
theorem extension_bound {b₀ : ℂ} (hb : 0 < b₀.re) {x₀ x₁ : ℝ} (h0 : 0 < x₀) :
    ∃ C > 0, ∀ᶠ b in 𝓝 b₀, ∀ w : ℂ, x₀ ≤ w.re → w.re ≤ x₁ →
      (0 ≤ w.im → ‖extension b w‖ ≤ C) ∧ (w.im ≤ 0 → ‖extension b w‖ ≤ C * ‖gauss b w‖) := by
  have hre : ∀ᶠ b : ℂ in 𝓝 b₀, 0 < b.re :=
    continuous_re.continuousAt.eventually (lt_mem_nhds hb)
  have hg0 : ∀ b w, gauss b w ≠ 0 := fun b w => exp_ne_zero _
  have hval : ∀ {b w : ℂ}, 0 < b.re → 0 < w.re → extension b w = halfPlaneValue b w := by
    intro b w hb hw
    rw [extension_eq hb (m := 0) (by simpa using hw) (by simp), shiftLeft]
    simp
  have hstep : ∀ {b w : ℂ}, 0 < b.re → 0 < w.re →
      extension b (w + b) = (1 - exp (2 * Real.pi * I * (b * w))) * extension b w := by
    intro b w hb hw
    rw [hval hb hw, hval hb (by rw [add_re]; positivity), halfPlaneValue_add hb hw, expMul,
      show w * (2 * Real.pi * I * b) = 2 * Real.pi * I * (b * w) by ring]
  have hg : ∀ {b : ℂ}, 0 < b.re → ∀ w,
      gauss b (w + b) = -exp (2 * Real.pi * I * (b * w)) * gauss b w := by
    intro b hb w
    have hb0 : b ≠ 0 := by rintro rfl; simp at hb
    unfold gauss
    rw [← neg_one_mul, ← exp_pi_mul_I, ← exp_add, ← exp_add]
    refine exp_eq_exp_iff_exists_int.2 ⟨-1, ?_⟩
    push_cast; field_simp; ring
  obtain ⟨C₁, h1⟩ := bound_of_strip (φ := extension) hb (σ := 1) (Or.inl rfl)
    (hre.mono fun b hb w hw => by rw [hstep hb hw]; simp)
    (fun δ hδ Y => by
      obtain ⟨C, hC⟩ := strip_bound hb hδ Y
      exact ⟨C, hC.mono fun b hC w a1 a2 a3 => (hC w a1 a2).1 (by linarith)⟩) h0 x₁ 0
  obtain ⟨C₂, h2⟩ := bound_of_strip (φ := fun b w => extension b w / gauss b w) hb (σ := -1)
    (Or.inr rfl)
    (hre.mono fun b hb w hw => by
      have hE := exp_ne_zero (2 * Real.pi * I * (b * w))
      have hG : gauss b w ≠ 0 := exp_ne_zero _
      simp only
      rw [hstep hb hw, hg hb, show ((-1 : ℝ) : ℂ) * (2 * Real.pi * I * (b * w)) =
        -(2 * Real.pi * I * (b * w)) by push_cast; ring, exp_neg]
      field_simp; ring)
    (fun δ hδ Y => by
      obtain ⟨C, hC⟩ := strip_bound hb hδ Y
      refine ⟨C, hC.mono fun b hC w a1 a2 a3 => ?_⟩
      rw [norm_div, div_le_iff₀ (norm_pos_iff.2 (hg0 b w))]
      exact (hC w a1 a2).2 (by linarith)) h0 x₁ 0
  refine ⟨max 1 (max C₁ C₂), lt_max_of_lt_left one_pos, ?_⟩
  filter_upwards [h1, h2] with b h1 h2 w a1 a2
  refine ⟨fun h => (h1 w a1 a2 (by linarith)).trans ((le_max_left _ _).trans (le_max_right _ _)),
    fun h => ?_⟩
  have h3 := h2 w a1 a2 (by linarith)
  rw [norm_div, div_le_iff₀ (norm_pos_iff.2 (hg0 b w))] at h3
  exact h3.trans (mul_le_mul_of_nonneg_right ((le_max_right _ _).trans (le_max_right _ _))
    (norm_nonneg _))

end Complex.Faddeev
