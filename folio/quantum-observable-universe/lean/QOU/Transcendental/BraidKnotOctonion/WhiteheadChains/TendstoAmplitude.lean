import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.AmpBPos
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.TendstoLogAmpB

/-!
# Whitehead chains: `tendsto_amplitude`

One step of the expansion of the coloured Jones polynomials of the Whitehead chains. The overview is
in `WhiteheadChains.lean`.

Archimedean step: T3 tendsto_amplitude
-/

namespace QOU.Knot.WhiteheadChain

open Real Filter Topology QOU.Knot.FigureEightVolume QOU.Knot.WhiteheadInner
  ClausenFunctionMathlibFiller BlochWignerLobachevsky _root_.MathlibExt

/-- **The size of the largest inner sum**: `B_N √(N/2) ~ ½ exp((2N/π) Cl₂(π/2))`. -/
theorem tendsto_amplitude :
    Tendsto (fun N : ℕ => ampB N * wid N / Real.exp (2 * N / π * Cl_2 (π / 2))) atTop (𝓝 (1 / 2)) := by
  have h := (Real.continuous_exp.tendsto 0).comp tendsto_log_ampB
  rw [Real.exp_zero] at h
  have h2 := h.div_const 2
  refine h2.congr' ?_
  filter_upwards [eventually_ge_atTop 1] with N hN
  have hNpos : (0:ℝ) < N := by exact_mod_cast hN
  simp only [Function.comp]
  have hw : wid N = Real.exp (Real.log (2 * N) / 2) / 2 := by
    rw [← Real.log_sqrt (by positivity), Real.exp_log (Real.sqrt_pos.mpr (by positivity))]
    unfold wid
    rw [show (N : ℝ) / 2 = 2 * N / 2 ^ 2 by ring, Real.sqrt_div' _ (by norm_num),
      Real.sqrt_sq (by norm_num)]
  rw [hw, Real.exp_sub, Real.exp_sub, Real.exp_log (ampB_pos N)]
  field_simp

end QOU.Knot.WhiteheadChain
