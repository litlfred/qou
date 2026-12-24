import QOU.Transcendental.MassTheory.FiveTwoInnerMirror.UseqZero

/-!
# `FiveTwoInnerMirror`, step 8 of 9: `Useq_one`

Split from `QOU.Transcendental.MassTheory.FiveTwoInnerMirror` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoInnerMirror.lean`.

Archimedean step: T1 Useq_one
-/

namespace QOU.Knot.FiveTwoHorn
open Real QOU.Archimedean QOU.Knot.FigureEightVolume

theorem Useq_one {N : ℕ} (hN : N ≠ 0) :
    Useq N 1 = (2 * innerF N (zetaN N) - 1 / (N : ℂ) ^ 2) / (1 + sN N) := by
  unfold Useq
  -- `G_2 = 2G_1 − 1/N²`: the `y = 1` instance of the cyclic recurrence
  have h := innerF_rec hN (y := 1) (one_pow N)
  simp only [sub_self, zero_mul, zero_sub, mul_one] at h
  rw [show (1 : ℕ) + 1 = 2 by rfl, show innerF N (zetaN N ^ 2)
    = 2 * innerF N (zetaN N) - 1 / (N : ℂ) ^ 2 by linear_combination h]
  congr 1
  simp [sProd]

end QOU.Knot.FiveTwoHorn
