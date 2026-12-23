/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.QCalculus.ComplexDilogarithmDeriv.HasDerivAtCLiTwoExtPrime

/-!
# The derivative of the dilogarithm, with its value at `0`

`Li₂' z` is the number `D` with `D z = -log (1 - z)` for `z ≠ 0`, and `Li₂' 0 = 1`.

Archimedean step: T1 exists_hasDerivAt_cLiTwoExt
-/

set_option autoImplicit false

namespace QOU.MathlibExt

/-- Off the cut `[1, ∞)` the dilogarithm has a derivative `D` with `D z = -log (1 - z)`, and
`D = 1` at `z = 0`. -/
theorem exists_hasDerivAt_cLiTwoExt {z : ℂ} (hz : 1 - z ∈ Complex.slitPlane) :
    ∃ D : ℂ, HasDerivAt cLiTwoExt D z ∧ D * z = -Complex.log (1 - z) ∧ (z = 0 → D = 1) := by
  rcases eq_or_ne z 0 with rfl | h0
  · refine ⟨_, hasDerivAt_cLiTwoExt (one_sub_mem_slitPlane_iff.1 hz), by simp, fun _ => by simp⟩
  · exact ⟨_, hasDerivAt_cLiTwoExt' (one_sub_mem_slitPlane_iff.1 hz) h0,
      by rw [neg_mul, div_mul_cancel₀ _ h0], fun h => absurd h h0⟩

end QOU.MathlibExt
