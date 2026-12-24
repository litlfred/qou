import Mathlib.Tactic
import Mathlib.Algebra.Quaternion

/-!
# Quaternion reading of the Z3 in A4: the Hurwitz unit ω cycles i, j, k

Companion to audit addendum 9 (`docs/audits/2026-12-05-generation-label-on-su2-bring-pair.md`).
`ω = (−1 + i + j + k)/2` is a unit of the Hurwitz order in the binary tetrahedral group
`2T`, `2T/±1 = A4`, and conjugation by `ω` cycles the imaginary units: this is the cyclic Z3 of
the A4-normaliser acting on `V4 = Q8/±1`. Over `ℚ`, pure algebra, no physical claim.
-/

namespace QOU.StandardModel.HurwitzOmega

open Quaternion

/-- `ω = (−1 + i + j + k)/2`. -/
def ω : ℍ[ℚ] := ⟨-1/2, 1/2, 1/2, 1/2⟩
def qi : ℍ[ℚ] := ⟨0, 1, 0, 0⟩
def qj : ℍ[ℚ] := ⟨0, 0, 1, 0⟩
def qk : ℍ[ℚ] := ⟨0, 0, 0, 1⟩

theorem omega_cube : ω * ω * ω = 1 := by
  ext <;> simp [ω] <;> norm_num

/-- Conjugation by `ω` sends `i ↦ k ↦ j ↦ i` (a 3-cycle on the imaginary units). -/
theorem omega_cycles_i : ω * qi = qk * ω := by
  ext <;> simp [ω, qi, qk] <;> norm_num

theorem omega_cycles_k : ω * qk = qj * ω := by
  ext <;> simp [ω, qk, qj] <;> norm_num

theorem omega_cycles_j : ω * qj = qi * ω := by
  ext <;> simp [ω, qj, qi] <;> norm_num

end QOU.StandardModel.HurwitzOmega
