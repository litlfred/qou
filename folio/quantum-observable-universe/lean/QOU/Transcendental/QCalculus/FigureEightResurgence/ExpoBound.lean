import QOU.Transcendental.QCalculus.FigureEightResurgence.CancelBound
import QOU.Transcendental.QCalculus.FigureEightResurgence.NormSinhSubLe
import QOU.Transcendental.QCalculus.FigureEightResurgence.SinhRatioLarge

/-!
# The exponent of the state integral converges

One step of the chain in `FigureEightResurgence.lean`.

Near `s = 0` the two poles cancel. For large `s` the kernel decays like `e^{−ηs}/s` and `1/s²`.

Archimedean step: T3 expo_bound
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- The kernel of the exponent is integrable, locally uniformly in `θ`, for `|Re θ| < 1 + τ`. -/
theorem expo_bound {τ η R : ℝ} (hτ : 0 < τ) (hη : 0 < η) (hR : 0 ≤ R) :
    ∃ C : ℝ, ∀ θ : ℂ, ‖θ‖ ≤ R → |θ.re| ≤ 1 + τ - η → ∀ s : ℝ, 0 < s →
      ‖expo τ θ s‖ ≤ C * (1 + s ^ 2)⁻¹ := by
  have κ0 : 0 < 1 - Real.exp (-(2 * τ)) := by
    have : Real.exp (-(2 * τ)) < 1 := Real.exp_lt_one_iff.2 (by linarith)
    linarith
  obtain ⟨c1, hc1⟩ : ∃ c, c = 2 * (R ^ 3 * Real.exp R / τ) := ⟨_, rfl⟩
  obtain ⟨c2, hc2⟩ : ∃ c, c = 2 * (8 / ((1 - Real.exp (-(2 * τ))) * η) + R / τ) := ⟨_, rfl⟩
  obtain ⟨c3, hc3⟩ : ∃ c, c = 1 / τ * (2 * max (τ ^ 2) 1 + 2) := ⟨_, rfl⟩
  have c10 : 0 ≤ c1 := by rw [hc1]; positivity
  have c20 : 0 ≤ c2 := by rw [hc2]; positivity
  refine ⟨c1 + c2 + R * c3, fun θ hθ hre s hs => ?_⟩
  have S := Real.sinh_pos_iff.2 hs
  have hτs : 0 < τ * s := by positivity
  have T := Real.sinh_pos_iff.2 hτs
  have S1 : s ≤ Real.sinh s := Real.self_le_sinh_iff.2 hs.le
  have T1 : τ * s ≤ Real.sinh (τ * s) := Real.self_le_sinh_iff.2 hτs.le
  have q0 : 0 < (1 + s ^ 2)⁻¹ := by positivity
  have hsc : (s : ℂ) ≠ 0 := by exact_mod_cast hs.ne'
  have hτc : (τ : ℂ) ≠ 0 := by exact_mod_cast hτ.ne'
  have e : expo τ θ s = (sinh (θ * s) - θ * s) / ((s * Real.sinh (τ * s) * Real.sinh s : ℝ) : ℂ) -
      θ * (((1 - (τ * s) / Real.sinh (τ * s) * (s / Real.sinh s)) / (τ * s ^ 2) : ℝ) : ℂ) := by
    have hS : (Real.sinh s : ℂ) ≠ 0 := by exact_mod_cast S.ne'
    have hT : (Real.sinh (τ * s) : ℂ) ≠ 0 := by exact_mod_cast T.ne'
    unfold expo
    push_cast at hS hT ⊢
    field_simp
    ring
  have p2 : ‖θ * (((1 - (τ * s) / Real.sinh (τ * s) * (s / Real.sinh s)) / (τ * s ^ 2) : ℝ) : ℂ)‖ ≤
      R * c3 * (1 + s ^ 2)⁻¹ := by
    obtain ⟨k0, k1⟩ := cancel_bound hτ hs
    rw [norm_mul, norm_real, Real.norm_of_nonneg k0, mul_assoc]
    rw [← hc3] at k1
    gcongr
  have nz : ‖θ * s‖ ≤ R * s := by rw [norm_mul, norm_real, Real.norm_of_nonneg hs.le]; gcongr
  have p1 : ‖(sinh (θ * s) - θ * s) / ((s * Real.sinh (τ * s) * Real.sinh s : ℝ) : ℂ)‖ ≤
      (c1 + c2) * (1 + s ^ 2)⁻¹ := by
    have D1 : s * (τ * s) * s ≤ s * Real.sinh (τ * s) * Real.sinh s := by gcongr
    have L := @sinh_ratio_large τ η hτ hη θ hre s
    rw [norm_div, norm_real, Real.norm_of_nonneg (by positivity)]
    have D0 : 0 < s * Real.sinh (τ * s) * Real.sinh s := by positivity
    generalize s * Real.sinh (τ * s) * Real.sinh s = D at *
    rcases le_total s 1 with h1 | h1
    · have h2 : ‖θ * s‖ ≤ R := nz.trans (mul_le_of_le_one_right hR h1)
      have h3 : 1 / 2 ≤ (1 + s ^ 2)⁻¹ := by
        rw [one_div]; exact inv_anti₀ (by positivity) (by nlinarith)
      calc _ ≤ (R * s) ^ 3 * Real.exp R / (s * (τ * s) * s) :=
            div_le_div₀ (by positivity) ((norm_sinh_sub_le _).trans (by gcongr)) (by positivity) D1
        _ = c1 * (1 / 2) := by rw [hc1]; field_simp
        _ ≤ (c1 + c2) * (1 + s ^ 2)⁻¹ := by gcongr; linarith
    · have h4 : (s ^ 2)⁻¹ ≤ 2 * (1 + s ^ 2)⁻¹ := by
        rw [← div_eq_mul_inv, inv_eq_one_div, div_le_div_iff₀ (by positivity) (by positivity)]; nlinarith
      have f2 : ‖θ * s‖ / D ≤ R / τ * (s ^ 2)⁻¹ := by
        calc _ ≤ R * s / (s * (τ * s) * s) := div_le_div₀ (by positivity) nz (by positivity) D1
          _ = _ := by field_simp
      calc _ ≤ (‖sinh (θ * s)‖ + ‖θ * s‖) / D := by gcongr; exact norm_sub_le _ _
        _ = ‖sinh (θ * s)‖ / D + ‖θ * s‖ / D := add_div _ _ _
        _ ≤ (8 / ((1 - Real.exp (-(2 * τ))) * η) + R / τ) * (s ^ 2)⁻¹ := by
            rw [add_mul]; exact add_le_add (L h1) f2
        _ ≤ (8 / ((1 - Real.exp (-(2 * τ))) * η) + R / τ) * (2 * (1 + s ^ 2)⁻¹) := by gcongr
        _ = c2 * (1 + s ^ 2)⁻¹ := by rw [hc2]; ring
        _ ≤ _ := by gcongr; linarith
  rw [e]
  calc _ ≤ _ := norm_sub_le _ _
    _ ≤ (c1 + c2) * (1 + s ^ 2)⁻¹ + R * c3 * (1 + s ^ 2)⁻¹ := add_le_add p1 p2
    _ = _ := by ring

end QOU.QCalculus.FigureEightResurgence
