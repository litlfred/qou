import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightReduction.Defs
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightReduction.WronskianNeZero
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightReduction.BilinearJShift

/-!
# `GaroufalidisWheelerFigureEightReduction`, step 4 of 8: `cocycle_V_S`

One archimedean step per module; the overview is in `GaroufalidisWheelerFigureEightReduction.lean`.

Archimedean step: T2 cocycle_V_S
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerFigureEight

open Complex Topology
open QOU.QCalculus.GaroufalidisWheelerSlash
open scoped MatrixGroups

/-- The four entries of `Ω_S` (251). -/
theorem cocycle_V_S {z τ : ℂ} (u : ℂ) (hτ : 0 < τ.im) (hz : OffLattice z τ) :
    cocycle kappa (P := ℂ) V ModularGroup.S z u τ = omegaExt bilinearJ z τ := by
  have h0 : τ ≠ 0 := fun h => by simp [h] at hτ
  have hq := e_ne_zero τ
  have ht := e_ne_zero z
  have hW : -(e τ * e z ^ 2) * (g00 z τ * g01 (z + τ) τ - g01 z τ * g00 (z + τ) τ) = 1 := by
    rw [wronskian_V hτ hz]; field_simp
  refine cocycle_eq_of_entries kappa V _ (isUnit_det_two (wronskian_ne_zero hτ hz)) _ fun i k => ?_
  rw [jfac_S, actT_S, Fin.sum_univ_two]
  have hJ := fun i l => bilinearJ_shift (z := z) h0 i l
  have e00 := hJ 0 0
  have e01 := hJ 0 1
  have e10 := hJ 1 0
  have e11 := hJ 1 1
  simp only [Nat.cast_zero, Nat.cast_one, zero_mul, one_mul, add_zero, sub_zero] at e00 e01 e10 e11
  fin_cases i <;> fin_cases k <;> simp [omegaExt, V, kappa, e00, e01, e10, e11]
  · linear_combination -g00 (z / τ) (-1 / τ) * hW
  · linear_combination -τ⁻¹ * g01 (z / τ) (-1 / τ) * hW
  · linear_combination -g00 (z / τ + -1 / τ) (-1 / τ) * hW
  · linear_combination -τ⁻¹ * g01 (z / τ + -1 / τ) (-1 / τ) * hW

end QOU.QCalculus.GaroufalidisWheelerFigureEight
