import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightReduction.Defs
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightReduction.BilinearJShift

/-!
# `GaroufalidisWheelerFigureEightReduction`, step 5 of 8: `det_omegaExt`

One archimedean step per module; the overview is in `GaroufalidisWheelerFigureEightReduction.lean`.

Archimedean step: T2 det_omegaExt
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerFigureEight

open Complex Topology
open QOU.QCalculus.GaroufalidisWheelerSlash
open scoped MatrixGroups

/-- The determinant of the cocycle at `S`: the product of the two Wronskians. -/
theorem det_omegaExt {z τ : ℂ} (hτ : 0 < τ.im) (hz : OffLattice z τ) :
    omegaExt bilinearJ z τ 0 0 * omegaExt bilinearJ z τ 1 1 -
      omegaExt bilinearJ z τ 0 1 * omegaExt bilinearJ z τ 1 0 = detOmegaS z τ := by
  have h0 : τ ≠ 0 := fun h => by simp [h] at hτ
  have hq := e_ne_zero τ
  have ht := e_ne_zero z
  have hj := jfac_ne_zero ModularGroup.S hτ.ne'
  have h1 := wronskian_V hτ hz
  have h2 := wronskian_V (actT_im_pos ModularGroup.S hτ) (hz.act ModularGroup.S hj)
  rw [jfac_S, actT_S] at h2
  have hJ := fun i l => bilinearJ_shift (z := z) h0 i l
  have e00 := hJ 0 0
  have e01 := hJ 0 1
  have e10 := hJ 1 0
  have e11 := hJ 1 1
  simp only [Nat.cast_zero, Nat.cast_one, zero_mul, one_mul, add_zero, sub_zero] at e00 e01 e10 e11
  have hD : detOmegaS z τ = (e τ * e z ^ 2) ^ 2 * τ⁻¹ *
      (-(e τ)⁻¹ * (e z)⁻¹ ^ 2) * (-(e (-1 / τ))⁻¹ * (e (z / τ))⁻¹ ^ 2) := by
    rw [detOmegaS]; field_simp
  rw [hD, ← h1, ← h2]
  simp [omegaExt, e00, e01, e10, e11]
  ring

end QOU.QCalculus.GaroufalidisWheelerFigureEight
