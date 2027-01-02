import QOU.Transcendental.QCalculus.FigureEightResurgence.TrigCube
import QOU.Transcendental.QCalculus.FigureEightResurgence.RatioDecay
import QOU.Transcendental.QCalculus.FigureEightResurgence.OneSubDivSinh
import QOU.Transcendental.QCalculus.FigureEightResurgence.RatioBounds
import QOU.Transcendental.QCalculus.FigureEightResurgence.ExpoIdentity

/-!
# The exponent near the saddle

One step of the chain in `FigureEightResurgence.lean`.

Expand sine and cosine to second order.

Archimedean step: T3 expo_near
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- **The exponent near the saddle, at one point `s`.** With `ω = 2y√t` the exponent is the volume term, a term
that integrates to `0`, the Gaussian term, and an error of size `√t`. -/
theorem expo_near {t s y : ℝ} (t0 : 0 < t) (t1 : t ≤ 1) (hs : 0 < s) :
    ‖((1 / t * ((2 / 3 - Real.sinh (2 / 3 * s) / Real.sinh s) / s ^ 2) : ℝ) : ℂ) -
      expo t (-(2 / 3) + (2 * y * √t : ℝ) * I) s -
      ((2 * y * √t / t * ((1 - s * Real.cosh (2 / 3 * s) / Real.sinh s) / s ^ 2) : ℝ) : ℂ) * I +
      ((2 * y ^ 2 * (Real.sinh (2 / 3 * s) / Real.sinh s) : ℝ) : ℂ)‖ ≤
    √t * ((40 * |y| ^ 3 + |y| + 1) * (300 * Real.exp (-(1 / 6) * s))) := by
  have S := Real.sinh_pos_iff.2 hs
  have T := Real.sinh_pos_iff.2 (mul_pos t0 hs)
  have w0 : 0 < √t := Real.sqrt_pos.2 t0
  have w1 : √t ≤ 1 := Real.sqrt_le_one.2 t1
  have w2 : √t ^ 2 = t := Real.sq_sqrt t0.le
  obtain ⟨ph0, ph1⟩ := one_sub_div_sinh (mul_pos t0 hs)
  obtain ⟨w, hw⟩ : ∃ w, w = √t := ⟨_, rfl⟩
  rw [← hw] at w0 w1 w2 ⊢
  obtain ⟨φ, hφ⟩ : ∃ φ, φ = t * s / Real.sinh (t * s) := ⟨_, rfl⟩
  rw [← hφ] at ph0 ph1
  have φ0 : 0 ≤ φ := by rw [hφ]; positivity
  obtain ⟨p, hp⟩ : ∃ p, p = Real.sinh (2 / 3 * s) / Real.sinh s := ⟨_, rfl⟩
  obtain ⟨c, hc⟩ : ∃ c, c = s * Real.cosh (2 / 3 * s) / Real.sinh s := ⟨_, rfl⟩
  obtain ⟨u, hu⟩ : ∃ u, u = 2 * y * w * s := ⟨_, rfl⟩
  have c0 : 0 ≤ c := by rw [hc]; have := Real.cosh_pos (2 / 3 * s); positivity
  have p0 : 0 ≤ p := by rw [hp]; exact div_nonneg (Real.sinh_nonneg_iff.2 (by positivity)) S.le
  obtain ⟨dec, pc⟩ := ratio_bounds hs hp hc
  obtain ⟨tc, ts⟩ := trig_cube u
  have us : |u| = 2 * |y| * w * s := by
    rw [hu, abs_mul, abs_mul, abs_mul, abs_of_pos hs, abs_of_pos w0, abs_two]
  have ts0 : 0 < t * s ^ 2 := by positivity
  have id := expo_identity (y := y) t0.ne' hs w2 hφ hp hc hu T.ne' S.ne'
  rw [← hp, ← hc, id]
  have q1 : |Real.cos u * φ - 1 + u ^ 2 / 2| ≤ |u| ^ 3 + (t * s) ^ 2 / 2 := by
    have e : Real.cos u * φ - 1 + u ^ 2 / 2 = (Real.cos u - 1 + u ^ 2 / 2) - Real.cos u * (1 - φ) := by ring
    have h : |Real.cos u * (1 - φ)| ≤ 1 * ((t * s) ^ 2 / 2) := by
      rw [abs_mul, abs_of_nonneg ph0]; gcongr; exact Real.abs_cos_le_one u
    rw [e]; refine (abs_sub _ _).trans ?_; linarith
  have q2 : |u - Real.sin u * φ| ≤ 2 * |u| ^ 3 + |u| * ((t * s) ^ 2 / 2) := by
    have e : u - Real.sin u * φ = (u - Real.sin u) + Real.sin u * (1 - φ) := by ring
    have h : |Real.sin u * (1 - φ)| ≤ |u| * ((t * s) ^ 2 / 2) := by
      rw [abs_mul, abs_of_nonneg ph0]; exact mul_le_mul Real.abs_sin_le_abs ph1 ph0 (abs_nonneg _)
    rw [e]; refine (abs_add_le _ _).trans ?_; linarith
  have y0 := abs_nonneg y
  have tw : t ≤ w := by rw [← w2]; nlinarith
  have b1 : |p * ((Real.cos u * φ - 1 + u ^ 2 / 2) / (t * s ^ 2))| ≤ w * ((8 * |y| ^ 3 + 1) * c) := by
    rw [abs_mul, abs_of_nonneg p0, abs_div, abs_of_pos ts0]
    calc _ ≤ p * ((|u| ^ 3 + (t * s) ^ 2 / 2) / (t * s ^ 2)) := by gcongr
      _ = w * (8 * |y| ^ 3 * (p * s)) + t / 2 * p := by rw [us, ← w2]; field_simp; ring
      _ ≤ w * (8 * |y| ^ 3 * c) + w * c := by
          gcongr
          · exact pc.2
          · linarith
          · exact pc.1
      _ = _ := by ring
  have b2 : |c * ((u - Real.sin u * φ) / (s * (t * s ^ 2)))| ≤ w * ((16 * |y| ^ 3 + |y|) * c) := by
    rw [abs_mul, abs_of_nonneg c0, abs_div, abs_of_pos (by positivity : 0 < s * (t * s ^ 2))]
    calc _ ≤ c * ((2 * |u| ^ 3 + |u| * ((t * s) ^ 2 / 2)) / (s * (t * s ^ 2))) := by gcongr
      _ = w * (16 * |y| ^ 3 * c) + w * (|y| * c * t) := by rw [us, ← w2]; field_simp; ring
      _ ≤ w * (16 * |y| ^ 3 * c) + w * (|y| * c * 1) := by gcongr
      _ = _ := by ring
  refine (norm_add_le _ _).trans ?_
  rw [norm_mul, norm_I, mul_one, norm_real, norm_real, Real.norm_eq_abs, Real.norm_eq_abs]
  calc _ ≤ w * ((8 * |y| ^ 3 + 1) * c) + w * ((16 * |y| ^ 3 + |y|) * c) := add_le_add b1 b2
    _ = w * ((24 * |y| ^ 3 + |y| + 1) * c) := by ring
    _ ≤ w * ((40 * |y| ^ 3 + |y| + 1) * (c * (1 + s))) := by
        have h1 : c ≤ c * (1 + s) := le_mul_of_one_le_right c0 (by linarith)
        have h2 : 24 * |y| ^ 3 + |y| + 1 ≤ 40 * |y| ^ 3 + |y| + 1 := by
          have : 0 ≤ |y| ^ 3 := by positivity
          linarith
        exact mul_le_mul_of_nonneg_left (mul_le_mul h2 h1 c0 (by positivity)) w0.le
    _ ≤ _ := by gcongr

end QOU.QCalculus.FigureEightResurgence
