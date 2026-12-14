import QOU.MassTheory.ThreeSubstantiveMathlibFillers
import QOU.Transcendental.MassTheory.BlochWignerFiveTermInstance
import Mathlib.LinearAlgebra.Basis.VectorSpace
import Mathlib.NumberTheory.Padics.PadicVal.Basic
import QOU.Core.BlochWignerArgumentAlgebra
import QOU.Core.BlochGroupComplexPentagon

/-!
# `BlochGroupComplex`, step 1 of 12: `liftFun_gen`

Split from `QOU.Transcendental.MassTheory.BlochGroupComplex` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BlochGroupComplex.lean`.

Archimedean step: T1 liftFun_gen
-/

namespace QOU.Archimedean.BlochGroupComplex
open _root_.DilogReflection _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller

open QOU.Archimedean.SubstantiveFillers QOU.Archimedean.FiveTermProof

noncomputable section

/-! ## Generators and the five-term subgroup -/

/-! For admissible `(x, y)`, none of the five arguments is `0` or `1`: this is
`fiveArgs_admissible` of `QOU.Core.BlochWignerArgumentAlgebra` (over a nontrivial
commutative ring, inverses by `Ring.inverse`; its hypothesis is `Admissible x y` read as
five units), kept here by `export`. -/
export QOU.Core.BlochWignerArgumentAlgebra (fiveArgs_admissible)

/-! ## Five-term solutions induce maps on `P(ℂ)` -/

/-- The additive map `PreBlochGroup ℂ →+ ℝ` with `[z] ↦ f z`. -/
def liftFun (f : ℂ → ℝ) : PreBlochGroup ℂ →+ ℝ :=
  FreeAbelianGroup.lift (fun e => f e.val)

theorem liftFun_gen (f : ℂ → ℝ) {z : ℂ} (h0 : z ≠ 0) (h1 : z ≠ 1) :
    liftFun f (gen z) = f z := by
  simp [liftFun, gen, h0, h1, FreeAbelianGroup.lift_apply_of]

end
end QOU.Archimedean.BlochGroupComplex
