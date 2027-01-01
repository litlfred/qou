import QOU.Transcendental.Nuclear.FccPairEnergy.Walk
import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.CubicAndTetrahedral.TendstoGreenFcc

/-!
# Coulomb's law at large distance

Part of `QOU.Transcendental.Nuclear.FccPairEnergy`. Beans qou-jzsq and qou-nkm8.

Archimedean step: T3 tendsto_fccG
-/

set_option autoImplicit false

namespace QOU.Transcendental.Nuclear.FccPairEnergy

open MeasureTheory Filter Topology Real LatticeWalk LatticeWalk.Decay

/-- **Coulomb's law at large distance.** On the lattice `|v| · fccG v → 3/(2π)`. -/
theorem tendsto_fccG :
    Tendsto (fun n => √((fccPos n 0 : ℝ) ^ 2 + fccPos n 1 ^ 2 + fccPos n 2 ^ 2) * fccG (fccPos n))
      cofinite (𝓝 (3 / (2 * π))) := by
  have h := LatticeWalk.Decay.tendsto_green_fcc.const_mul 12
  rw [show 12 * (1 / (8 * π)) = 3 / (2 * π) by field_simp; norm_num] at h
  refine h.congr fun n => ?_
  rw [fccG_fccPos]; ring

end QOU.Transcendental.Nuclear.FccPairEnergy
