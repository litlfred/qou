import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon.PentagonSumSymm

/-!
# `FiveTwoComplexPentagon`, step 26 of 43: `pentagonSum_swap`

Split from `QOU.Transcendental.QCalculus.FiveTwoComplexPentagon` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoComplexPentagon.lean`.

Archimedean step: T1 pentagonSum_swap
-/

namespace QOU.QBeta.FiveTwoComplexPentagon
open QOU.MathlibExt _root_.FiveTwo

theorem pentagonSum_swap (x : ℂ) : (fun w : ℂ => pentagonSum w x) = pentagonSum x :=
  funext fun w => pentagonSum_symm w x

end QOU.QBeta.FiveTwoComplexPentagon
