import QOU.Transcendental.QCalculus.GaroufalidisWheelerStateTheorem.Defs
import QOU.Transcendental.QCalculus.GaroufalidisWheelerStateTheorem.TenMulExpLt
import QOU.Transcendental.QCalculus.GaroufalidisWheelerStateTheorem.LineStateTail

/-!
# `GaroufalidisWheelerStateTheorem`, step 3 of 7: `state_eq_near`

One archimedean step per module; the overview is in `GaroufalidisWheelerStateTheorem.lean`.

Archimedean step: T2 state_eq_near
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerFigureEight

open Complex Topology Filter MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash
open Complex.Faddeev MathlibExt.QPochhammerTheta

/-- Near `τ = i` on the unit circle, the state integral is the residue series. -/
theorem state_eq_near {G : ℂ → ℂ → ℂ}
    (ha : ∀ ζ b, 0 < b.re → AnalyticAt ℂ (fun p : ℂ × ℂ => G p.1 p.2) (ζ, b))
    (hG : ∀ ζ b, 0 < b.re → |ζ.re| < stripWidth b → G ζ b = stateWide ζ b)
    {b ζ : ℂ} (hb : NearI b) (hζ : |ζ.re| < 1 / 5) : G ζ b = residueSeries ζ b := by
  have hb' := hb
  obtain ⟨h1, h2, h3, h4⟩ := hb'
  have hb0 : b ≠ 0 := by rintro rfl; simp at h1
  have hn : normSq b = 1 := by rw [normSq_apply]; linarith
  have hire : b⁻¹.re = b.re := by rw [inv_re, hn, div_one]
  have hc : 2 / 5 < b.re := by
    have : b.im ≤ 1 := by nlinarith [sq_nonneg b.re]
    nlinarith
  have hw : stripWidth b = 2 * b.re := by
    unfold stripWidth; rw [add_re, hire, min_self]; ring
  -- the difference equations hold for all `ζ`
  have stepG : ∀ β, β = b ∨ β = b⁻¹ → ∀ z, G (z + β) b + G (z - β) b =
      (2 - exp (-(2 * Real.pi * I * z * β))) * G z b := by
    intro β hβ z
    have hβr : β.re = b.re := by rcases hβ with rfl | rfl; exacts [rfl, hire]
    have an : ∀ s : ℂ, AnalyticOnNhd ℂ (fun z => G (z + s) b) Set.univ := fun s z _ =>
      AnalyticAt.comp' (g := fun p : ℂ × ℂ => G p.1 p.2) (f := fun z => (z + s, b))
        (ha (z + s) b h1) ((analyticAt_id.add analyticAt_const).prod analyticAt_const)
    have L : AnalyticOnNhd ℂ (fun z => G (z + β) b + G (z - β) b) Set.univ := fun z hz =>
      ((an β z hz).add (an (-β) z hz)).congr (Eventually.of_forall fun z => by
        simp [sub_eq_add_neg])
    have R : AnalyticOnNhd ℂ (fun z => (2 - exp (-(2 * Real.pi * I * z * β))) * G z b) Set.univ :=
      fun z hz => ((show AnalyticAt ℂ (fun z : ℂ => 2 - exp (-(2 * Real.pi * I * z * β))) z by
        fun_prop).mul (an 0 z hz)).congr (Eventually.of_forall fun z => by simp)
    refine L.eqOn_of_preconnected_of_eventuallyEq R isPreconnected_univ (Set.mem_univ 0) ?_
      (Set.mem_univ z)
    have c0 : ContinuousAt (fun z : ℂ => |z.re|) 0 := by fun_prop
    filter_upwards [c0.eventually (gt_mem_nhds (by simpa using h1 : |(0 : ℂ).re| < b.re))] with z hz
    have t1 : |(z + β).re| < 2 * b.re := by
      rw [add_re, hβr]; have := abs_lt.1 hz; rw [abs_lt]; constructor <;> linarith
    have t2 : |(z - β).re| < 2 * b.re := by
      rw [sub_re, hβr]; have := abs_lt.1 hz; rw [abs_lt]; constructor <;> linarith
    rw [hG _ b h1 (hw ▸ t1), hG _ b h1 (hw ▸ t2), hG _ b h1 (by rw [hw]; linarith)]
    exact stateWide_step h1 hβ (by rw [hire, min_self, hβr]; linarith) (by rw [hw, hβr]; linarith)
  set D : ℂ → ℂ := fun z => G z b - residueSeries z b
  have stepD : ∀ β, β = b ∨ β = b⁻¹ → ∀ z, D (z + β) + D (z - β) =
      (2 - exp (-(2 * Real.pi * I * z * β))) * D z := fun β hβ z => by
    simp only [D]
    linear_combination stepG β hβ z - residueSeries_step h1 h2 hβ z
  obtain ⟨hq, hq'⟩ := norm_q_lt h1 h2
  -- the two norms on the unit circle
  have im2 : (b ^ 2).im = 2 * (b.re * b.im) := by rw [sq, mul_im]; ring
  have im2' : (-1 / b ^ 2).im = 2 * (b.re * b.im) := by
    rw [neg_div, neg_im, one_div, inv_im, map_pow, hn, one_pow, div_one, neg_neg, im2]
  have ne' : ∀ x : ℂ, ‖e x‖ = Real.exp (-(2 * Real.pi * x.im)) := fun x => by
    unfold e; rw [norm_exp]; congr 1; simp
  have r1 : (10 : ℝ) * ‖e (b ^ 2)‖ < 1 := by
    rw [ne', im2]; exact ten_mul_exp_lt (by linarith)
  have r2 : (10 : ℝ) * ‖e (-1 / b ^ 2)‖ < 1 := by
    rw [ne', im2']; exact ten_mul_exp_lt (by linarith)
  -- the decay
  have decay : ∀ p : ℂ, |p.re| < 3 / 2 * b.re →
      Tendsto (fun k : ℕ => (10 : ℂ) ^ k * D (p + k * (b⁻¹ - b))) atTop (𝓝 0) := by
    intro p hp
    have T := (lineState_tail hb p).sub (residueSeries_tail h1 h2 (by norm_num) r1 r2 p)
    rw [sub_zero] at T
    refine T.congr fun k => ?_
    have hre : (p + k * (b⁻¹ - b)).re = p.re := by simp [hire]
    have hs : |(p + k * (b⁻¹ - b)).re| < stripWidth b := by rw [hre, hw]; linarith
    have adm : Admissible (-(b.re / 2)) b (p + k * (b⁻¹ - b)) :=
      ⟨by linarith, by linarith, by rw [hire]; linarith, by rw [hre, add_re, hire]; linarith⟩
    simp only [D]
    rw [hG _ b h1 hs, stateWide, stateStrip_eq h1 (pickLine_admissible h1 hs) adm, stateStrip]
    push_cast
    ring
  have ei : ∀ x, exp (-(2 * Real.pi * I * x)) = e (-x) := fun x => by unfold e; congr 1; ring
  have per : ∀ n : ℤ, e n = 1 := fun n => by
    unfold e; exact exp_eq_one_iff.2 ⟨n, by push_cast; ring⟩
  have pw : ∀ x : ℂ, ∀ n : ℤ, e (n * x) = e x ^ n := fun x n => by
    unfold e; rw [← exp_int_mul]; congr 1; ring
  have fin := LatticeRecursion.block_eq_zero
    (a := fun m n => D (ζ - b + m * b + n * b⁻¹))
    (ε := fun m => e (-((ζ - b) * b)) * e (b ^ 2) ^ (-m))
    (ε' := fun n => e (-((ζ - b) * b⁻¹)) * e (-1 / b ^ 2) ^ n) (fun m n => by
      have := stepD b (Or.inl rfl) (ζ - b + m * b + n * b⁻¹)
      rw [mul_assoc (2 * Real.pi * I), ei, show -((ζ - b + m * b + n * b⁻¹) * b) =
        -((ζ - b) * b) + (-m : ℤ) * b ^ 2 + (-n : ℤ) by push_cast; field_simp; ring,
        e_add, e_add, per, mul_one, pw] at this
      dsimp only
      rw [← this]
      push_cast
      congr 2 <;> ring) (fun m n => by
      have := stepD b⁻¹ (Or.inr rfl) (ζ - b + m * b + n * b⁻¹)
      rw [mul_assoc (2 * Real.pi * I), ei, show -((ζ - b + m * b + n * b⁻¹) * b⁻¹) =
        -((ζ - b) * b⁻¹) + n * (-1 / b ^ 2) + (-m : ℤ) by push_cast; field_simp; ring,
        e_add, e_add, per, mul_one, pw] at this
      dsimp only
      rw [← this]
      push_cast
      congr 2 <;> ring)
    (by
      have := (tendsto_pow_atTop_nhds_zero_of_norm_lt_one hq).const_mul (e (-((ζ - b) * b)))
      simpa using this)
    (by
      have := (tendsto_pow_atTop_nhds_zero_of_norm_lt_one hq').const_mul (e (-((ζ - b) * b⁻¹)))
      simpa using this)
    (fun i j i0 i1 j0 j1 => by
      have hi : (0 : ℝ) ≤ i ∧ (i : ℝ) ≤ 1 := ⟨by exact_mod_cast i0, by exact_mod_cast i1⟩
      have hj : (0 : ℝ) ≤ j ∧ (j : ℝ) ≤ 1 := ⟨by exact_mod_cast j0, by exact_mod_cast j1⟩
      have hre : (ζ - b + i * b + j * b⁻¹).re = ζ.re + (i + j - 1) * b.re := by
        simp [hire]; ring
      have hz := abs_lt.1 hζ
      refine (decay (ζ - b + i * b + j * b⁻¹) (by
        rw [hre, abs_lt]
        have m1 := mul_nonneg hi.1 h1.le
        have m2 := mul_nonneg hj.1 h1.le
        have m3 := mul_le_mul_of_nonneg_right hi.2 h1.le
        have m4 := mul_le_mul_of_nonneg_right hj.2 h1.le
        constructor <;> linarith)).congr fun k => ?_
      congr 2
      push_cast; ring)
  have : D ζ = 0 := by
    have h := fin
    simpa using h
  exact sub_eq_zero.1 this

end QOU.QCalculus.GaroufalidisWheelerFigureEight
