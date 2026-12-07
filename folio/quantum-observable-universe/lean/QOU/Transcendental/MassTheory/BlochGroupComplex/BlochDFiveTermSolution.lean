import QOU.Transcendental.MassTheory.BlochGroupComplex.DescendMkGen

/-!
# `BlochGroupComplex`, step 4 of 12: `blochD_fiveTermSolution`

Split from `QOU.Transcendental.MassTheory.BlochGroupComplex` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BlochGroupComplex.lean`.

Archimedean step: T1 blochD_fiveTermSolution
-/

namespace QOU.Archimedean.BlochGroupComplex
open _root_.DilogReflection _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller
open QOU.Archimedean.SubstantiveFillers QOU.Archimedean.FiveTermProof
noncomputable section

/-! ## The Bloch–Wigner regulator -/

theorem blochD_fiveTermSolution : FiveTermSolution blochD := by
  rintro x y ⟨hx0, hx1, hy0, hy1, hxy⟩
  exact fiveSum_eq_zero hx0 hx1 hy0 hy1 hxy

end
end QOU.Archimedean.BlochGroupComplex
