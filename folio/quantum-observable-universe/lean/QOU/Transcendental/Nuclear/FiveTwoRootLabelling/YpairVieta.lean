import QOU.Transcendental.Nuclear.FiveTwoRootLabelling.YpairProd

/-!
# `FiveTwoRootLabelling`, step 31 of 37: `Ypair_vieta`

Split from `QOU.Transcendental.Nuclear.FiveTwoRootLabelling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoRootLabelling.lean`.

Archimedean step: T1 Ypair_vieta
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Set Filter Topology _root_.MathlibExt

/-- **The three relations at the concrete labelling**, read into `ℂ`: the pair's sum and
product are `−β` and `γ`, and `t` solves the cubic. Every Vieta consequence
(`vieta_e1` … `vieta_hv2`, `pair_quadratic_zero`, `cubic_of_cofactor`) is then the
commutative-ring statement of `QOU.Core.FiveTwoRootVieta` applied to these. -/
theorem Ypair_vieta (φ : ℝ) :
    (Ypair φ).1 + (Ypair φ).2
        = -(((realRootPath φ : ℝ) : ℂ) - 2 * ((Real.cos φ : ℝ) : ℂ)) ∧
    (Ypair φ).1 * (Ypair φ).2
        = ((realRootPath φ : ℝ) : ℂ) ^ 2 - 2 * ((Real.cos φ : ℝ) : ℂ) * ((realRootPath φ : ℝ) : ℂ)
          + 2 * ((Real.cos φ : ℝ) : ℂ) + 1 ∧
    ((realRootPath φ : ℝ) : ℂ) ^ 3 - 2 * ((Real.cos φ : ℝ) : ℂ) * ((realRootPath φ : ℝ) : ℂ) ^ 2
        + (2 * ((Real.cos φ : ℝ) : ℂ) + 1) * ((realRootPath φ : ℝ) : ℂ) - 1 = 0 := by
  have hs := Ypair_sum φ
  have hp := Ypair_prod φ
  have h := unitCubic_realRootPath φ
  unfold pairBeta at hs
  unfold pairGamma at hp
  unfold unitCubic at h
  have hc : ((realRootPath φ ^ 3 - 2 * Real.cos φ * realRootPath φ ^ 2
      + (2 * Real.cos φ + 1) * realRootPath φ - 1 : ℝ) : ℂ) = 0 := by
    rw [h]; norm_num
  push_cast [-Complex.ofReal_cos] at hs hp hc
  exact ⟨by linear_combination hs, by linear_combination hp, by linear_combination hc⟩

end QOU.QBeta.FiveTwoDeformedSaddle
