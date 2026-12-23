import QOU.Transcendental.MathlibExt.LobachevskyMultiplication.LobNatCastMul

/-!
# `LobachevskyMultiplication`: integer multipliers

The overview is in `LobachevskyMultiplication.lean`.

Archimedean step: T1 Lob_intCast_mul
-/

namespace LobachevskyMultiplication

open Finset ClausenFunctionMathlibFiller BlochWignerLobachevsky IdealTetrahedronConcavity

/-- `Λ(nθ) = n ∑_{k mod n} Λ(θ + kπ/n)` for every integer `n`. -/
theorem Lob_intCast_mul (n : ℤ) (θ : ℝ) :
    Lob (n * θ) = n * ∑ k ∈ range n.natAbs, Lob (θ + k * Real.pi / n) := by
  obtain ⟨m, rfl | rfl⟩ := n.eq_nat_or_neg
  · simpa using Lob_natCast_mul m θ
  · have h := Lob_natCast_mul m (-θ)
    have h2 : ∀ k : ℕ, Lob (-θ + k * Real.pi / m) = -Lob (θ + k * Real.pi / ((-(m : ℤ) : ℤ) : ℝ)) :=
      fun k => by rw [← Lob_neg]; congr 1; push_cast; rw [div_neg]; ring
    simp_rw [h2] at h
    rw [show (((-(m : ℤ) : ℤ)) : ℝ) * θ = m * -θ by push_cast; ring, h, Int.natAbs_neg,
      Int.natAbs_natCast, sum_neg_distrib]
    push_cast
    ring

end LobachevskyMultiplication
