import QOU.Transcendental.QCalculus.FigureEightResurgence.EvalsG
import QOU.Transcendental.QCalculus.FigureEightResurgence.StokesSeries
import QCalculus.FigureEightJumpSeries
import QOU.Transcendental.MathlibExt.ConvergentSeries.Unit

/-!
# The quotients of the Stokes series are convergent integer power series

One step of the chain in `FigureEightResurgence.lean`.



Archimedean step: T3 stokes_ratio
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open ConvergentSeries Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- **The quotients of the Stokes series are convergent integer power series.** With `β = stDiag` and
`γ = stOff`, the integer series `diagJump` and `offJump` have the values `1 − 1/β(κ)` and `γ(κ)/β(κ)`. -/
theorem stokes_ratio : ∃ ρ : ℝ, 0 < ρ ∧ ρ ≤ 1 / 8 ∧
    (Summable fun n => ‖PowerSeries.coeff n (toC (QCalculus.FigureEightStokesQSeries.diagJump ℤ))‖ * ρ ^ n) ∧
    (Summable fun n => ‖PowerSeries.coeff n (toC (QCalculus.FigureEightStokesQSeries.offJump ℤ))‖ * ρ ^ n) ∧
    ∀ κ : ℂ, κ ≠ 0 → ‖κ‖ ≤ ρ → ∃ v w : ℂ,
      HasSum (fun n => PowerSeries.coeff n (toC (QCalculus.FigureEightStokesQSeries.diagJump ℤ)) * κ ^ n) v ∧
      HasSum (fun n => PowerSeries.coeff n (toC (QCalculus.FigureEightStokesQSeries.offJump ℤ)) * κ ^ n) w ∧
      stDiag κ * (1 - v) = 1 ∧ stDiag κ * w = stOff κ := by
  obtain ⟨d, hd⟩ : ∃ d, d = toC (QCalculus.FigureEightStokesQSeries.stokesPlus ℤ).m00 := ⟨_, rfl⟩
  obtain ⟨c, hc⟩ : ∃ c, c = toC (QCalculus.FigureEightStokesQSeries.stokesPlus ℤ).m10 := ⟨_, rfl⟩
  obtain ⟨i, hi⟩ : ∃ i, i = toC (QCalculus.FigureEightStokesQSeries.invDiag ℤ) := ⟨_, rfl⟩
  have di : d * i = 1 := by
    rw [hd, hi, ← map_mul, QCalculus.FigureEightStokesQSeries.stokesPlus_a_mul_invDiag, map_one]
  have eD : toC (QCalculus.FigureEightStokesQSeries.diagJump ℤ) =
      PowerSeries.C 1 * PowerSeries.X ^ 0 + PowerSeries.C (-1) * PowerSeries.X ^ 0 * i := by
    rw [QCalculus.FigureEightStokesQSeries.diagJump, map_sub, map_one, hi]; simp [sub_eq_add_neg]
  have eO : toC (QCalculus.FigureEightStokesQSeries.offJump ℤ) = PowerSeries.C (-1) * PowerSeries.X ^ 0 * c * i := by
    rw [QCalculus.FigureEightStokesQSeries.offJump, map_mul, map_neg, hi, hc]; simp
  -- the values of the two entries for `|κ| ≤ 1/8`
  have ev8 : ∀ κ : ℂ, κ ≠ 0 → ‖κ‖ ≤ 1 / 8 → (∃ M, Evals (1 / 8) κ d M (stDiag κ)) ∧
      ∃ M, Evals (1 / 8) κ c M (-stOff κ) := fun κ h0 hκ => by
    have r0 : (0 : ℝ) ≤ 1 / 8 := by norm_num
    obtain ⟨⟨M1, a1⟩, M2, a2⟩ := evals_G h0 hκ 1
    obtain ⟨⟨M3, a3⟩, M4, a4⟩ := evals_G h0 hκ 0
    rw [pow_one, mul_inv_cancel₀ h0] at a1 a2
    rw [pow_zero, one_mul] at a3 a4
    have hv := evals_mul r0 hκ a1 a2
    refine ⟨⟨M1 * M2, ?_⟩, ‖(1 / 2 : ℂ)‖ * (1 / 8) ^ 0 * (M3 * M2 + M4 * M1) + M1 * M2, ?_⟩
    · rw [hd, QCalculus.FigureEightStokesQSeries.stokesPlus_a, map_mul]
      convert hv using 1
      rw [stDiag, gW]; push_cast; ring
    · have e : c = PowerSeries.C (1 / 2) * PowerSeries.X ^ 0 *
          (toC (QCalculus.FigureEightStokesQSeries.G ℤ 0 0) * toC (QCalculus.FigureEightStokesQSeries.G ℤ 1 1) +
            toC (QCalculus.FigureEightStokesQSeries.G ℤ 1 0) * toC (QCalculus.FigureEightStokesQSeries.G ℤ 0 1)) +
          toC (QCalculus.FigureEightStokesQSeries.G ℤ 0 1) * toC (QCalculus.FigureEightStokesQSeries.G ℤ 1 1) := by
        have h := congrArg toC (QCalculus.FigureEightStokesQSeries.stokesPlus_c ℤ)
        simp only [map_add, map_mul, map_ofNat] at h
        rw [← hc] at h
        have half : PowerSeries.C (1 / 2 : ℂ) * 2 = 1 := by
          rw [← map_ofNat (PowerSeries.C (R := ℂ)) 2, ← map_mul]; norm_num
        rw [pow_zero, mul_one]
        linear_combination PowerSeries.C (1 / 2 : ℂ) * h - (c - toC (QCalculus.FigureEightStokesQSeries.G ℤ 0 1) *
          toC (QCalculus.FigureEightStokesQSeries.G ℤ 1 1)) * half
      rw [e]
      convert evals_add r0 (evals_mul r0 hκ (evals_monomial (1 / 8) κ (1 / 2) 0) (evals_add r0
        (evals_mul r0 hκ a3 a2) (evals_mul r0 hκ a4 a1))) hv using 1
      rw [stOff, stDiag, gW, gWm]; push_cast; ring
  -- the inverse converges on a smaller disc
  have sm : ∀ {p : PowerSeries ℂ} {r s : ℝ}, 0 ≤ r → r ≤ s → (Summable fun n => ‖PowerSeries.coeff n p‖ * s ^ n) →
      Summable fun n => ‖PowerSeries.coeff n p‖ * r ^ n := fun h0 h1 h2 =>
    h2.of_nonneg_of_le (fun n => by positivity) fun n =>
      mul_le_mul_of_nonneg_left (pow_le_pow_left₀ h0 h1 n) (norm_nonneg _)
  obtain ⟨⟨_, ⟨_, _, s1⟩, _⟩, _, ⟨_, _, s2⟩, _⟩ := ev8 (1 / 8) (by norm_num) (by norm_num)
  have d0 : PowerSeries.coeff 0 d ≠ 0 := by
    rw [hd, toC, PowerSeries.coeff_map, PowerSeries.coeff_zero_eq_constantCoeff_apply,
      QCalculus.FigureEightStokesQSeries.constantCoeff_stokesPlus_a, map_one]
    exact one_ne_zero
  obtain ⟨r, r0, r8, un⟩ := exists_isUnit (by norm_num : (0 : ℝ) < 1 / 8) ⟨d, s1.summable⟩ d0
  obtain ⟨j, hj⟩ := un.exists_right_inv
  have hj' : d * j.1 = 1 := congrArg Subtype.val hj
  have ij : j.1 = i := mul_left_cancel₀ (left_ne_zero_of_mul_eq_one di) (hj'.trans di.symm)
  have si : Summable fun n => ‖PowerSeries.coeff n i‖ * r ^ n := by rw [← ij]; exact j.2
  have ev : ∀ κ : ℂ, κ ≠ 0 → ‖κ‖ ≤ r → ∃ u v w M N : _, stDiag κ * u = 1 ∧ 1 + -1 * u = v ∧ w = stOff κ * u ∧
      Evals r κ (toC (QCalculus.FigureEightStokesQSeries.diagJump ℤ)) M v ∧
      Evals r κ (toC (QCalculus.FigureEightStokesQSeries.offJump ℤ)) N w := fun κ h0 hκ => by
    obtain ⟨⟨_, _, e1⟩, _, _, e2⟩ := ev8 κ h0 (hκ.trans r8)
    have vi : Summable fun n => PowerSeries.coeff n i * κ ^ n := by
      refine si.of_norm_bounded fun n => ?_
      rw [norm_mul, norm_pow]
      exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (norm_nonneg _) hκ n) (norm_nonneg _)
    have E1 : Evals r κ d _ _ := ⟨⟨_, le_rfl, (sm r0.le r8 s1.summable).hasSum⟩, e1⟩
    have E2 : Evals r κ c _ _ := ⟨⟨_, le_rfl, (sm r0.le r8 s2.summable).hasSum⟩, e2⟩
    have E3 : Evals r κ i _ _ := ⟨⟨_, le_rfl, si.hasSum⟩, vi.hasSum⟩
    have pr := (evals_mul r0.le hκ E1 E3).2
    rw [di] at pr
    have o := (evals_monomial r κ 1 0).2
    rw [map_one, pow_zero, one_mul] at o
    have F1 := evals_add r0.le (evals_monomial r κ 1 0) (evals_mul r0.le hκ (evals_monomial r κ (-1) 0) E3)
    have F2 := evals_mul r0.le hκ (evals_mul r0.le hκ (evals_monomial r κ (-1) 0) E2) E3
    rw [← eD] at F1
    rw [← eO] at F2
    exact ⟨_, _, _, _, _, pr.unique (by simpa using o), by simp, by simp, F1, F2⟩
  have rn : ‖(r : ℂ)‖ ≤ r := by rw [Complex.norm_real, Real.norm_of_nonneg r0.le]
  obtain ⟨_, _, _, _, _, _, _, _, ⟨⟨_, _, t1⟩, _⟩, ⟨_, _, t2⟩, _⟩ := ev r (by exact_mod_cast r0.ne') rn
  refine ⟨r, r0, r8, t1.summable, t2.summable, fun κ h0 hκ => ?_⟩
  obtain ⟨u, v, w, _, _, h1, h2, h3, h4, h5⟩ := ev κ h0 hκ
  exact ⟨v, w, h4.2, h5.2, by rw [← h2]; linear_combination h1, by rw [h3]; linear_combination stOff κ * h1⟩


end QOU.QCalculus.FigureEightResurgence
