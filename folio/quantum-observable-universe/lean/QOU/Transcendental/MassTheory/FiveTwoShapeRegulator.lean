import QOU.MassTheory.FiveTwoShapeBlochClass
import QOU.Transcendental.MassTheory.NahmRegulator.RegulatorMkGen
import QOU.Transcendental.MassTheory.BlochWignerFiveTermInstance
import QOU.Transcendental.BraidKnotOctonion.FiveTwoVolumeConstant.EdgeTwo

/-!
# `VOL_5_2` is the regulator of a Bloch class

`QOU.MassTheory.FiveTwoShapeBlochClass` proves, over every commutative ring, that the
`5₂` shape class `3[y]` lies in the Bloch group and equals `6[ε]`, `ε = y² − y + 1`.
This file is the one place where that class meets the Bloch–Wigner function: it applies
the regulator `D : P(ℂ) →+ ℝ` (`NahmRegulator.regulator`, induced by the proved
five-term relation) at the shape `y = fiveTwoShape`:

* `regulator_fiveTwoClass`: `D(3[y]) = VOL_5_2`.

The next step, `VOL_5_2 = 6·D(y² − y + 1)` (the algebraic identity `3[y] = 6[ε]` read
through the regulator), is `FiveTwoShapeRegulator.SixEps`.

So `Vol(5₂)` (unconditional since P5, `quotientVolume_fiveTwo_proved`) is the regulator
of a class in `B(ℚ(y))`, as `Vol(4₁)` is (`regulator_fig8Class`). No empirical value
appears.

Archimedean step: T1 regulator_fiveTwoClass
-/

namespace QOU.Archimedean.FiveTwoShapeRegulator

open Complex QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.TriangulationBlochClass
  QOU.Archimedean.FiveTwoShapeBloch QOU.Archimedean.NahmRegulator
  QOU.Archimedean.FiveTermProof QOU.Knot.FiveTwoVolume

noncomputable section

/-- **`D(3[y]) = VOL_5_2`** at the `5₂` shape. -/
theorem regulator_fiveTwoClass : regulator (fiveTwoClass fiveTwoShape) = VOL_5_2 := by
  have him := fiveTwoShape_im_pos
  have h0 : fiveTwoShape ≠ 0 := fun h => by rw [h, zero_im] at him; exact lt_irrefl _ him
  have h1 : fiveTwoShape ≠ 1 := fun h => by rw [h, one_im] at him; exact lt_irrefl _ him
  have e : fiveTwoClass fiveTwoShape = cls fiveTwoShape + cls fiveTwoShape + cls fiveTwoShape := by
    simp [fiveTwoClass, shapeClass, Fin.sum_univ_three]
  rw [e, map_add, map_add, cls, regulator_mk_gen h0 h1, blochD_eq_lob him, VOL_5_2]
  ring

end

end QOU.Archimedean.FiveTwoShapeRegulator

#print axioms QOU.Archimedean.FiveTwoShapeRegulator.regulator_fiveTwoClass
