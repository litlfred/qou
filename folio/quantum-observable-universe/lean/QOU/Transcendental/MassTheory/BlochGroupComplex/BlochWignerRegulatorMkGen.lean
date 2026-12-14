import QOU.Transcendental.MassTheory.BlochGroupComplex.BlochDFiveTermSolution

/-!
# `BlochGroupComplex`, step 5 of 12: `blochWignerRegulator_mk_gen`

Split from `QOU.Transcendental.MassTheory.BlochGroupComplex` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BlochGroupComplex.lean`.

Archimedean step: T1 blochWignerRegulator_mk_gen
-/

namespace QOU.Archimedean.BlochGroupComplex
open _root_.DilogReflection _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller
open QOU.Archimedean.SubstantiveFillers QOU.Archimedean.FiveTermProof
noncomputable section

/-- **The Bloch–Wigner regulator** on `P(ℂ)`, induced by `FiveTermProof.blochD`. -/
def blochWignerRegulator : PreBlochGroup ℂ ⧸ pentagonSubgroup →+ ℝ :=
  descend blochD_fiveTermSolution

theorem blochWignerRegulator_mk_gen {z : ℂ} (h0 : z ≠ 0) (h1 : z ≠ 1) :
    blochWignerRegulator (QuotientAddGroup.mk (gen z)) = blochD z :=
  descend_mk_gen _ h0 h1

end
end QOU.Archimedean.BlochGroupComplex
