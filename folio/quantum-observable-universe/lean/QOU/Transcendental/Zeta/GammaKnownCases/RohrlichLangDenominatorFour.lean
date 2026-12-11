import QOU.Transcendental.Zeta.GammaKnownCases.RohrlichLangDenominatorSix

/-!
# `GammaKnownCases`, step 9 of 14: `rohrlichLangDenominator_four`

Split from `QOU.Transcendental.Zeta.GammaKnownCases` so that each module carries one archimedean step
(issue #12834). The file's overview is in `GammaKnownCases.lean`.

Archimedean step: T1 rohrlichLangDenominator_four
-/

namespace QOU.Transcendental.Zeta.GammaStandard
open GammaRational Complex
open scoped Real
noncomputable section

/-- **Rohrlich–Lang for denominators dividing 4**, from Chudnovsky's `π, Γ(1/4)`. -/
theorem rohrlichLangDenominator_four [h : ChudnovskyOneFourth] : RohrlichLangDenominator 4 :=
  rohrlichLangDenominator_of_reduction (g := 1 / 4) (by norm_num) (by norm_num)
    h.algebraicIndependent (gammaBasis_quarters_mem (standardMem_goodRel gammaLike))

end
end QOU.Transcendental.Zeta.GammaStandard
