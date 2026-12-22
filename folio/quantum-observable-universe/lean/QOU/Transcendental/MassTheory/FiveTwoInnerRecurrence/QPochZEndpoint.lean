import QOU.Transcendental.MassTheory.FiveTwoInnerRecurrence.ZetaNPowN

/-!
# `FiveTwoInnerRecurrence`, step 2 of 6: `qPochZ_endpoint`

Split from `QOU.Transcendental.MassTheory.FiveTwoInnerRecurrence` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoInnerRecurrence.lean`.

Archimedean step: T1 qPochZ_endpoint
-/

namespace QOU.Knot.FiveTwoHorn
open Real QOU.Archimedean QOU.Knot.FigureEightVolume

theorem qPochZ_endpoint {N : ℕ} (hN : N ≠ 0) : qPochZ N (N - 1) = N := by
  unfold qPochZ
  rw [show Finset.Icc 1 (N - 1) = Finset.Ico 1 N by ext j; simp; omega]
  exact RootsOfUnityProduct.prod_one_sub_pow_eq (Nat.pos_of_ne_zero hN) (Complex.isPrimitiveRoot_exp N hN)

end QOU.Knot.FiveTwoHorn
