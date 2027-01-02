import QOU.Transcendental.QCalculus.FigureEightResurgence.Defs

/-!
# The error on the imaginary axis

One step of the chain in `FigureEightResurgence.lean`.

The leading terms cancel exactly. Every other term has a factor of the size of the small nome.

Archimedean step: T3 jump_algebra
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- The error of the leading terms on the imaginary axis is of the size of the small nome. -/
theorem jump_algebra {t ρ K : ℝ} (t0 : 0 < t) (ρ0 : 0 < ρ) (ρ1 : ρ < 1) (K0 : 0 < K) {b c A W A' B' E' A'' B'' : ℂ}
    (hc : c = -(I * b)) (b0 : b ≠ 0) (h1 : ‖b‖ ≤ 1) (h2 : ‖b⁻¹‖ ≤ 1 / t) (a1 : ‖A‖ ≤ 4) (a2 : ‖W‖ ≤ 68 / t ^ 2)
    (b1 : ‖A' - 1‖ ≤ ρ * K) (c1 : ‖A'' - 1‖ ≤ ρ * K) (b2 : ‖B'‖ ≤ ρ * K) (c2 : ‖B''‖ ≤ ρ * K)
    (b3 : ‖E' - 1‖ ≤ ρ * K) :
    ‖-(I * c⁻¹) * (A * (B' + E' / 2 * A') - (c⁻¹ ^ 2)⁻¹ * (A' * W)) -
      I * (-(I * b) * (A' * W - (b ^ 2)⁻¹ * (A * (B' + E' / 2 * A'))) +
        -(I * b) * ((A' - A'') * W - (b ^ 2)⁻¹ * (A * (B' - B'' + A' - 2 * A'' + (E' / 2 - 1) * (A' - A'')))))‖ ≤
      ρ * (1 / t * (4 * (10 * K + 2 * K ^ 2)) + 2 * K * (68 / t ^ 2)) := by
  have e : -(I * c⁻¹) * (A * (B' + E' / 2 * A') - (c⁻¹ ^ 2)⁻¹ * (A' * W)) -
      I * (-(I * b) * (A' * W - (b ^ 2)⁻¹ * (A * (B' + E' / 2 * A'))) +
        -(I * b) * ((A' - A'') * W - (b ^ 2)⁻¹ * (A * (B' - B'' + A' - 2 * A'' + (E' / 2 - 1) * (A' - A''))))) =
      b⁻¹ * (A * (3 * B' - B'' + (E' - 1) + 2 * (A' - 1) - 2 * (A'' - 1) + (E' - 1) * (A' - 1) +
        (E' - 1 - 1) / 2 * ((A' - 1) - (A'' - 1)))) - b * (((A' - 1) - (A'' - 1)) * W) := by
    have ci : -(I * c⁻¹) = b⁻¹ := by
      rw [hc, inv_neg, mul_inv, inv_I]; linear_combination (-b⁻¹) * I_sq
    have cs : (c⁻¹ ^ 2)⁻¹ = -b ^ 2 := by rw [inv_pow, inv_inv, hc]; linear_combination b ^ 2 * I_sq
    have bb : b * (b ^ 2)⁻¹ = b⁻¹ := by field_simp
    have bc : b⁻¹ * b ^ 2 = b := by field_simp
    have i2 : ∀ X : ℂ, I * (-(I * b) * X) = b * X := fun X => by linear_combination (-(b * X)) * I_sq
    rw [ci, cs, mul_add I, i2, i2]
    linear_combination (A' * W) * bc + (A * (B' + E' / 2 * A') + A * (B' - B'' + A' - 2 * A'' + (E' / 2 - 1) * (A' - A''))) * bb
  rw [e]
  have r1 : ρ * K ≤ K := by nlinarith
  have rk : 0 < ρ * K := by positivity
  generalize E' - 1 = ε at *
  generalize A' - 1 = α at *
  generalize A'' - 1 = β at *
  have d : ‖α - β‖ ≤ 2 * (ρ * K) := (norm_sub_le _ _).trans (by linarith)
  have g1 : ‖(ε - 1) / 2‖ ≤ (K + 1) / 2 := by
    rw [norm_div, Complex.norm_ofNat]
    have := norm_sub_le ε 1
    rw [norm_one] at this
    linarith
  have s : ‖3 * B' - B'' + ε + 2 * α - 2 * β + ε * α + (ε - 1) / 2 * (α - β)‖ ≤ ρ * (10 * K + 2 * K ^ 2) := by
    calc _ ≤ 3 * ‖B'‖ + ‖B''‖ + ‖ε‖ + 2 * ‖α‖ + 2 * ‖β‖ + ‖ε‖ * ‖α‖ + ‖(ε - 1) / 2‖ * ‖α - β‖ := by
          have t1 := norm_add_le (3 * B' - B'' + ε + 2 * α - 2 * β + ε * α) ((ε - 1) / 2 * (α - β))
          have t2 := norm_add_le (3 * B' - B'' + ε + 2 * α - 2 * β) (ε * α)
          have t3 := norm_sub_le (3 * B' - B'' + ε + 2 * α) (2 * β)
          have t4 := norm_add_le (3 * B' - B'' + ε) (2 * α)
          have t5 := norm_add_le (3 * B' - B'') ε
          have t6 := norm_sub_le (3 * B') B''
          rw [norm_mul] at t1 t2 t3 t4 t6
          rw [Complex.norm_ofNat] at t3 t4 t6
          linarith
      _ ≤ 3 * (ρ * K) + ρ * K + ρ * K + 2 * (ρ * K) + 2 * (ρ * K) + K * (ρ * K) + (K + 1) / 2 * (2 * (ρ * K)) := by
          gcongr; exact b3.trans r1
      _ ≤ _ := by nlinarith
  calc _ ≤ ‖b⁻¹‖ * (‖A‖ * ‖3 * B' - B'' + ε + 2 * α - 2 * β + ε * α + (ε - 1) / 2 * (α - β)‖) +
        ‖b‖ * (‖α - β‖ * ‖W‖) := by
        refine (norm_sub_le _ _).trans ?_
        rw [norm_mul, norm_mul, norm_mul, norm_mul]
    _ ≤ 1 / t * (4 * (ρ * (10 * K + 2 * K ^ 2))) + 1 * (2 * (ρ * K) * (68 / t ^ 2)) := by gcongr
    _ = _ := by ring

end QOU.QCalculus.FigureEightResurgence
