import QOU.MassTheory.TwistKnotNahm
import QOU.Transcendental.MassTheory.BlochGroupComplex
import QOU.Transcendental.MassTheory.Cl2PentagonFromBlochWigner
import QOU.Core.BlochGroupComplexPentagon

/-!
# `NahmRegulator`, step 1 of 5: `regulator_mk_gen`

Split from `QOU.Transcendental.MassTheory.NahmRegulator` so that each module carries one archimedean step
(issue #12834). The file's overview is in `NahmRegulator.lean`.

Archimedean step: T1 regulator_mk_gen
-/

namespace QOU.Archimedean.NahmRegulator
open _root_.DilogReflection _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller

open Complex QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.TwistKnotNahm
open QOU.Archimedean.FiveTermProof QOU.MathlibExt

noncomputable section

/-- **The Bloch–Wigner regulator** on the generic `P(ℂ)`. -/
def regulator : PreBloch ℂ →+ ℝ :=
  BlochGroupComplex.blochWignerRegulator.comp
    (QuotientAddGroup.quotientAddEquivOfEq pentagonSubgroup_complex_eq).toAddMonoidHom

theorem regulator_mk_gen {z : ℂ} (h0 : z ≠ 0) (h1 : z ≠ 1) :
    regulator (QuotientAddGroup.mk (PreArchimedeanBloch.gen z)) = blochD z := by
  rw [regulator, AddMonoidHom.comp_apply, AddEquiv.coe_toAddMonoidHom,
    QuotientAddGroup.quotientAddEquivOfEq_mk, gen_complex_eq]
  exact BlochGroupComplex.blochWignerRegulator_mk_gen h0 h1

end
end QOU.Archimedean.NahmRegulator
