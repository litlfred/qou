import QOU.Transcendental.Observations.SpectralMeasure.AeNonneg

/-!
# SpectralMeasure: `gap`

One archimedean statement of `QOU.Transcendental.Observations.SpectralMeasure`.

Archimedean step: T3 gap
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.SpectralMeasure

open MeasureTheory Filter Topology Set InnerProductSpace
open scoped CompactlySupported
open QOU.Observations.CoulombFormAlgebra

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℂ V] [CompleteSpace V]
  {K : V →L[ℂ] V} {x : V} {ν : Measure ℝ}

local notation "⟪" x ", " y "⟫" => inner ℂ x y

variable (hK : IsSelfAdjoint K)
include hK

/-- **Spectral gap**: no mass where `K − t` is bounded below. -/
theorem gap (h : IsSpectral K x ν) {t ρ : ℝ} (hb : ∀ v : V, ρ * ‖v‖ ≤ ‖K v - t • v‖) :
    ∀ᵐ s ∂ν, ρ ≤ |s - t| := by
  let g : ℝ → ℝ := fun s => max 0 (ρ - |s - t|)
  have hg : Continuous g := by fun_prop
  have hl : Continuous fun s : ℝ => -t + 1 * s := by fun_prop
  rcases le_or_gt ρ 0 with hρ | hρ
  · exact Eventually.of_forall fun s => hρ.trans (abs_nonneg _)
  have h1 := hb (cfc g K x)
  have e : K (cfc g K x) - t • cfc g K x = cfc (fun s => (-t + 1 * s) * g s) K x := by
    rw [← cfc_mul_apply hl hg, cfc_linear hK]; simp [sub_eq_add_neg, add_comm]
  rw [e] at h1
  have h2 := pow_le_pow_left₀ (by positivity) h1 2
  rw [mul_pow, norm_cfc_sq h hg, norm_cfc_sq h (hl.fun_mul hg), ← integral_const_mul] at h2
  have hc : Continuous fun s => ρ ^ 2 * g s ^ 2 - ((-t + 1 * s) * g s) ^ 2 := by fun_prop
  have hs : ∀ s, 0 ≤ ρ ^ 2 * g s ^ 2 - ((-t + 1 * s) * g s) ^ 2 := by
    intro s
    rcases le_total ρ |s - t| with h' | h'
    · simp [g, max_eq_left (sub_nonpos.2 h')]
    · have : (-t + 1 * s) ^ 2 ≤ ρ ^ 2 := by
        rw [show -t + 1 * s = s - t by ring, ← sq_abs (s - t)]
        exact pow_le_pow_left₀ (abs_nonneg _) h' 2
      rw [mul_pow, ← sub_mul]
      exact mul_nonneg (by linarith) (sq_nonneg _)
  have h3 := ae_zero_of_integral h hc hs (by
    rw [integral_sub (h.integrable (by fun_prop)) (h.integrable (by fun_prop))]; linarith)
  filter_upwards [h3] with s h0
  by_contra hlt
  push_neg at hlt
  have hg0 : 0 < g s := lt_max_of_lt_right (sub_pos.2 hlt)
  have : (-t + 1 * s) ^ 2 < ρ ^ 2 := by
    rw [show -t + 1 * s = s - t by ring, ← sq_abs (s - t)]
    exact pow_lt_pow_left₀ hlt (abs_nonneg _) two_ne_zero
  have h5 : (ρ ^ 2 - (-t + 1 * s) ^ 2) * g s ^ 2 = 0 := by linarith [h0, mul_pow (-t + 1 * s) (g s) 2]
  have : 0 < (ρ ^ 2 - (-t + 1 * s) ^ 2) * g s ^ 2 := mul_pos (by linarith) (by positivity)
  linarith

end QOU.Transcendental.Observations.SpectralMeasure
