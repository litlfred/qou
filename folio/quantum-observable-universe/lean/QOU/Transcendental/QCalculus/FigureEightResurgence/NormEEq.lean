import QOU.Transcendental.QCalculus.FigureEightResurgence.Defs

/-!
# The size of the two nomes

One step of the chain in `FigureEightResurgence.lean`.

`|e^{2πiz}| = e^{−2π Im z}`.

Archimedean step: T3 norm_e_eq
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- `|e(τ)|` and `|e(−1/τ)|` in terms of `Im τ`. -/
theorem norm_e_eq (τ : ℂ) : ‖e τ‖ = Real.exp (-(2 * Real.pi * τ.im)) ∧
    ‖e (-1 / τ)‖ = Real.exp (-(2 * Real.pi * (τ.im / normSq τ))) := by
  have k : ∀ z : ℂ, ‖e z‖ = Real.exp (-(2 * Real.pi * z.im)) := fun z => by
    unfold e
    rw [norm_exp, show (2 * Real.pi * I * z : ℂ) = ((2 * Real.pi : ℝ) : ℂ) * (I * z) by push_cast; ring,
      re_ofReal_mul, I_mul_re]
    ring_nf
  refine ⟨k τ, ?_⟩
  rw [k, div_im]
  simp [neg_div]

end QOU.QCalculus.FigureEightResurgence
