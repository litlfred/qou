import QOU.Transcendental.MassTheory.NahmRegulator.RegulatorMkGen

/-!
# `NahmRegulator`, step 2 of 5: `zeta6_phi6`

Split from `QOU.Transcendental.MassTheory.NahmRegulator` so that each module carries one archimedean step
(issue #12834). The file's overview is in `NahmRegulator.lean`.

Archimedean step: T1 zeta6_phi6
-/

namespace QOU.Archimedean.NahmRegulator
open _root_.DilogReflection _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller

open Complex QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.TwistKnotNahm
open QOU.Archimedean.FiveTermProof QOU.MathlibExt

noncomputable section

/-- `e^{iπ/3}` is a root of `ζ² − ζ + 1`, the 4₁ Nahm equation. -/
theorem zeta6_phi6 : exp ((Real.pi / 3 : ℝ) * I) ^ 2 - exp ((Real.pi / 3 : ℝ) * I) + 1 = 0 := by
  set ζ := exp ((Real.pi / 3 : ℝ) * I) with hζ
  have h3 : ζ ^ 3 = -1 := by
    rw [hζ, ← Complex.exp_nat_mul]
    have : ((3 : ℕ) : ℂ) * ((Real.pi / 3 : ℝ) * I) = Real.pi * I := by push_cast; ring
    rw [this, Complex.exp_pi_mul_I]
  have hne : ζ + 1 ≠ 0 := by
    intro h
    have hre := congrArg Complex.re h
    simp only [hζ, Complex.add_re, Complex.one_re, Complex.zero_re] at hre
    rw [Complex.exp_ofReal_mul_I_re] at hre
    have : Real.cos (Real.pi / 3) = 1 / 2 := Real.cos_pi_div_three
    linarith
  have : (ζ + 1) * (ζ ^ 2 - ζ + 1) = 0 := by linear_combination h3
  exact (mul_eq_zero.1 this).resolve_left hne

end
end QOU.Archimedean.NahmRegulator
