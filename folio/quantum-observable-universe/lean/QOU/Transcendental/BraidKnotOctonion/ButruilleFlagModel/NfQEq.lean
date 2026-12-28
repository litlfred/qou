import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagModel.NfPEq

/-!
# Invariance and first derivatives of the tensors of the flag manifold, step 2 of 34: `nfQ_eq`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagModel`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.nfQ_eq`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

variable (T : Par) (g : SU 3) {u : E6}

theorem nfQ_eq (u : E6) :
    (nfQ u : ℂ) * dotProduct (ptQ (toC u)) (star (ptQ (toC u))) = 1 := by
  rw [← lenQ_eq, ← Complex.ofReal_mul, nfQ, inv_mul_cancel₀ (lenQ_pos _).ne', Complex.ofReal_one]

end QOU.Eightfold.ButruilleNK.Flag
