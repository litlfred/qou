import QOU.Transcendental.Zeta.GammaKnownCases.RohrlichLangDenominatorFour

/-!
# `GammaKnownCases`, step 10 of 14: `rohrlichLangDenominator_of_mem`

Split from `QOU.Transcendental.Zeta.GammaKnownCases` so that each module carries one archimedean step
(issue #12834). The file's overview is in `GammaKnownCases.lean`.

Archimedean step: T1 rohrlichLangDenominator_of_mem
-/

namespace QOU.Transcendental.Zeta.GammaStandard
open GammaRational Complex
open scoped Real
noncomputable section

/-- **Rohrlich–Lang for each denominator `N ∈ {1, 2, 3, 4, 6}`**, from the two Chudnovsky
theorems. (A monomial mixing `Γ(1/3)` and `Γ(1/4)` has denominator 12 and is not covered.) -/
theorem rohrlichLangDenominator_of_mem [ChudnovskyOneThird] [ChudnovskyOneFourth] {N : ℕ}
    (hN : N ∈ ({1, 2, 3, 4, 6} : Finset ℕ)) : RohrlichLangDenominator N := by
  simp only [Finset.mem_insert, Finset.mem_singleton] at hN
  rcases hN with rfl | rfl | rfl | rfl | rfl
  · exact RLDenominator.of_dvd (L := gammaLike) (by norm_num) rohrlichLangDenominator_six
  · exact RLDenominator.of_dvd (L := gammaLike) (by norm_num) rohrlichLangDenominator_six
  · exact RLDenominator.of_dvd (L := gammaLike) (by norm_num) rohrlichLangDenominator_six
  · exact rohrlichLangDenominator_four
  · exact rohrlichLangDenominator_six

end
end QOU.Transcendental.Zeta.GammaStandard
