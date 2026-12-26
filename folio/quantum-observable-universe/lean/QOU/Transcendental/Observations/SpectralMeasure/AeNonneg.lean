import QOU.Transcendental.Observations.SpectralMeasure.AeZeroOfIntegral

/-!
# SpectralMeasure: `ae_nonneg`

One archimedean statement of `QOU.Transcendental.Observations.SpectralMeasure`.

Archimedean step: T3 ae_nonneg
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

/-- A lower bound for a linear function of `K` holds almost everywhere on the spectral side. -/
theorem ae_nonneg (h : IsSpectral K x ν) {a b : ℝ}
    (hab : ∀ v : V, 0 ≤ a * ‖v‖ ^ 2 + b * (⟪v, K v⟫).re) : ∀ᵐ s ∂ν, 0 ≤ a + b * s := by
  let g : ℝ → ℝ := fun s => max 0 (-(a + b * s))
  have hg : Continuous g := by fun_prop
  have hl : Continuous fun s : ℝ => a + b * s := by fun_prop
  have h1 := hab (cfc g K x)
  have h2 : a * ‖cfc g K x‖ ^ 2 + b * (⟪cfc g K x, K (cfc g K x)⟫).re
      = ∫ s, g s * ((a + b * s) * g s) ∂ν := by
    rw [h.integral_eq _ (hg.fun_mul (hl.fun_mul hg)), ← cfc_mul_apply hg (hl.fun_mul hg),
      ← cfc_mul_apply hl hg, ← cfc_adj, cfc_linear hK, inner_add_right, Complex.add_re,
      ← Complex.coe_smul, ← Complex.coe_smul, inner_smul_right, inner_smul_right,
      Complex.re_ofReal_mul, Complex.re_ofReal_mul]
    congr 2
    exact (inner_self_eq_norm_sq (𝕜 := ℂ) _).symm
  rw [h2] at h1
  have h3 : ∀ s, g s * ((a + b * s) * g s) = -(g s ^ 3) := by
    intro s
    rcases le_total 0 (a + b * s) with h' | h'
    · simp only [g, max_eq_left (neg_nonpos.2 h')]; ring
    · simp only [g, max_eq_right (neg_nonneg.2 h')]; ring
  simp only [h3, integral_neg] at h1
  have h4 := ae_zero_of_integral h (hg.pow 3) (fun s => pow_nonneg (le_max_left _ _) 3)
    (by simp only [Pi.pow_apply]; linarith)
  filter_upwards [h4] with s hs
  have : g s = 0 := pow_eq_zero_iff three_ne_zero |>.1 hs
  have := le_max_right 0 (-(a + b * s))
  simp only [g] at *
  linarith

end QOU.Transcendental.Observations.SpectralMeasure
