import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky.CosNatMulPi

/-!
# `BlochWignerLobachevsky`, step 5 of 16: `sin_nat_mul_pi_sub`

Split from `QOU.Transcendental.MathlibExt.BlochWignerLobachevsky` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BlochWignerLobachevsky.lean`.

Archimedean step: T1 sin_nat_mul_pi_sub
-/

namespace BlochWignerLobachevsky
open _root_.ClausenFunctionMathlibFiller
open Complex

/-- The reflection `sin(n(π − θ)) = −(−1)ⁿ · sin(nθ)`. This sign alternation is
the entire content of the duplication formula. -/
lemma sin_nat_mul_pi_sub (n : ℕ) (θ : ℝ) :
    Real.sin ((n : ℝ) * (Real.pi - θ)) = -((-1) ^ n) * Real.sin ((n : ℝ) * θ) := by
  have h : (n : ℝ) * (Real.pi - θ) = (n : ℝ) * Real.pi - (n : ℝ) * θ := by ring
  rw [h, Real.sin_sub, Real.sin_nat_mul_pi, cos_nat_mul_pi]
  ring

end BlochWignerLobachevsky
