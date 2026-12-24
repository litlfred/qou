import QOU.Transcendental.MassTheory.BlochGroupComplex.PentagonSubgroupLeKer

/-!
# `BlochGroupComplex`, step 3 of 12: `descend_mk_gen`

Split from `QOU.Transcendental.MassTheory.BlochGroupComplex` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BlochGroupComplex.lean`.

Archimedean step: T1 descend_mk_gen
-/

namespace QOU.Archimedean.BlochGroupComplex
open _root_.DilogReflection _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller
open QOU.Archimedean.SubstantiveFillers QOU.Archimedean.FiveTermProof
noncomputable section

/-- The map `P(ℂ) →+ ℝ` induced by a five-term solution. -/
def descend {f : ℂ → ℝ} (hf : FiveTermSolution f) :
    PreBlochGroup ℂ ⧸ pentagonSubgroup →+ ℝ :=
  QuotientAddGroup.lift pentagonSubgroup (liftFun f) (pentagonSubgroup_le_ker hf)

theorem descend_mk_gen {f : ℂ → ℝ} (hf : FiveTermSolution f) {z : ℂ} (h0 : z ≠ 0)
    (h1 : z ≠ 1) : descend hf (QuotientAddGroup.mk (gen z)) = f z := by
  simp [descend, liftFun_gen f h0 h1]

end
end QOU.Archimedean.BlochGroupComplex
