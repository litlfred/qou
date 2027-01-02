import QOU.Transcendental.BraidKnotOctonion.ButruilleUniqueS3S3.BlockEndoApply

/-!
# Uniqueness of the invariant nearly Kähler structure on `S³ × S³`, step 3 of 9: `isNK_blocks`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleUniqueS3S3`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.SU2.isNK_blocks`
-/

namespace QOU.Eightfold.ButruilleNK.SU2

open scoped Manifold ContDiff Topology
open MathlibExt.DotCross MathlibExt.CrossSquare MathlibExt.LeftInvariantNK

/-- Invariant data on `SU(2) × SU(2)` satisfy the equations of a left-invariant nearly Kähler
structure. -/
theorem isNK_blocks (D : InvariantNK charted) (hD : D.Θ = Θ) :
    IsNK (blockForm D) (blockEndo D) := by
  have hsym : ∀ X Y, blockForm D X Y = blockForm D Y X := fun X Y => D.symm _ _
  have hsq : ∀ X, blockEndo D (blockEndo D X) = -X := fun X => by
    rw [blockEndo_apply, blockEndo_apply, blocks.symm_apply_apply, D.sq, map_neg,
      blocks.apply_symm_apply]
  have hJ : ∀ X Y, blockForm D (blockEndo D X) Y = -blockForm D X (blockEndo D Y) := fun X Y => by
    have h1 := D.orth (blocks.symm X) (D.J₀ (blocks.symm Y))
    rw [D.sq, map_neg] at h1
    rw [blockForm_apply, blockForm_apply, blockEndo_apply, blockEndo_apply,
      blocks.symm_apply_apply, blocks.symm_apply_apply, ← h1, neg_neg]
  have hb : ∀ X Y : V3 × V3, br (R := ℝ) X Y = -br Y X := fun X Y =>
    Prod.ext (cross_skew _ _) (cross_skew _ _)
  have hθ : ∀ a v, fderiv ℝ D.Θ 0 (blocks.symm a) (blocks.symm v) = -blocks.symm (br a v) :=
    fun a v => by
      rw [hD, fderiv_Θ, blocks.apply_symm_apply, blocks.apply_symm_apply, ← map_neg]; rfl
  let n : V3 × V3 → V3 × V3 → V3 × V3 := fun X v => blocks (D.nJ (blocks.symm X) (blocks.symm v))
  have hn : Koszul (blockForm D) br (blockEndo D) n := fun X v w => by
    have h1 := D.hnJ (blocks.symm X) (blocks.symm v) (blocks.symm w)
    have hj : ∀ y, D.J₀ (blocks.symm y) = blocks.symm (blockEndo D y) := fun y => by
      rw [blockEndo_apply, blocks.symm_apply_apply]
    simp only [metricDeriv, hj, hθ, map_neg, ContinuousLinearMap.neg_apply, map_sub,
      ContinuousLinearMap.sub_apply] at h1
    simp only [dmet, map_sub, LinearMap.sub_apply, blockForm_apply, n, blocks.symm_apply_apply]
    linear_combination 2 * h1
  have h0 : ∀ X, n X X = 0 := fun X => by simp only [n, D.nearly, map_zero]
  have hadd : ∀ X Y v, n (X + Y) v = n X v + n Y v := fun X Y v => by simp [n]
  have hadd' : ∀ X v w, n X (v + w) = n X v + n X w := fun X v w => by simp [n]
  have hanti : ∀ X v, n X (blockEndo D v) = -blockEndo D (n X v) := fun X v => by
    simp only [n, blockEndo_apply, blocks.symm_apply_apply, D.anti, map_neg]
  exact
  { symm := hsym
    pos := fun X hX => D.pos _ fun h => hX (blocks.symm.map_eq_zero_iff.1 h)
    sq := hsq
    skew := hJ
    type := psi_type hsym hb hJ hn h0 hadd hadd' hanti
    self := self_eq hsym hb hJ hn h0 }

end QOU.Eightfold.ButruilleNK.SU2
