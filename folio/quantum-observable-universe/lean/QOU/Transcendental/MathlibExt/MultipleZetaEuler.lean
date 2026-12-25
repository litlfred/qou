import QOU.Transcendental.MathlibExt.MultipleZetaEuler.TsumProdEqTsumAntidiagonal
import QOU.Transcendental.MathlibExt.MultipleZetaReal
import QOU.Transcendental.MathlibExt.MultipleZetaReal.MzvTwoTwo

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# QOU.Transcendental.MathlibExt.MultipleZetaEuler — Euler's Identity `ζ(2, 1) = ζ(3)`

Relocated behind `QOU/Transcendental/` (`qou-dk7p`); uses the generic-field finite telescoping
identity `sum_telescope_field` from `MathlibExt.MultipleZeta`.

This file is split into a chain under `MultipleZetaEuler/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; the steps after it import it, so import the chain end for the whole file.
Names and namespaces are unchanged.

-/

namespace MZV
open Finset Filter Topology
open scoped ENNReal

/-- The harmonic number `H_N = ζ_N(1) = ∑_{m < N} 1 / (m + 1)`. -/
theorem zetaTrunc_one (N : ℕ) : zetaTrunc [1] N = ∑ m ∈ range N, 1 / ((m : ℝ) + 1) := by
  simp [zetaTrunc_cons]

/-- Real specialisation of `sum_telescope_field`. -/
theorem sum_telescope (n K : ℕ) :
    ∑ k ∈ range K, 1 / (((n : ℝ) + 1) * ((k : ℝ) + 1) * ((n : ℝ) + k + 2)) =
      (zetaTrunc [1] (n + 1) - ∑ i ∈ range (n + 1), 1 / ((K : ℝ) + i + 1)) /
        ((n : ℝ) + 1) ^ 2 :=
  sum_telescope_field (K := ℝ) n K

theorem admissible_two_one : Admissible [2, 1] := ⟨by simp, by simp⟩
end MZV
