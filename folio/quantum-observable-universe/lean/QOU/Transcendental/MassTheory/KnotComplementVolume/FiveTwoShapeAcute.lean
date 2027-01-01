import QOU.Transcendental.MassTheory.KnotComplementVolume.QuotientVolumeFigureEight

/-!
# `KnotComplementVolume`, step 7 of 9: `fiveTwoShape_acute`

Split from `QOU.Transcendental.MassTheory.KnotComplementVolume` so that each module carries one archimedean
step (strangler ratchet `transcendental-per-theorem`, `qou-lean-rules` §7e). The group theory
(Riley's generators, relations, presented groups and holonomies over a commutative ring) is
in `QOU.Core.RileyKnotGroups`; the file's overview is in `KnotComplementVolume.lean`.

Archimedean step: T2 fiveTwoShape_acute
-/

namespace QOU.Archimedean.KnotComplementVolume

open MeasureTheory Set
open QOU.Core.MobiusDivisionRing QOU.Core.RileyParabolicRepresentation
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicMobius
open QOU.Archimedean.HyperbolicManifoldVolume
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

attribute [local instance] mobiusAction

open QOU.Knot.FiveTwoVolume in
/-- **The three dihedral angles of the `5₂` shape are acute.** -/
theorem fiveTwoShape_acute :
    tetAngle₁ fiveTwoShape < Real.pi / 2 ∧ tetAngle₂ fiveTwoShape < Real.pi / 2 ∧
      tetAngle₃ fiveTwoShape < Real.pi / 2 := by
  set S := saddle
  have hre : 2 * fiveTwoShape.re = 2 - S.t := S.two_re
  have ht0 := S.ht0
  have ht1 := S.ht1
  have hns : Complex.normSq fiveTwoShape * S.t = 1 := by
    have h := congrArg Complex.re S.hprod
    rw [Complex.mul_conj] at h
    simp only [Complex.ofReal_mul, Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im, mul_zero, sub_zero] at h
    exact h
  have hz : fiveTwoShape ≠ 0 := S.ne_zero
  have hnpos : 0 < Complex.normSq fiveTwoShape := Complex.normSq_pos.mpr hz
  refine ⟨?_, ?_, ?_⟩
  · unfold tetAngle₁
    exact Complex.arg_lt_pi_div_two_iff.mpr (Or.inl (by linarith))
  · unfold tetAngle₂
    refine Complex.arg_lt_pi_div_two_iff.mpr (Or.inl ?_)
    rw [one_div, Complex.inv_re]
    apply div_pos
    · simp; linarith
    · exact Complex.normSq_pos.mpr S.one_sub_ne_zero
  · unfold tetAngle₃
    refine Complex.arg_lt_pi_div_two_iff.mpr (Or.inl ?_)
    rw [Complex.sub_re, Complex.one_re, one_div, Complex.inv_re, sub_pos,
      div_lt_one hnpos]
    -- `Re y₁ = 1 − t/2 < 1 < 1/t = |y₁|²`
    have : 1 < Complex.normSq fiveTwoShape := by
      by_contra hle
      push_neg at hle
      nlinarith
    linarith

end QOU.Archimedean.KnotComplementVolume
