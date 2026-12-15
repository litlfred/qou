import QOU.MassTheory.FiveTwoShapeBlochClass
import QOU.Transcendental.MassTheory.NahmRegulator.RegulatorMkGen
import QOU.Transcendental.MassTheory.BlochWignerFiveTermInstance
import QOU.Transcendental.BraidKnotOctonion.FiveTwoVolumeConstant

/-!
# `VOL_5_2` is the regulator of a Bloch class

`QOU.MassTheory.FiveTwoShapeBlochClass` proves, over every commutative ring, that the
`5₂` shape class `3[y]` lies in the Bloch group and equals `6[ε]`, `ε = y² − y + 1`.
This file is the one place where that class meets the Bloch–Wigner function: it applies
the regulator `D : P(ℂ) →+ ℝ` (`NahmRegulator.regulator`, induced by the proved
five-term relation) at the shape `y = fiveTwoShape`:

* `regulator_fiveTwoClass`: `D(3[y]) = VOL_5_2`;
* `VOL_5_2_eq_six_blochD`: hence `VOL_5_2 = 6·D(y² − y + 1)`, the algebraic identity
  `3[y] = 6[ε]` read through the regulator.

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

private theorem shape_ne_zero : fiveTwoShape ≠ 0 := fun h => by
  have := fiveTwoShape_im_pos; rw [h, zero_im] at this; exact lt_irrefl _ this

private theorem shape_ne_one : fiveTwoShape ≠ 1 := fun h => by
  have := fiveTwoShape_im_pos; rw [h, one_im] at this; exact lt_irrefl _ this

/-- **`D(3[y]) = VOL_5_2`** at the `5₂` shape. -/
theorem regulator_fiveTwoClass : regulator (fiveTwoClass fiveTwoShape) = VOL_5_2 := by
  simp only [fiveTwoClass, shapeClass, Fin.sum_univ_three, Matrix.cons_val_zero,
    Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, map_add, cls,
    regulator_mk_gen shape_ne_zero shape_ne_one, blochD_eq_lob fiveTwoShape_im_pos, VOL_5_2]
  ring

/-- **`VOL_5_2 = 6·D(ε)`**, `ε = y² − y + 1`: the regulator of `3[y] = 6[ε]`. -/
theorem VOL_5_2_eq_six_blochD :
    VOL_5_2 = 6 * blochD (fiveTwoShape ^ 2 - fiveTwoShape + 1) := by
  have hy : fiveTwoShape ^ 3 - 2 * fiveTwoShape ^ 2 + 3 * fiveTwoShape - 1 = 0 :=
    fiveTwoShape_cubic
  have hε := eps_cubic hy
  have h0 : fiveTwoShape ^ 2 - fiveTwoShape + 1 ≠ 0 := fun h => by
    rw [h] at hε; norm_num at hε
  have h1 : fiveTwoShape ^ 2 - fiveTwoShape + 1 ≠ 1 := fun h => by
    rw [h] at hε; norm_num at hε
  rw [← regulator_fiveTwoClass, fiveTwoClass_eq_six_smul hy, map_nsmul, cls,
    regulator_mk_gen h0 h1, nsmul_eq_mul]
  norm_num

end

end QOU.Archimedean.FiveTwoShapeRegulator

#print axioms QOU.Archimedean.FiveTwoShapeRegulator.regulator_fiveTwoClass
#print axioms QOU.Archimedean.FiveTwoShapeRegulator.VOL_5_2_eq_six_blochD
