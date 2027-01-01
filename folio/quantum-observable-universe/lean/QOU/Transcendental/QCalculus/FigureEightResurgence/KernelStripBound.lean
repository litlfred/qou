import QOU.Transcendental.MathlibExt.FaddeevStateKernel
import QOU.Transcendental.MathlibExt.FaddeevExtensionBound
import QOU.Transcendental.QCalculus.FigureEightResurgence.Defs

/-!
# Decay of the integrand on vertical strips

One step of the chain in `FigureEightResurgence.lean`.

The bounds of the quantum dilogarithm on a strip, inserted into the integrand.

Archimedean step: T3 kernel_strip_bound
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- The integrand decays like `e^{−2π(Q/2 − x)|y|}` at `x + iy`, uniformly for `x` in a compact interval. -/
theorem kernel_strip_bound {b : ℝ} (hb : 0 < b) {x₀ x₁ : ℝ} (h0 : 0 < x₀) :
    ∃ K, 0 < K ∧ ∀ x y : ℝ, x₀ ≤ x → x ≤ x₁ → ‖Complex.Faddeev.stateKernel b 0 (x + y * I)‖ ≤
      K * Real.exp (-(2 * Real.pi * ((b + b⁻¹) / 2 - x) * |y|)) := by
  have Q : ((b : ℂ) + (b : ℂ)⁻¹) = ((b + b⁻¹ : ℝ) : ℂ) := by push_cast; rfl
  obtain ⟨C, hC, hE⟩ := Complex.Faddeev.extension_bound (b₀ := b) (by simpa using hb) (x₀ := x₀) (x₁ := x₁) h0
  replace hE := hE.self_of_nhds
  have k : ∀ x : ℝ, Complex.Faddeev.kernelConst b 0 x = Complex.Faddeev.kernelConst b 0 0 := fun x => by
    rw [Complex.Faddeev.kernelConst, Complex.Faddeev.kernelConst, Q, ofReal_im]; simp
  refine ⟨C ^ 2 * Complex.Faddeev.kernelConst b 0 0, ?_, fun x y x1 x2 => ?_⟩
  · unfold Complex.Faddeev.kernelConst; positivity
  obtain ⟨e1, e2⟩ := hE (x + y * I) (by simpa using x1) (by simpa using x2)
  rw [← k x]
  exact Complex.Faddeev.stateKernel_le (by rw [Q, ofReal_re]; simp) (by simpa using e1) (by simpa using e2)

end QOU.QCalculus.FigureEightResurgence
