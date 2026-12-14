import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky.SinNatMulPiSub

/-!
# `BlochWignerLobachevsky`, step 6 of 16: `sin_succ_mul_pi_sub`

Split from `QOU.Transcendental.MathlibExt.BlochWignerLobachevsky` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BlochWignerLobachevsky.lean`.

Archimedean step: T1 sin_succ_mul_pi_sub
-/

namespace BlochWignerLobachevsky
open _root_.ClausenFunctionMathlibFiller
open Complex

/-- The same, in the index shape `Cl_2` actually uses. -/
lemma sin_succ_mul_pi_sub (k : ℕ) (θ : ℝ) :
    Real.sin (((k : ℝ) + 1) * (Real.pi - θ))
      = -((-1) ^ (k + 1)) * Real.sin (((k : ℝ) + 1) * θ) := by
  have hc : ((k : ℝ) + 1) = ((k + 1 : ℕ) : ℝ) := by push_cast; ring
  rw [hc]
  exact sin_nat_mul_pi_sub (k + 1) θ

end BlochWignerLobachevsky
