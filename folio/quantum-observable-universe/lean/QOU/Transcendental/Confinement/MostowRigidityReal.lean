/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Confinement.MostowRigidity
import QOU.Transcendental.BraidKnotOctonion.Clausen
import QOU.Transcendental.BraidKnotOctonion.Clausen.HasDerivAtCl2
import QOU.Transcendental.BraidKnotOctonion.ClausenValueBounds
import QOU.Transcendental.BraidKnotOctonion.ClausenValueBounds.AbsVOL41SubDecimalLt
import QOU.Transcendental.BraidKnotOctonion.FiveTwoVolumeChord
import QOU.Transcendental.BraidKnotOctonion.BlochWignerPositive
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# Transcendental Clausen & Bloch–Wigner Instances for `MostowRigidity`

Supplies the exact Clausen (`VOL_4_1 = 2 · Cl₂(π/3)`) and Bloch–Wigner (`VOL_5_2 = 3 · D(y₁)`)
instances `MostowRigidity.figureEight` and `MostowRigidity.knot5_2`, together with the strict
monotone chain `volumeInvariant Unknot < volumeInvariant FigureEight < volumeInvariant Knot5_2`
(`epic qou-dk7p`).

-- Ref: [mostow1968]
-- Ref: [thurston1978]
-- Ref: [neumann-zagier1985]
-/

set_option autoImplicit false
set_option linter.dupNamespace false

namespace QOU.Encounter.MostowRigidity

/-- **Concrete instance: figure-eight knot complement** (`4_1`), keyed on the exact constant
`QOU.Knot.FigureEightVolume.VOL_4_1 = 2 · Cl₂(π/3)`.

-- Ref: [thurston1978] -/
noncomputable instance figureEight : MostowRigidity FigureEight where
  volume := QOU.Knot.FigureEightVolume.VOL_4_1
  volume_nonneg := by
    have := QOU.Knot.Cl_2_pi_div_three_pos
    show (0 : ℝ) ≤ 2 * ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3)
    linarith

/-- **Volume comparison: unknot < figure-eight**. -/
theorem unknot_volume_lt_figureEight_volume :
    volumeInvariant Unknot < volumeInvariant FigureEight := by
  have := QOU.Knot.Cl_2_pi_div_three_pos
  show (0 : ℝ) < 2 * ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3)
  linarith

/-- **Concrete instance: `5_2` knot complement**, keyed on the exact constant
`QOU.Knot.FiveTwoVolume.VOL_5_2 = 3 · D(fiveTwoShape)`. -/
noncomputable instance knot5_2 : MostowRigidity Knot5_2 where
  volume := QOU.Knot.FiveTwoVolume.VOL_5_2
  volume_nonneg := by
    show (0 : ℝ) ≤ 3 * BlochWignerLobachevsky.BlochWigner_lob QOU.Knot.FiveTwoVolume.fiveTwoShape
    have := QOU.Archimedean.BlochWignerPositive.blochWigner_lob_pos
      QOU.Knot.FiveTwoVolume.fiveTwoShape_im_pos
    linarith

/-- **Volume comparison: figure-eight < 5_2**. -/
theorem figureEight_volume_lt_knot5_2_volume :
    volumeInvariant FigureEight < volumeInvariant Knot5_2 := by
  show QOU.Knot.FigureEightVolume.VOL_4_1 < QOU.Knot.FiveTwoVolume.VOL_5_2
  exact QOU.Knot.FiveTwoVolumeChord.VOL_4_1_lt_VOL_5_2

end QOU.Encounter.MostowRigidity
