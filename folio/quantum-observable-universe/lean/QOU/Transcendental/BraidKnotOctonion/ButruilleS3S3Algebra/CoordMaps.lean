import QOU.Transcendental.BraidKnotOctonion.ButruilleS3S3Algebra.PairRep
import QOU.Transcendental.BraidKnotOctonion.ButruilleS3S3Algebra.GnomonicMove

/-!
# The action near the base point as a function of the linear map

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleS3S3Algebra`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.SU2.eventually_coord`
-/

namespace QOU.Eightfold.ButruilleNK.SU2

open scoped ContDiff Topology
open Filter

/-- The image of the base point. -/
noncomputable def mvPt (A : EndQQ) : V3 × V3 := (qPt A.1, qPt A.2)

/-- The differential at the base point. -/
noncomputable def mvDiff (A : EndQQ) : V3 × V3 →ₗ[ℝ] V3 × V3 := (qDiff A.1).prodMap (qDiff A.2)

/-- **Near the identity the action in the chart is given by `mvPt` and `mvDiff`.** -/
theorem eventually_coord : ∀ᶠ A in 𝓝 (1 : EndQQ), ∀ g, rep2 g = A →
    g • charted.o ∈ charted.φ.source ∧ blocks (charted.move g 0) = mvPt A ∧
      ∀ v, blocks (fderiv ℝ (charted.move g) 0 v) = mvDiff A (blocks v) := by
  have c1 : Continuous fun A : EndQQ => (A.1 (1, 0)).1 := continuous_fst.comp
    ((ContinuousLinearMap.apply ℝ Quat ((1, 0) : Quat)).continuous.comp continuous_fst)
  have c2 : Continuous fun A : EndQQ => (A.2 (1, 0)).1 := continuous_fst.comp
    ((ContinuousLinearMap.apply ℝ Quat ((1, 0) : Quat)).continuous.comp continuous_snd)
  have h1 : ∀ᶠ A in 𝓝 (1 : EndQQ), 0 < (A.1 (1, 0)).1 :=
    (isOpen_lt continuous_const c1).mem_nhds (by
      change (0 : ℝ) < 1
      exact one_pos)
  have h2 : ∀ᶠ A in 𝓝 (1 : EndQQ), 0 < (A.2 (1, 0)).1 :=
    (isOpen_lt continuous_const c2).mem_nhds (by
      change (0 : ℝ) < 1
      exact one_pos)
  filter_upwards [h1, h2] with A hA hA' g hg
  subst hg
  have p1 : 0 < re g.1 := by
    have h : 0 < (rep1 g.1 (1, 0)).1 := hA
    rwa [rep1_one] at h
  have p2 : 0 < re g.2 := by
    have h : 0 < (rep1 g.2 (1, 0)).1 := hA'
    rwa [rep1_one] at h
  have go : g • charted.o = g := mul_one g
  have mv : charted.move g = fun u => blocks.symm (gnomonic (g.1 * gnomonic.symm (blocks u).1),
      gnomonic (g.2 * gnomonic.symm (blocks u).2)) := rfl
  refine ⟨?_, ?_, fun v => ?_⟩
  · rw [go]; exact ⟨p1, p2⟩
  · have h : charted.move g 0 = pairChart (g • charted.o) := by
      change pairChart (g • pairChart.symm 0) = _
      rw [show pairChart.symm 0 = charted.o from by
        rw [← charted.zero]; exact charted.φ.left_inv charted.mem]
    rw [h, go, pairChart_apply, blocks.apply_symm_apply]
    refine Prod.ext ?_ ?_
    · change (re g.1)⁻¹ • im g.1 = (rep1 g.1 (1, 0)).1⁻¹ • (rep1 g.1 (1, 0)).2
      rw [rep1_one]
    · change (re g.2)⁻¹ • im g.2 = (rep1 g.2 (1, 0)).1⁻¹ • (rep1 g.2 (1, 0)).2
      rw [rep1_one]
  · have e : blocks (0 : E6) = ((0 : V3), (0 : V3)) := map_zero blocks
    have k := (hasFDerivAt_gnomonic_mul p1.ne').prodMap ((0 : V3), (0 : V3))
      (hasFDerivAt_gnomonic_mul p2.ne')
    rw [← e] at k
    have k2 := blocks.symm.hasFDerivAt.comp (0 : E6) (k.comp (0 : E6) blocks.hasFDerivAt)
    have k3 : HasFDerivAt (charted.move g) _ 0 := k2
    rw [k3.fderiv]
    exact blocks.apply_symm_apply _

end QOU.Eightfold.ButruilleNK.SU2
