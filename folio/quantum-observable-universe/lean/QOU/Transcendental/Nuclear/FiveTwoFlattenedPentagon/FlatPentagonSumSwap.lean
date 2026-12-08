import QOU.Transcendental.Nuclear.FiveTwoFlattenedPentagon.FlatPentagonSumSymm

/-!
# `FiveTwoFlattenedPentagon`, step 10 of 11: `flatPentagonSum_swap`

Split from `QOU.Transcendental.Nuclear.FiveTwoFlattenedPentagon` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoFlattenedPentagon.lean`.

Archimedean step: T1 flatPentagonSum_swap
-/

namespace QOU.QBeta.FiveTwoFlattenedPentagon
open QOU.MathlibExt _root_.FiveTwo QOU.QBeta.FiveTwoComplexPentagon
section OnTheCut

theorem flatPentagonSum_swap (x : ℂ) :
    (fun w : ℂ => flatPentagonSum w x) = flatPentagonSum x :=
  funext fun w => flatPentagonSum_symm w x

end OnTheCut
end QOU.QBeta.FiveTwoFlattenedPentagon
