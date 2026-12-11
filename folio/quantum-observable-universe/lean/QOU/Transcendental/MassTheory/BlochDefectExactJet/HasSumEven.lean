import Mathlib.NumberTheory.ZetaValues
import Mathlib.Analysis.SpecificLimits.Basic
import QOU.Transcendental.Core.BlochDefectJetTaylor
import QOU.Transcendental.MassTheory.AlphaEmFormCConditionalContent

/-!
# `BlochDefectExactJet`, step 1 of 6: `hasSum_even`

Split from `QOU.Transcendental.MassTheory.BlochDefectExactJet` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BlochDefectExactJet.lean`.

Archimedean step: T2 hasSum_even
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace BlochDefectExactJet

open Real
open QOU.Core.BlochDefectJet
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3)

/-- The non-polynomial and low-order part: `ζ(2)x + (x²/2)(log x − 3/2) + e₃ x³`. -/
noncomputable def mainPart (x : ℝ) : ℝ :=
  π ^ 2 / 6 * x + x ^ 2 / 2 * (Real.log x - 3 / 2) + (jetCoeff 3 : ℝ) * x ^ 3

/-- The `k`-th term of the rational jet, for `k ≥ 4` (zero below). -/
noncomputable def jetTerm (x : ℝ) (k : ℕ) : ℝ :=
  if 4 ≤ k then (jetCoeff k : ℝ) * x ^ k else 0

/-- **Cited hypothesis.** The polylogarithm expansion of `ζ(3) − Li₃(e^{−2ħ})` about `ħ = 0`
(DLMF 25.12.12), valid for `0 < ħ < π`. No instance is given in this file. -/
class BlochDefectJetExpansion (ħ : ℝ) : Prop where
  pos : 0 < ħ
  lt_pi : ħ < π
  hasSum : HasSum (jetTerm (2 * ħ)) (deltaB3 (Real.exp ħ) - mainPart (2 * ħ))

/-- The surviving even terms, `e_{2m+4} x^{2m+4}`. -/
noncomputable def evenTerm (x : ℝ) (m : ℕ) : ℝ := (jetCoeff (2 * m + 4) : ℝ) * x ^ (2 * m + 4)

/-- **Inversion parity at the real place.** Only the even terms survive. -/
theorem hasSum_even (ħ : ℝ) [h : BlochDefectJetExpansion ħ] :
    HasSum (evenTerm (2 * ħ)) (deltaB3 (Real.exp ħ) - mainPart (2 * ħ)) := by
  have hinj : Function.Injective (fun m : ℕ => 2 * m + 4) := by
    intro a b hab; simp only at hab; omega
  have hzero : ∀ k ∉ Set.range (fun m : ℕ => 2 * m + 4), jetTerm (2 * ħ) k = 0 := by
    intro k hk
    unfold jetTerm
    split_ifs with h4
    · have hodd : Odd k := by
        rcases Nat.even_or_odd k with he | ho
        · exfalso; obtain ⟨j, rfl⟩ := he
          exact hk ⟨j - 2, by simp only; omega⟩
        · exact ho
      have h5 : 5 ≤ k := by
        obtain ⟨j, rfl⟩ := hodd; omega
      rw [jetCoeff_odd_eq_zero k hodd h5]; simp
    · rfl
  have := (hinj.hasSum_iff hzero).mpr h.hasSum
  convert this using 1
  funext m
  simp [jetTerm, evenTerm, Function.comp]

end BlochDefectExactJet
end QOU.Archimedean
