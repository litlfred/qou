import QOU.Transcendental.Nuclear.EigenphaseQuantization.PhaseQuantized
import QOU.Transcendental.Nuclear.EigenphaseQuantization

/-!
# `EigenphaseQuantization`, step 6 of 6: `braid_eigenphase_quantized`

Split from `QOU.Transcendental.Nuclear.EigenphaseQuantization` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 braid_eigenphase_quantized
-/

set_option autoImplicit false

namespace QOU.QBeta.EigenphaseQuantization

open Real

/-- **The corpus's Part-1 conclusion, as one theorem.**  A `q`-uniform
braid-image eigenphase on `V_(2,1)` — i.e. one whose character is a constant
integer — lies in `{0, π/3, π/2, 2π/3, π}`.

This is the `d = 2` case and it needs no Kronecker step; see the section
docstring above. -/
theorem braid_eigenphase_quantized {α : ℝ} {c : ℤ}
    (hmem : α ∈ Set.Icc 0 π) (h : 2 * Real.cos α = (c : ℝ)) :
    α = 0 ∨ α = π/3 ∨ α = π/2 ∨ α = 2*π/3 ∨ α = π :=
  phase_quantized hmem (two_cos_eq_int_cases h)

end QOU.QBeta.EigenphaseQuantization
