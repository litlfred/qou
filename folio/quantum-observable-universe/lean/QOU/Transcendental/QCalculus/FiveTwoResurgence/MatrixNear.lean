import QOU.Transcendental.QCalculus.FiveTwoResurgence.SeriesNearZero
import QOU.Transcendental.QCalculus.FiveTwoConnection.ResidueConnection
import QOU.Transcendental.QCalculus.FiveTwoConnection.ResidueConnectionMinus

/-!
# The Stokes matrices near zero

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 matrix_near
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology MeasureTheory
open Complex.Faddeev
open FigureEightResurgence (nrm)

open FiveTwoConnection QOU.QCalculus.GaroufalidisWheelerSlash in
open QCalculus.FiveTwoStokesQSeries (stokesPlus stokesMinus) in
/-- **The entries of the two Stokes matrices that are used**, near `κ = 0`. -/
theorem matrix_near : ∃ ρ > 0, ∃ C : ℝ, 0 ≤ C ∧ ∀ κ : ℂ, ‖κ‖ ≤ ρ →
    (∀ s, HasValue κ (stokesPlus ℤ) s → ‖s.a00 - 1‖ ≤ C * ‖κ‖ ∧ ‖s.a10‖ ≤ C * ‖κ‖ ∧ ‖s.a20 + 3‖ ≤ C * ‖κ‖ ∧
      ‖s.a02‖ ≤ C * ‖κ‖ ∧ ‖s.a12‖ ≤ C * ‖κ‖ ∧ ‖s.a22 - 1‖ ≤ C * ‖κ‖) ∧
    ∀ s, HasValue κ (stokesMinus ℤ) s → ‖s.a01‖ ≤ C * ‖κ‖ ∧ ‖s.a11 - 1‖ ≤ C * ‖κ‖ ∧ ‖s.a21‖ ≤ C * ‖κ‖ ∧
      ‖s.a02 - 3‖ ≤ C * ‖κ‖ ∧ ‖s.a12 + 3‖ ≤ C * ‖κ‖ ∧ ‖s.a22 - 1‖ ≤ C * ‖κ‖ := by
  obtain ⟨κ₀, hκ₀⟩ : ∃ κ₀, κ₀ = e (-1 / ((1 + I : ℂ)) ^ 2) := ⟨_, rfl⟩
  have k0 : κ₀ ≠ 0 := hκ₀ ▸ exp_ne_zero _
  obtain ⟨sp, vp, -⟩ := residue_connection (b := 1 + I) (by simp) (by simp)
  obtain ⟨sm, vm, -⟩ := residue_connection_minus (b := 1 + I) (by simp) (by simp)
  rw [← hκ₀] at vp vm
  have near : ∀ (S : PowerSeries ℤ) (v : ℂ), HasSum (fun n => ((PowerSeries.coeff n S : ℤ) : ℂ) * κ₀ ^ n) v →
      ∃ C : ℝ, 0 ≤ C ∧ ∀ κ : ℂ, ‖κ‖ ≤ ‖κ₀‖ / 2 → ∀ v, HasSum (fun n => ((PowerSeries.coeff n S : ℤ) : ℂ) * κ ^ n) v →
        ‖v - ((PowerSeries.constantCoeff S : ℤ) : ℂ)‖ ≤ C * ‖κ‖ := fun S v h => by
    obtain ⟨C, C0, -, hC⟩ := series_near_zero k0 h.summable
    refine ⟨C, C0, fun κ hκ v hv => ?_⟩
    have := hC κ hκ v hv
    rwa [PowerSeries.coeff_zero_eq_constantCoeff_apply] at this
  have zp := QCalculus.FiveTwoStokesQSeries.stokesPlus_zero (R := ℤ)
  have zm := QCalculus.FiveTwoStokesQSeries.stokesMinus_zero (R := ℤ)
  simp only [ArrayThree.Mat3.map, ArrayThree.Mat3.mk.injEq] at zp zm
  obtain ⟨p00, -, p02, p10, -, p12, p20, -, p22⟩ := zp
  obtain ⟨-, m01, m02, -, m11, m12, -, m21, m22⟩ := zm
  obtain ⟨⟨v00, -, v02⟩, ⟨v10, -, v12⟩, v20, -, v22⟩ := vp
  obtain ⟨⟨-, w01, w02⟩, ⟨-, w11, w12⟩, -, w21, w22⟩ := vm
  obtain ⟨C1, c1, h1⟩ := near _ _ v00
  obtain ⟨C2, c2, h2⟩ := near _ _ v10
  obtain ⟨C3, c3, h3⟩ := near _ _ v20
  obtain ⟨C4, c4, h4⟩ := near _ _ v02
  obtain ⟨C5, c5, h5⟩ := near _ _ v12
  obtain ⟨C6, c6, h6⟩ := near _ _ v22
  obtain ⟨C7, c7, h7⟩ := near _ _ w01
  obtain ⟨C8, c8, h8⟩ := near _ _ w11
  obtain ⟨C9, c9, h9⟩ := near _ _ w21
  obtain ⟨C10, c10, h10⟩ := near _ _ w02
  obtain ⟨C11, c11, h11⟩ := near _ _ w12
  obtain ⟨C12, c12, h12⟩ := near _ _ w22
  rw [p00] at h1
  rw [p10] at h2
  rw [p20] at h3
  rw [p02] at h4
  rw [p12] at h5
  rw [p22] at h6
  rw [m01] at h7
  rw [m11] at h8
  rw [m21] at h9
  rw [m02] at h10
  rw [m12] at h11
  rw [m22] at h12
  refine ⟨‖κ₀‖ / 2, half_pos (norm_pos_iff.2 k0), C1 + C2 + C3 + C4 + C5 + C6 + C7 + C8 + C9 + C10 + C11 + C12, by positivity,
    fun κ hκ => ⟨fun s hs => ?_, fun s hs => ?_⟩⟩
  · obtain ⟨⟨v00, -, v02⟩, ⟨v10, -, v12⟩, v20, -, v22⟩ := hs
    replace h1 := h1 κ hκ _ v00
    replace h2 := h2 κ hκ _ v10
    replace h3 := h3 κ hκ _ v20
    replace h4 := h4 κ hκ _ v02
    replace h5 := h5 κ hκ _ v12
    replace h6 := h6 κ hκ _ v22
    push_cast at h1 h2 h3 h4 h5 h6
    rw [sub_zero] at h2 h4 h5
    rw [sub_neg_eq_add] at h3
    have n := norm_nonneg κ
    refine ⟨h1.trans ?_, h2.trans ?_, h3.trans ?_, h4.trans ?_, h5.trans ?_, h6.trans ?_⟩ <;>
      exact mul_le_mul_of_nonneg_right (by linarith) n
  · obtain ⟨⟨-, w01, w02⟩, ⟨-, w11, w12⟩, -, w21, w22⟩ := hs
    replace h7 := h7 κ hκ _ w01
    replace h8 := h8 κ hκ _ w11
    replace h9 := h9 κ hκ _ w21
    replace h10 := h10 κ hκ _ w02
    replace h11 := h11 κ hκ _ w12
    replace h12 := h12 κ hκ _ w22
    push_cast at h7 h8 h9 h10 h11 h12
    rw [sub_zero] at h7 h9
    rw [sub_neg_eq_add] at h11
    have n := norm_nonneg κ
    refine ⟨h7.trans ?_, h8.trans ?_, h9.trans ?_, h10.trans ?_, h11.trans ?_, h12.trans ?_⟩ <;> exact mul_le_mul_of_nonneg_right (by linarith) n

end QOU.QCalculus.FiveTwoResurgence
