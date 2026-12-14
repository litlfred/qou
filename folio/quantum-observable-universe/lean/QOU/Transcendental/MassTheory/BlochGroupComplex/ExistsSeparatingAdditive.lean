import QOU.Transcendental.MassTheory.BlochGroupComplex.LinearIndependentLogTwoThree

/-!
# `BlochGroupComplex`, step 10 of 12: `exists_separating_additive`

Split from `QOU.Transcendental.MassTheory.BlochGroupComplex` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BlochGroupComplex.lean`.

Archimedean step: T1 exists_separating_additive
-/

namespace QOU.Archimedean.BlochGroupComplex
open _root_.DilogReflection _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller
open QOU.Archimedean.SubstantiveFillers QOU.Archimedean.FiveTermProof
noncomputable section

/-- An additive `ℓ : ℝ →+ ℝ` with `ℓ(log 2) = 0` and `ℓ(log 3) = 1`. -/
theorem exists_separating_additive :
    ∃ ℓ : ℝ →+ ℝ, ℓ (Real.log 2) = 0 ∧ ℓ (Real.log 3) = 1 := by
  set hli := linearIndependent_log_two_three
  set b := Module.Basis.span hli
  obtain ⟨g, hg⟩ := LinearMap.exists_extend (b.constr ℚ (![0, 1] : Fin 2 → ℝ))
  have hgb : ∀ i, g (![Real.log 2, Real.log 3] i) = (![0, 1] : Fin 2 → ℝ) i := by
    intro i
    have := congrArg (fun φ => φ (b i)) hg
    simp only [LinearMap.coe_comp, Function.comp_apply, Submodule.coe_subtype,
      Module.Basis.constr_basis] at this
    rwa [Module.Basis.span_apply] at this
  exact ⟨g.toAddMonoidHom, by simpa using hgb 0, by simpa using hgb 1⟩

end
end QOU.Archimedean.BlochGroupComplex
