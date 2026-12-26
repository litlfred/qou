import QOU.Core.IdealShapeOrientation
import QOU.Transcendental.MassTheory.BlochWignerLobachevskyLowerHalf
import QOU.Transcendental.MassTheory.BlochWignerFiveTermInstance
import QOU.Transcendental.MassTheory.BlochWignerFiveTermInstance.BlochDOfReal

/-!
# `SignedTiling`, step 1 of 2: one signed tetrahedron contributes `D(z)`

Split from `QOU.Transcendental.MassTheory.ThurstonVolumeAdditivity.SignedTiling` so that each
module carries one archimedean step. The overview is in the root file.

Archimedean step: T3 `shapeSign_mul_lob_upperShape`
-/

namespace QOU.Archimedean.ThurstonVolumeAdditivity

open QOU.Core.IdealShapeOrientation QOU.Archimedean.FiveTermProof
open _root_.BlochWignerLobachevsky

/-- One signed tetrahedron contributes `D(z)`: the sign times the Λ-sum of the upper
representative is the Bloch–Wigner value, in all three orientations. -/
theorem shapeSign_mul_lob_upperShape (z : ℂ) :
    shapeSign z * BlochWigner_lob (upperShape z) = blochD z := by
  rcases lt_trichotomy z.im 0 with h | h | h
  · have hn : ¬ 0 < z.im := not_lt.2 h.le
    simp only [shapeSign, upperShape, hn, if_false, sign_neg h, SignType.coe_neg,
      SignType.coe_one, neg_one_mul]
    exact (blochD_eq_neg_lob_conj h).symm
  · have hz : z = ((z.re : ℝ) : ℂ) := Complex.ext (by simp) (by simp [h])
    simp only [shapeSign, h, sign_zero, SignType.coe_zero, zero_mul]
    rw [hz, blochD_ofReal]
  · simp only [shapeSign, upperShape, h, if_true, sign_pos h, SignType.coe_one, one_mul]
    exact (blochD_eq_lob h).symm

end QOU.Archimedean.ThurstonVolumeAdditivity
