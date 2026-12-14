import QOU.Transcendental.Zeta.PadicZetaKummer.PadicZetaUnique
import QOU.Transcendental.Zeta.PadicZetaKummer
import QOU.Core.PadicNatDensity
import MathlibExt.PadicZetaKummer
import Mathlib.NumberTheory.Padics.RingHoms
import Mathlib.NumberTheory.LSeries.HurwitzZetaValues

/-!
# `PadicZetaKummer`, step 7 of 7: `zetaReg_eq_riemannZeta`

Split from `QOU.Transcendental.Zeta.PadicZetaKummer` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `PadicZetaKummer.lean`, which holds step 1.

Archimedean step: T2 zetaReg_eq_riemannZeta
-/

open Kummer PadicZetaKummer QOU.Core.PadicNatDensity
namespace QOU.Transcendental.Zeta.PadicZetaKummer
variable {p : ℕ} [hp : Fact p.Prime] {i : ℕ}
variable (p i)
variable {p i}
variable (p i)
variable {p i}

/-- The regularised values are Mathlib's `ζ` at negative odd integers with the Euler factor at `p`
removed: for even `k ≥ 2`, `ζ*(1 − k) = (1 − p^{k−1}) · ζ(1 − k)`. -/
theorem zetaReg_eq_riemannZeta (p : ℕ) {k : ℕ} (hk : 2 ≤ k) (he : Even k) :
    (zetaReg p k : ℂ) = (1 - (p : ℂ) ^ (k - 1)) * riemannZeta (1 - k) := by
  obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
  have hz := riemannZeta_neg_nat_eq_bernoulli j
  have hj : Odd j := by
    rcases he with ⟨r, hr⟩; exact ⟨r - 1, by omega⟩
  have h1 : (1 : ℂ) - ((j + 1 : ℕ) : ℂ) = -(j : ℂ) := by push_cast; ring
  rw [h1, hz, hj.neg_one_pow]
  simp only [zetaReg, Nat.add_sub_cancel]
  push_cast
  ring

end QOU.Transcendental.Zeta.PadicZetaKummer
