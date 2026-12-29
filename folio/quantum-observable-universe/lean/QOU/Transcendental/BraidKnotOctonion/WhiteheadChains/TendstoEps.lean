import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.RootPow
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.TendstoRoot
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.TendstoExpLinearPrime

/-!
# Whitehead chains: `tendsto_eps`

One step of the expansion of the coloured Jones polynomials of the Whitehead chains. The overview is
in `WhiteheadChains.lean`.

Archimedean step: T3 tendsto_eps
-/

namespace QOU.Knot.WhiteheadChain

open Real Filter Topology QOU.Knot.FigureEightVolume QOU.Knot.WhiteheadInner
  ClausenFunctionMathlibFiller BlochWignerLobachevsky _root_.MathlibExt

theorem tendsto_eps : Tendsto eps atTop (𝓝 0) := by
  have h1 : Tendsto (fun N : ℕ => Real.exp ((8 * π + 1440 * π ^ 2) * ((N : ℝ) ^ ((1 : ℝ) / 5))⁻¹) - 1)
      atTop (𝓝 0) := by
    have h := (tendsto_inv_atTop_zero.comp tendsto_root).const_mul (8 * π + 1440 * π ^ 2)
    rw [mul_zero] at h
    have := ((Real.continuous_exp.tendsto 0).comp h).sub_const 1
    simpa using this
  have h2 : Tendsto (fun N : ℕ => winF N (rad N)) atTop (𝓝 0) := by
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds h1
      (Eventually.of_forall fun N => winF_nonneg N (by unfold rad; positivity)) ?_
    filter_upwards [tendsto_root.eventually (eventually_ge_atTop 1)] with N h
    unfold winF rad
    exact sub_le_sub_right (Real.exp_le_exp.mpr (delta_le h (root_pow N))) 1
  have h3 := tendsto_exp_linear' (c := π / 2) (by positivity)
  have := (h2.const_mul 2).add (h3.const_mul 3)
  simp only [mul_zero, add_zero] at this
  refine this.congr fun N => ?_
  unfold eps
  ring_nf

end QOU.Knot.WhiteheadChain
