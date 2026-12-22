import QOU.Transcendental.BraidKnotOctonion.FigureEightComplexVolume.A₂Im
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolume
import BraidKnotOctonion.NeumannZagierParity
import Mathlib.Analysis.SpecialFunctions.Sqrt

/-!
# `FigureEightComplexVolume`, step 4 of 4: `nzPoly₄₁_even`

Split from `QOU.Transcendental.BraidKnotOctonion.FigureEightComplexVolume` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 nzPoly₄₁_even
-/


namespace QOU.Knot.FigureEightComplexVolume

open QOU.Knot.FigureEightVolume
open scoped Real


theorem nzPoly₄₁_even : nzPoly₄₁.comp (-Polynomial.X) = nzPoly₄₁ := by
  simp [nzPoly₄₁, Polynomial.comp, pow_two]

/-- The concrete leading potential instantiates the NZ even-potential class —
    the parity hypothesis is genuinely satisfied (not fabricated: `Φ₄₁` IS even).
    This is the §3b-cond parity class of `NeumannZagierParity`, NOT the keystone
    conjecture; no `SDeformedVolumeChannel` instance is produced. -/
-- Ref: [neumann-zagier1985] §4, Lemma 4.1(b) (parity of the deformed cusp potential)
noncomputable instance : QOU.Knot.NeumannZagierParity.NeumannZagierEvenPotential ℝ where
  potential := nzPoly₄₁
  even_potential := nzPoly₄₁_even


end QOU.Knot.FigureEightComplexVolume
