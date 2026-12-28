import QOU.Transcendental.QCalculus.FiveTwoResurgence.StNorm
import QOU.Transcendental.QCalculus.FiveTwoResurgence.CrudeJet
import QOU.Transcendental.QCalculus.FigureEightResurgence.NormEEq

/-!
# The crude bound in the open quadrant

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 st_crude
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology MeasureTheory
open Complex.Faddeev
open FigureEightResurgence (nrm)

open QOU.QCalculus.GaroufalidisWheelerSlash in
/-- **The crude bound**: in the open first quadrant the integrals at `ζ = m/b`, `|m| ≤ 1`, are at most `e^{C/Im b²}`. -/
theorem st_crude : ∃ C : ℝ, 0 < C ∧ ∀ {A D : ℕ} {G : ℂ → ℂ → ℂ}, A + D = 3 → A ≠ 0 → D ≠ 0 → IsPower A D G → ∀ (m : ℤ),
    |m| ≤ 1 → ∀ b : ℂ, 0 < b.re → 0 < b.im → ‖b‖ < 1 → ‖st G m b‖ ≤ Real.exp (C / (b ^ 2).im) := by
  refine ⟨5000, by norm_num, fun {A D G} hAD hA hD hG m hm b hb hi h1 => ?_⟩
  have b0 : b ≠ 0 := by rintro rfl; simp at hb
  have pi := Real.pi_gt_three
  rw [st_norm hAD hA hD hG m hb hi h1]
  have p0 : e (-1 / b ^ 2) ≠ 0 := exp_ne_zero _
  obtain ⟨n1, n2⟩ := FigureEightResurgence.norm_e_eq (b ^ 2)
  have y0 : 0 < (b ^ 2).im := by rw [sq, mul_im]; nlinarith [mul_pos hb hi]
  have t1 : ‖b ^ 2‖ ≤ 1 := by rw [norm_pow]; exact pow_le_one₀ (norm_nonneg _) h1.le
  have t0 : 0 < ‖b ^ 2‖ := norm_pos_iff.2 (pow_ne_zero 2 b0)
  have yt : (b ^ 2).im ≤ ‖b ^ 2‖ := im_le_norm _
  have ns : normSq (b ^ 2) ≤ 1 := by rw [normSq_eq_norm_sq]; exact pow_le_one₀ (norm_nonneg _) t1
  have ns0 : 0 < normSq (b ^ 2) := normSq_pos.2 (pow_ne_zero 2 b0)
  have ti : ‖(b ^ 2)⁻¹‖ ≤ 1 / (b ^ 2).im := by rw [norm_inv, ← one_div]; gcongr
  have A2 : A ≤ 2 := by omega
  have D2 : D ≤ 2 := by omega
  have qy : ‖e (b ^ 2)‖ ≤ Real.exp (-(b ^ 2).im) := by rw [n1]; exact Real.exp_le_exp.2 (by nlinarith)
  have py : ‖e (-1 / b ^ 2)‖ ≤ Real.exp (-(b ^ 2).im) := by
    rw [n2]
    have : (b ^ 2).im ≤ (b ^ 2).im / normSq (b ^ 2) := le_div_self y0.le ns0 ns
    exact Real.exp_le_exp.2 (by nlinarith)
  generalize (b ^ 2).im = y at *
  generalize (b ^ 2)⁻¹ = T at *
  generalize b ^ 2 = τ at *
  generalize e τ = q at *
  generalize e (-1 / τ) = p at *
  have y1 : y ≤ 1 := yt.trans t1
  have q1 : ‖q‖ ≤ 1 := qy.trans (Real.exp_le_one_iff.2 (by linarith))
  have p1 : ‖p‖ ≤ 1 := py.trans (Real.exp_le_one_iff.2 (by linarith))
  have pm : ‖p ^ m‖ * ‖p‖ ≤ 1 := by
    have h : m = -1 ∨ m = 0 ∨ m = 1 := by have := abs_le.1 hm; omega
    rcases h with rfl | rfl | rfl
    · rw [zpow_neg_one, ← norm_mul, inv_mul_cancel₀ p0, norm_one]
    · rw [zpow_zero, norm_one, one_mul]; exact p1
    · rw [zpow_one]; exact mul_le_one₀ p1 (norm_nonneg _) p1
  have mc : ‖(m : ℂ)‖ ≤ 1 := by rw [Complex.norm_intCast]; exact_mod_cast hm
  obtain ⟨W, hW⟩ : ∃ W, W = 1824 * Real.exp (6 / y) * (1 / y) ^ 5 := ⟨_, rfl⟩
  have hW' : W = 608 * (3 * Real.exp (6 / y)) * (1 / y) ^ 5 := by rw [hW]; ring
  have T0 : 0 < 3 * Real.exp (6 / y) := by positivity
  have q1' : ‖(1 : ℂ)‖ * ‖q‖ ≤ 1 := by rw [norm_one, one_mul]; exact q1
  obtain ⟨a0, a1, a2⟩ := crude_jet hD D2 y0 y1 (X := 1) (c := 0) qy q1' (by simp) T0 (crude_term hD y0 y1 qy q1').1 hW'
  obtain ⟨b0, b1, b2⟩ := crude_jet hA A2 y0 y1 py pm mc T0 (crude_term hA y0 y1 py pm).1 hW'
  obtain ⟨Y, hY⟩ : ∃ Y, Y = 1 / y := ⟨_, rfl⟩
  have Y1 : 1 ≤ Y := by rw [hY, le_div_iff₀ y0]; linarith
  have W0 : 0 ≤ W := (norm_nonneg _).trans a0
  rw [← hY] at a1 a2 b1 b2 ti hW
  have B : ‖τ * serTwo D 0 q 1 * jetZero A p (p ^ m) - 2 * serOne D 0 q 1 * serOne A m p (p ^ m) +
      T * jetZero D q 1 * serTwo A m p (p ^ m)‖ / 2 ≤ 600 * Y ^ 5 * W ^ 2 := by
    have h1 : ‖τ * serTwo D 0 q 1 * jetZero A p (p ^ m)‖ ≤ 1 * (300 * Y ^ 4 * W) * W := by
      rw [norm_mul, norm_mul]; gcongr
    have h2 : ‖2 * serOne D 0 q 1 * serOne A m p (p ^ m)‖ ≤ 2 * (15 * Y ^ 2 * W) * (15 * Y ^ 2 * W) := by
      rw [norm_mul, norm_mul, Complex.norm_ofNat]; gcongr
    have h3 : ‖T * jetZero D q 1 * serTwo A m p (p ^ m)‖ ≤ Y * W * (300 * Y ^ 4 * W) := by
      rw [norm_mul, norm_mul]; gcongr
    have k := (norm_add_le (τ * serTwo D 0 q 1 * jetZero A p (p ^ m) - 2 * serOne D 0 q 1 * serOne A m p (p ^ m))
      (T * jetZero D q 1 * serTwo A m p (p ^ m))).trans (add_le_add (norm_sub_le _ _) le_rfl)
    have y45 : Y ^ 4 * W ^ 2 ≤ Y ^ 5 * W ^ 2 := by gcongr; exact Y1; norm_num
    have y5 : 0 ≤ Y ^ 5 * W ^ 2 := by positivity
    calc _ ≤ (1 * (300 * Y ^ 4 * W) * W + 2 * (15 * Y ^ 2 * W) * (15 * Y ^ 2 * W) + Y * W * (300 * Y ^ 4 * W)) / 2 :=
          div_le_div_of_nonneg_right (k.trans (add_le_add (add_le_add h1 h2) h3)) zero_le_two
      _ = 375 * (Y ^ 4 * W ^ 2) + 150 * (Y ^ 5 * W ^ 2) := by ring
      _ ≤ _ := by linarith
  refine B.trans ?_
  have ex : ∀ (c : ℝ), c ≤ Real.exp c := fun c => by linarith [Real.add_one_le_exp c]
  have cY : ∀ c : ℝ, 0 ≤ c → c ≤ Real.exp (c * Y) := fun c hc =>
    (le_mul_of_one_le_right hc Y1).trans (ex _)
  have e15 : Y ^ 15 ≤ Real.exp (15 * Y) := by
    have := pow_le_pow_left₀ (by positivity) (ex Y) 15
    rwa [← Real.exp_nat_mul] at this
  have e6 : Real.exp (6 / y) ^ 2 = Real.exp (12 * Y) := by rw [← Real.exp_nat_mul, hY]; congr 1; push_cast; ring
  have c1 := cY 600 (by norm_num)
  have c2 := cY 1824 (by norm_num)
  calc 600 * Y ^ 5 * W ^ 2 = 600 * (1824 * 1824) * Y ^ 15 * Real.exp (6 / y) ^ 2 := by rw [hW]; ring
    _ ≤ Real.exp (600 * Y) * (Real.exp (1824 * Y) * Real.exp (1824 * Y)) * Real.exp (15 * Y) * Real.exp (12 * Y) := by
        rw [e6]; gcongr
    _ = Real.exp ((600 + 1824 + 1824 + 15 + 12) * Y) := by simp only [← Real.exp_add]; congr 1; ring
    _ ≤ _ := Real.exp_le_exp.2 (by rw [div_eq_mul_one_div, ← hY]; gcongr; norm_num)

end QOU.QCalculus.FiveTwoResurgence
