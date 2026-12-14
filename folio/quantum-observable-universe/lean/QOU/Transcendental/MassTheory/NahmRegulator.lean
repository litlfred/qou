import QOU.Transcendental.MassTheory.NahmRegulator.RegulatorTwistClass

/-!
# The regulator of the 4₁ and 5₂ Nahm classes

Bean `qou-35a8` (item 4 of epic `qou-dk7p`). The Bloch-group classes of the
figure-eight knot `4₁` and of `5₂` are algebraic and live outside the
transcendental boundary: `PreArchimedeanBloch.fig8Class` and
`TwistKnotNahm.twistClass` are defined over any field, and their membership in
`B(F)` is proved there with no analysis.

This file is the one place where those classes meet a transcendental function.
It evaluates them under the Bloch–Wigner regulator `D : P(ℂ) →+ ℝ`
(`BlochGroupComplex.blochWignerRegulator`, induced by the proved five-term
relation). Nothing else is evaluated here:

* `pentagonSubgroup_complex_eq`: the generic `P(F)` at `F = ℂ` is the `P(ℂ)` on
  which the regulator is defined (`rfl`).
* `regulator_fig8Class`: `D(2[e^{iπ/3}]) = 2·Cl₂(π/3)`, the corpus's `Vol(4₁)`.
* `regulator_twistClass`: `D(3[X] − [XY] − [X/Y]) = 3D(X) − D(XY) − D(X/Y)` at
  any `5₂` saddle, the regulator half of the 5₂ volume.

The regulator is a single evaluation, not a limit, so no `[Coev E]` instance is
spent here. The located-cut comparison with a numerical volume belongs with the
cut of `Cl₂(π/3)` and is not stated in this file. No empirical value appears.

The earlier steps of this file are a chain of modules under `NahmRegulator/`, one
archimedean step each (issue #12834).

Archimedean step: T1 regulator_fiveTwo
-/

namespace QOU.Archimedean.NahmRegulator
open _root_.DilogReflection _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller

open Complex QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.TwistKnotNahm
open QOU.Archimedean.FiveTermProof QOU.MathlibExt

noncomputable section

/-- The `5₂` regulator at a root `t` of the 5₂ cubic. -/
theorem regulator_fiveTwo {t : ℂ} (ht : t ^ 3 - t ^ 2 + 2 * t - 1 = 0) :
    regulator (twistClass (1 + t) t)
      = 3 * blochD (1 + t) - blochD ((1 + t) * t) - blochD ((1 + t) / t) := by
  have ht0 : t ≠ 0 := by rintro rfl; norm_num at ht
  exact regulator_twistClass (fiveTwo_saddle_of_cubic ht (by norm_num))
    (fun h => ht0 (by linear_combination h))

end

end QOU.Archimedean.NahmRegulator
