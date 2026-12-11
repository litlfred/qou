import QOU.Transcendental.MassTheory.NahmRegulator.RegulatorFig8Class

/-!
# `NahmRegulator`, step 4 of 5: `regulator_twistClass`

Split from `QOU.Transcendental.MassTheory.NahmRegulator` so that each module carries one archimedean step
(issue #12834). The file's overview is in `NahmRegulator.lean`.

Archimedean step: T1 regulator_twistClass
-/

namespace QOU.Archimedean.NahmRegulator
open _root_.DilogReflection _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller

open Complex QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.TwistKnotNahm
open QOU.Archimedean.FiveTermProof QOU.MathlibExt

noncomputable section

/-- **The 5₂ (twist-knot) regulator.** At a saddle `(X, Y)`, with `X ≠ 1`, the
twist-knot class has regulator `3D(X) − D(XY) − D(X/Y)`. -/
theorem regulator_twistClass {p : ℤ} {X Y : ℂ} (s : TwistSaddle p X Y) (hX1 : X ≠ 1) :
    regulator (twistClass X Y) = 3 * blochD X - blochD (X * Y) - blochD (X / Y) := by
  have hXY0 : X * Y ≠ 0 := mul_ne_zero s.X_ne_zero s.Y_ne_zero
  have hXd0 : X / Y ≠ 0 := div_ne_zero s.X_ne_zero s.Y_ne_zero
  have hXd1 : X / Y ≠ 1 := fun h => s.X_ne_Y ((div_eq_one_iff_eq s.Y_ne_zero).1 h)
  rw [twistClass, QuotientAddGroup.mk_sub, QuotientAddGroup.mk_sub, map_sub, map_sub,
    QuotientAddGroup.mk_nsmul, map_nsmul, regulator_mk_gen s.X_ne_zero hX1,
    regulator_mk_gen hXY0 s.XY_ne_one, regulator_mk_gen hXd0 hXd1]
  simp [nsmul_eq_mul]

end
end QOU.Archimedean.NahmRegulator
