import QOU.Transcendental.HyperbolicVolume.MaxVolume.BlochDOmegaPos

set_option autoImplicit false

/-!
# The maximal volume of an ideal tetrahedron: `abs_blochD_le`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.MaxVolume`.

Archimedean step: T3 `abs_blochD_le`
-/

open MeasureTheory Complex QOU.FluidDynamics QOU.Archimedean.FiveTermProof
open scoped Real

namespace QOU.HyperbolicVolume
open IdealTetrahedronConcavity BlochWignerLobachevsky ClausenFunctionMathlibFiller

/-- **`|D(z)| ≤ D(e^{iπ/3})` for every `z`.** -/
theorem abs_blochD_le (z : ℂ) : |blochD z| ≤ blochD ωReg := by
  rcases lt_trichotomy z.im 0 with h | h | h
  · have hc : 0 < ((starRingEnd ℂ) z).im := by simpa using h
    have := blochD_pos' hc
    rw [blochD_conj] at this
    rw [abs_of_neg (by linarith), ← neg_neg (blochD z), ← blochD_conj (z := z) , neg_neg,
      blochD_eq_volChart hc, blochD_ω]
    exact volChart_isMaxOn_regular (anglePair_mem hc)
  · have hz : z = (z.re : ℂ) := Complex.ext (by simp) (by simp [h])
    rw [hz, blochD_ofReal, abs_zero]; exact blochD_ω_pos.le
  · rw [abs_of_pos (blochD_pos' h), blochD_eq_volChart h, blochD_ω]
    exact volChart_isMaxOn_regular (anglePair_mem h)

end QOU.HyperbolicVolume
