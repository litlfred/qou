import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.TendstoAmplitude

/-!
# Whitehead chains: `tendsto_amplitude_pow`

One step of the expansion of the coloured Jones polynomials of the Whitehead chains. The overview is
in `WhiteheadChains.lean`.

Archimedean step: T3 tendsto_amplitude_pow
-/

namespace QOU.Knot.WhiteheadChain

open Real Filter Topology QOU.Knot.FigureEightVolume QOU.Knot.WhiteheadInner
  ClausenFunctionMathlibFiller BlochWignerLobachevsky _root_.MathlibExt

/-- The amplitude, raised to the number of clasps. -/
theorem tendsto_amplitude_pow (p : ℕ) :
    Tendsto (fun N : ℕ => ((((ampB N * wid N) ^ p / Real.exp (2 * N / π * Cl_2 (π / 2)) ^ p : ℝ)) : ℂ))
      atTop (𝓝 ((1 / 2) ^ p)) := by
  have h := (Complex.continuous_ofReal.tendsto _).comp (tendsto_amplitude.pow p)
  have e : (((1 / 2 : ℝ) ^ p : ℝ) : ℂ) = (1 / 2) ^ p := by push_cast; ring
  rw [e] at h
  refine h.congr fun N => ?_
  simp only [Function.comp, div_pow]

end QOU.Knot.WhiteheadChain
