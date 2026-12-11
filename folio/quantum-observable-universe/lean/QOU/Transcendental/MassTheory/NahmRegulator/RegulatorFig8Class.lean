import QOU.Transcendental.MassTheory.NahmRegulator.Zeta6Phi6

/-!
# `NahmRegulator`, step 3 of 5: `regulator_fig8Class`

Split from `QOU.Transcendental.MassTheory.NahmRegulator` so that each module carries one archimedean step
(issue #12834). The file's overview is in `NahmRegulator.lean`.

Archimedean step: T1 regulator_fig8Class
-/

namespace QOU.Archimedean.NahmRegulator
open _root_.DilogReflection _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller

open Complex QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.TwistKnotNahm
open QOU.Archimedean.FiveTermProof QOU.MathlibExt

noncomputable section

/-- **The 4₁ regulator.** The figure-eight Nahm class at `ζ = e^{iπ/3}` has
regulator `2·Cl₂(π/3)`. -/
theorem regulator_fig8Class :
    regulator (fig8Class (exp ((Real.pi / 3 : ℝ) * I))) = 2 * Cl_2 (Real.pi / 3) := by
  have h := phi6_facts zeta6_phi6
  have h0 : exp ((Real.pi / 3 : ℝ) * I) ≠ 0 := Complex.exp_ne_zero _
  have h1 : exp ((Real.pi / 3 : ℝ) * I) ≠ 1 := by
    intro h1; have := zeta6_phi6; rw [h1] at this; norm_num at this
  rw [fig8Class, map_nsmul, regulator_mk_gen h0 h1,
    QOU.Archimedean.Cl2PentagonFromBlochWigner.blochD_exp]
  simp [two_smul, two_mul]

end
end QOU.Archimedean.NahmRegulator
