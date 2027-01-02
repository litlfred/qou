import QOU.Transcendental.MassTheory.RingMassLinkingThreeStrand.HasDerivAtTraceR

/-!
# `RingMassLinkingThreeStrand`, step 4 of 5: `hasDerivAt_massR`

Split from `QOU.Transcendental.MassTheory.RingMassLinkingThreeStrand` so that each module carries one archimedean step
(issue #12834). The file's overview is in `RingMassLinkingThreeStrand.lean`.

Archimedean step: T3 hasDerivAt_massR
-/

namespace QOU.Transcendental.MassTheory.RingMassLinkingThreeStrand

open QOU.Observations.RingMassLinkingThreeStrand QOU.QBeta.WeightSpaceMarkov
/-- **The ring mass has derivative `m1 w` at `q = 1`.** -/
theorem hasDerivAt_massR (w : List Letter) : HasDerivAt (massR w) (m1 w) 1 := by
  have hb : HasDerivAt (fun q : ℝ => q + q⁻¹) 0 1 := by
    have := (hasDerivAt_id (1 : ℝ)).add (hasDerivAt_inv (one_ne_zero : (1 : ℝ) ≠ 0))
    have h2 : HasDerivAt (id + fun y : ℝ => y⁻¹) 0 1 := by simpa using this
    exact h2
  have hb3 := hb.pow 3
  have hb2 := hb.pow 2
  have hb2ne : ((1 : ℝ) + 1⁻¹) ^ 2 ≠ 0 := by norm_num
  have hy21 := (hasDerivAt_const (1 : ℝ) (1 : ℝ)).div hb2 hb2ne
  have hy3 := (hasDerivAt_const (1 : ℝ) (1 : ℝ)).sub ((hasDerivAt_const (1 : ℝ) (2 : ℝ)).div hb2 hb2ne)
  have hz := hasDerivAt_zpow (-2 * writhe w) (1 : ℝ) (Or.inl one_ne_zero)
  have hzw := hasDerivAt_zpow (writhe w) (1 : ℝ) (Or.inl one_ne_zero)
  have ht := hasDerivAt_traceR w
  have := (hb3.mul hz).mul ((hy3.mul hzw).add (hy21.mul ht))
  unfold massR
  convert this using 1
  simp [toR, Matrix.trace_fin_two, m1, rhoR_one]
  push_cast
  ring

end QOU.Transcendental.MassTheory.RingMassLinkingThreeStrand
