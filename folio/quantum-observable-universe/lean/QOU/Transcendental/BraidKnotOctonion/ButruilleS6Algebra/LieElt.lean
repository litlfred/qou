import QOU.Transcendental.BraidKnotOctonion.ButruilleS6Algebra.Rep

/-!
# The elements of the Lie algebra of `G₂` in coordinates

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleS6Algebra`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.S6.lieElt_apply`
-/

namespace QOU.Eightfold.ButruilleNK.S6

open MathlibExt.CrossSeven Module

/-- The element of the Lie algebra with given coordinates. -/
noncomputable def lieElt (v : Fin 6 → ℝ) (s : Fin 8 → ℝ) : lieG2 :=
  ⟨LinearMap.toContinuousLinearMap (G2.infG2 v s), G2.isInfSym_infG2 v s⟩

theorem lieElt_apply (v : Fin 6 → ℝ) (s : Fin 8 → ℝ) (x : V7 ℝ) :
    (lieElt v s : End7) x = G2.infG2 v s x := rfl

end QOU.Eightfold.ButruilleNK.S6
