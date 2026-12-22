import QOU.Transcendental.BraidKnotOctonion.FiveTwoVolumeConstant.FiveTwoShapeCubic

/-!
# `FiveTwoVolumeConstant`, step 3 of 18: `VOL_5_2_eq_dilog`

Split from `QOU.Transcendental.BraidKnotOctonion.FiveTwoVolumeConstant` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 VOL_5_2_eq_dilog
-/

namespace QOU.Knot.FiveTwoVolume

open Real Complex QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.QBeta.FiveTwoComplexPentagon

/-! ### The constant -/

/-- **`VOL_5_2`, exactly** — three ideal tetrahedra of shape `y₁`, in the
Lobachevsky (angle) form.

Defined, not derived: this is the exact transcendental target that `VOL_4_1`'s
`qou-yf47` repair established as the corpus's convention.  The identification
with the hyperbolic volume of `S³ ∖ 5₂` is cited, not proved — see the module
header. -/
noncomputable def VOL_5_2 : ℝ := 3 * BlochWigner_lob fiveTwoShape

/-- **The dilogarithm form of `VOL_5_2`.**

Immediate from `KummerRadial.kummer` at `y₁`.  Before Kummer this equation could
not have been written down: `BlochWigner_lob` is built from `arg`s and
`BlochWignerLobachevsky.lean` explicitly forbade transporting dilogarithm facts
onto it.  That prohibition is now lifted on `{Im z > 0}`, and `y₁` is there. -/
theorem VOL_5_2_eq_dilog :
    VOL_5_2 = 3 * ((QOU.MathlibExt.cLiTwoExt fiveTwoShape).im
      + Real.log ‖fiveTwoShape‖ * Complex.arg (1 - fiveTwoShape)) := by
  unfold VOL_5_2
  rw [QOU.Knot.KummerRadial.kummer fiveTwoShape_im_pos]

end QOU.Knot.FiveTwoVolume
