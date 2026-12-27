import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.AmpBPos
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.WidPos
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.InnerSumNear

/-!
# Whitehead chains: `nrm_near`

One step of the expansion of the coloured Jones polynomials of the Whitehead chains. The overview is
in `WhiteheadChains.lean`.

Archimedean step: T3 nrm_near
-/

namespace QOU.Knot.WhiteheadChain

open Real Filter Topology QOU.Knot.FigureEightVolume QOU.Knot.WhiteheadInner
  ClausenFunctionMathlibFiller BlochWignerLobachevsky _root_.MathlibExt

theorem nrm_near : ∀ᶠ N : ℕ in atTop, ∀ n < N,
    |nrm N n - whiteheadGaussianProfile N n| ≤ eps N * whiteheadGaussianProfile N n + tau N := by
  filter_upwards [innerSum_near, eventually_ge_atTop 1] with N h hN n hn
  have hw := wid_pos hN
  have hB := ampB_pos N
  have := h n hn
  have e : nrm N n - whiteheadGaussianProfile N n
      = (innerSum N n - ampB N * wid N * whiteheadGaussianProfile N n) / (ampB N * wid N) := by
    unfold nrm; field_simp
  rw [e, abs_div, abs_of_pos (by positivity : 0 < ampB N * wid N), div_le_iff₀ (by positivity)]
  linarith

end QOU.Knot.WhiteheadChain
