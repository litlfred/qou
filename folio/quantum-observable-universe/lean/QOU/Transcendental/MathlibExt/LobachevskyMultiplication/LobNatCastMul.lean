import QOU.Transcendental.MathlibExt.LobachevskyMultiplication.Cl2Mul

/-!
# `LobachevskyMultiplication`: natural multipliers

The overview is in `LobachevskyMultiplication.lean`.

Archimedean step: T1 Lob_natCast_mul
-/

namespace LobachevskyMultiplication

open Finset ClausenFunctionMathlibFiller BlochWignerLobachevsky IdealTetrahedronConcavity

/-- `Λ(nθ) = n ∑_{k < n} Λ(θ + kπ/n)` for natural `n`. -/
theorem Lob_natCast_mul (n : ℕ) (θ : ℝ) :
    Lob (n * θ) = n * ∑ k ∈ range n, Lob (θ + k * Real.pi / n) := by
  rcases eq_or_ne n 0 with rfl | hn
  · simp [Lob, Cl_2]
  · have h := Cl_2_mul n hn (2 * θ)
    unfold Lob
    rw [show 2 * ((n : ℝ) * θ) = n * (2 * θ) by ring, h, ← sum_div, mul_div_assoc]
    congr 2
    exact sum_congr rfl fun k _ => by congr 1; ring

end LobachevskyMultiplication
