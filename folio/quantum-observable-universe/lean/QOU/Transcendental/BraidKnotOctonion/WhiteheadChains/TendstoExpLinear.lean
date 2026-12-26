import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains

/-!
# Whitehead chains: `tendsto_exp_linear`

One step of the expansion of the coloured Jones polynomials of the Whitehead chains. The overview is
in `WhiteheadChains.lean`.

Archimedean step: T3 tendsto_exp_linear
-/

namespace QOU.Knot.WhiteheadChain

open Real Filter Topology QOU.Knot.FigureEightVolume QOU.Knot.WhiteheadInner
  ClausenFunctionMathlibFiller BlochWignerLobachevsky _root_.MathlibExt

theorem tendsto_exp_linear {c : ℝ} (hc : 0 < c) :
    Tendsto (fun N : ℕ => (N : ℝ) * Real.exp (-(c * N))) atTop (𝓝 0) := by
  have h := (tendsto_pow_mul_exp_neg_atTop_nhds_zero 1).comp
    (tendsto_natCast_atTop_atTop.const_mul_atTop hc : Tendsto (fun N : ℕ => c * (N : ℝ)) atTop atTop)
  have h2 := h.const_mul c⁻¹
  rw [mul_zero] at h2
  refine h2.congr fun N => ?_
  simp only [Function.comp, pow_one]
  field_simp

end QOU.Knot.WhiteheadChain
