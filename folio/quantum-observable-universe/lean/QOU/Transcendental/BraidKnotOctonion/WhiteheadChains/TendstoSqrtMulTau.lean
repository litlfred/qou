import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.TauNonneg
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.WidPos
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.RootPow
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.TendstoRoot
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.TendstoExpLinear
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.SqrtEqWid

/-!
# Whitehead chains: `tendsto_sqrt_mul_tau`

One step of the expansion of the coloured Jones polynomials of the Whitehead chains. The overview is
in `WhiteheadChains.lean`.

Archimedean step: T3 tendsto_sqrt_mul_tau
-/

namespace QOU.Knot.WhiteheadChain

open Real Filter Topology QOU.Knot.FigureEightVolume QOU.Knot.WhiteheadInner
  ClausenFunctionMathlibFiller BlochWignerLobachevsky _root_.MathlibExt

theorem tendsto_sqrt_mul_tau : Tendsto (fun N : ℕ => Real.sqrt N * tau N) atTop (𝓝 0) := by
  have h1 : Tendsto (fun N : ℕ => Real.sqrt 2 * tailProf ((N : ℝ) ^ ((1 : ℝ) / 5))
      + 4 * ((N : ℝ) * Real.exp (-(π / 24 * N)))) atTop (𝓝 0) := by
    have := ((tendsto_tailProf.comp tendsto_root).const_mul (Real.sqrt 2)).add
      ((tendsto_exp_linear (c := π / 24) (by positivity)).const_mul 4)
    simpa using this
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds h1
    (Eventually.of_forall fun N => mul_nonneg (Real.sqrt_nonneg _) (tau_nonneg N)) ?_
  filter_upwards [tendsto_root.eventually (eventually_ge_atTop 1), eventually_ge_atTop 4]
    with N h hN
  have ht := two_mul_tailF_le hN h (root_pow N)
  have hw := wid_pos (show 1 ≤ N by omega)
  have hF := tailF_nonneg N (rad N)
  have hN1 : (1 : ℝ) ≤ N := by exact_mod_cast (show 1 ≤ N by omega)
  have hsN : Real.sqrt N ≤ N := by
    rw [Real.sqrt_le_left (by positivity)]; nlinarith
  unfold tau
  rw [mul_add]
  refine add_le_add ?_ ?_
  · rw [sqrt_eq_wid]
    have e : Real.sqrt 2 * wid N * (N * tailF N (rad N) / wid N)
        = Real.sqrt 2 * (N * tailF N (rad N)) := by field_simp
    rw [e]
    refine mul_le_mul_of_nonneg_left ?_ (Real.sqrt_nonneg _)
    have : 0 ≤ (N : ℝ) * tailF N (rad N) := by positivity
    unfold rad at this ⊢
    linarith
  · have e : -(π * (N : ℝ) / 24) = -(π / 24 * N) := by ring
    rw [e]
    have := mul_le_mul_of_nonneg_right hsN (Real.exp_pos (-(π / 24 * (N : ℝ)))).le
    linarith

end QOU.Knot.WhiteheadChain
