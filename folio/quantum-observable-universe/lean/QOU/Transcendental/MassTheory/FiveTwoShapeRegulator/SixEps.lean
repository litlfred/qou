import QOU.Transcendental.MassTheory.FiveTwoShapeRegulator

/-!
# `VOL_5_2 = 6·D(ε)`, `ε = y² − y + 1`

`FiveTwoShapeBloch.fiveTwoClass_eq_six_smul` proves `3[y] = 6[ε]` in `P(F)` over every
commutative ring, from one five-term relation. Read through the Bloch–Wigner regulator
and `FiveTwoShapeRegulator.regulator_fiveTwoClass` (`D(3[y]) = VOL_5_2`), it gives
`VOL_5_2 = 6·D(ε)`: the `5₂` volume is six times the value of `D` at a root of
`w³ + w² − 1`, the unit with `y = ε³`, `1 − y = ε²`.

Archimedean step: T1 VOL_5_2_eq_six_blochD
-/

namespace QOU.Archimedean.FiveTwoShapeRegulator

open Complex QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.TriangulationBlochClass
  QOU.Archimedean.FiveTwoShapeBloch QOU.Archimedean.NahmRegulator
  QOU.Archimedean.FiveTermProof QOU.Knot.FiveTwoVolume

noncomputable section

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

#print axioms QOU.Archimedean.FiveTwoShapeRegulator.VOL_5_2_eq_six_blochD
