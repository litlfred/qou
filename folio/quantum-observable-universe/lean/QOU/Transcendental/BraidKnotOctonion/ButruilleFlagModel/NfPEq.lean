import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagTensor

/-!
# Invariance and first derivatives of the tensors of the flag manifold, step 1 of 34: `nfP_eq`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagModel`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.nfP_eq`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

variable (T : Par) (g : SU 3) {u : E6}

theorem nfP_eq (u : E6) :
    (nfP u : ℂ) * dotProduct (ptP (toC u)) (star (ptP (toC u))) = 1 := by
  rw [← lenP_eq, ← Complex.ofReal_mul, nfP, inv_mul_cancel₀ (lenP_pos _).ne', Complex.ofReal_one]

end QOU.Eightfold.ButruilleNK.Flag
