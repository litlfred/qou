import QOU.Transcendental.MassTheory.ObtuseWedgeDegenerate.WedgeAtSubsetFarHalfplaneOfObtuse

/-!
# `ObtuseWedgeDegenerate`, step 4 of 18: `origin_notMem_wedgeAt_of_obtuse`

Split from `QOU.Transcendental.MassTheory.ObtuseWedgeDegenerate` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ObtuseWedgeDegenerate.lean`.

Archimedean step: T3 origin_notMem_wedgeAt_of_obtuse
-/

namespace QOU.Archimedean.HyperbolicVolume

open Real Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- **The apex itself is not in the obtuse wedge.**  A sanity corollary: the
circumcentre lies in `wedgeAt R θ ψ` for no obtuse `ψ`, whereas for acute `ψ`
the wedge is the isoceles triangle *with apex there*. -/
theorem origin_notMem_wedgeAt_of_obtuse {R θ ψ : ℝ} (h1 : π / 2 < ψ) (h2 : ψ < π) :
    ((0 : ℝ), (0 : ℝ)) ∉ wedgeAt R θ ψ := by
  intro hmem
  have := wedgeAt_inner_neg_of_obtuse h1 h2 hmem
  simp at this

/-! ### Where Milnor's sign enters the corpus's own algebra

`QOU.Archimedean.HyperbolicVolume.perp_sign_relation` (`OrthoschemeTiling.lean`)
states the single linear relation among the three edge functionals, with
coefficients `sin 2α`, `sin 2β`, `sin 2γ`.  **It is proved from `α + β + γ = π`
alone — it carries no acuteness hypothesis** — so it holds verbatim in the
obtuse case.  What acuteness buys is only the *positivity* of those three
coefficients, and its docstring says so: "all POSITIVE for acute angles.  That
positivity is the whole covering argument."

The lemmas below locate the failure exactly: when `γ` is obtuse the relation is
unchanged and **exactly one coefficient turns negative**.  So the obtuse case
does not need a new relation, only a covering argument run against a different
sign pattern — and that lone minus is Milnor's. -/

end QOU.Archimedean.HyperbolicVolume
