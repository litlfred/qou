import QOU.Transcendental.MathlibExt.PowerStateIntegral.PowLineStep
import QOU.Transcendental.MathlibExt.PowerStateIntegral.ResFunTail
import QOU.Transcendental.MathlibExt.PowerStateIntegral.PowNumerZeta
import QOU.Transcendental.MathlibExt.PowerStateIntegral.PowLineTail
import QOU.Transcendental.MathlibExt.PowerStateIntegral.EqZeroOfSteps
import QOU.Transcendental.QCalculus.GaroufalidisWheelerStateTheorem.TenMulExpLt

/-!
# The integral is the sum of its residues, for `b` near `e^{πi/4}`

One step of `PowerStateIntegral.lean`.

The difference of the two sides satisfies the two difference equations and decays faster than any solution can. So it vanishes on a small strip of parameters.

Archimedean step: T3 powLine_eq_near
-/

set_option autoImplicit false

namespace Complex.Faddeev

open MeasureTheory Filter Topology Set

open QOU.QCalculus.GaroufalidisWheelerSlash (e e_add)
open QOU.QCalculus.GaroufalidisWheelerFigureEight (NearI)

/-- On a narrow strip of parameters the integral is the sum of the residues at all poles. -/
theorem powLine_eq_near {A D : ℕ} (hAD : A + D = 3) (hA : A ≠ 0) (hD : D ≠ 0) {b ζ : ℂ} (hb : NearI b)
    (l : -(7 / 4 * A) * b.re < ζ.re) (u : ζ.re < (-(7 / 4 * A) + 1 / 4) * b.re) :
    powLine A D (-(3 / 4 * b.re)) b ζ + 2 * Real.pi * coef2 (powNumer A D b ζ) =
      2 * Real.pi * coef2 (resFun A D b ζ) := by
  have hb' := hb
  obtain ⟨h1, h2, h3, h4⟩ := hb'
  have hb0 : b ≠ 0 := by rintro rfl; simp at h1
  have hn : normSq b = 1 := by rw [normSq_apply]; linarith
  have hire : b⁻¹.re = b.re := by rw [inv_re, hn, div_one]
  have hQ : (b + b⁻¹).re = 2 * b.re := by rw [add_re, hire]; ring
  have Ac : (A : ℝ) = 3 - D := by rw [← Nat.cast_ofNat, ← hAD]; push_cast; ring
  -- the two norms on the unit circle
  have im2 : (b ^ 2).im = 2 * (b.re * b.im) := by rw [sq, mul_im]; ring
  have im2' : (-1 / b ^ 2).im = 2 * (b.re * b.im) := by
    rw [neg_div, neg_im, one_div, inv_im, map_pow, hn, one_pow, div_one, neg_neg, im2]
  have ne' : ∀ x : ℂ, ‖e x‖ = Real.exp (-(2 * Real.pi * x.im)) := fun x => by
    unfold e; rw [norm_exp]; congr 1; simp
  have tw : 20 * Real.exp (-(2 * Real.pi * (2 * (b.re * b.im)))) < 1 := by
    have a := QOU.QCalculus.GaroufalidisWheelerFigureEight.ten_mul_exp_lt h4
    have e2 : Real.exp (-(2 * Real.pi * (2 * (b.re * b.im)))) = Real.exp (-(2 * Real.pi * (b.re * b.im))) ^ 2 := by
      rw [← Real.exp_nat_mul]; congr 1; push_cast; ring
    rw [e2]
    have := Real.exp_pos (-(2 * Real.pi * (b.re * b.im)))
    nlinarith
  have r1 : 20 * ‖e (b ^ 2)‖ < 1 := by rw [ne', im2]; exact tw
  have r2 : 20 * ‖e (-1 / b ^ 2)‖ < 1 := by rw [ne', im2']; exact tw
  obtain ⟨F, hF⟩ : ∃ F : ℂ → ℂ, F = fun z => powLine A D (-(3 / 4 * b.re)) b z +
      2 * Real.pi * coef2 (powNumer A D b z) - 2 * Real.pi * coef2 (resFun A D b z) := ⟨_, rfl⟩
  -- the difference equations
  have step : ∀ β, β = b ∨ β = b⁻¹ → ∀ z : ℂ, -(7 / 4 * A) * b.re < z.re → z.re + 3 * b.re < 7 / 4 * D * b.re →
      F z - 3 * F (z + β) + 3 * F (z + 2 * β) - F (z + 3 * β) = (-1) ^ A * e (-((z + A * β) * β)) * F (z + A * β) := by
    intro β hβ z hz1 hz2
    have hβr : β.re = b.re := by rcases hβ with rfl | rfl; exacts [rfl, hire]
    have A0 : (0 : ℝ) ≤ A := A.cast_nonneg
    have str : ∀ t : ℝ, 0 ≤ t → t ≤ 3 → ∀ w : ℂ, w.re = z.re + t * b.re → InStrip A D (-(3 / 4 * b.re)) b w := by
      intro t t0 t3 w hw
      have m1 := mul_nonneg t0 h1.le
      have m2 := mul_le_mul_of_nonneg_right t3 h1.le
      constructor <;> rw [hQ, hw] <;> linarith
    have S := powLine_step hAD (b := b) (β := β) (ζ := z + A * β) h1 hβ (h := -(3 / 4 * b.re)) (by linarith) (by linarith)
      (by rw [hire]; linarith) (by rw [hβr]; linarith) (by rw [hβr, hire]; linarith)
      (str 0 le_rfl (by norm_num) _ (by simp)) (str 1 (by norm_num) (by norm_num) _ (by simp [hβr]; ring))
      (str 2 (by norm_num) (by norm_num) _ (by simp [hβr]; ring)) (str 3 (by norm_num) le_rfl _ (by simp [hβr]; ring))
    have N := coef2_powNumer_step A D h1 β (z + A * β)
    have T := (coef2_resFun_step hAD hA hD h1 h2 hβ (z + A * β)).2
    rw [show z + A * β - A * β = z by ring, show z + A * β + (1 - A) * β = z + β by ring,
      show z + A * β + (2 - A) * β = z + 2 * β by ring, show z + A * β + (3 - A) * β = z + 3 * β by ring] at S N T
    rw [hF]
    linear_combination S + 2 * Real.pi * N - 2 * Real.pi * T
  -- the decay
  have decay : ∀ p : ℂ, Tendsto (fun k : ℕ => (20 : ℝ) ^ k * ‖F (p + k * (b⁻¹ - b))‖) atTop (𝓝 0) := by
    intro p
    have T := (powLine_tail A D hb p).add ((resFun_tail hAD hA hD h1 h2 r1 r2 p).const_mul (2 * Real.pi))
    rw [mul_zero, add_zero] at T
    refine squeeze_zero (fun k => by positivity) (fun k => ?_) T
    rw [hF]
    dsimp only
    rw [show ∀ x y w : ℂ, x + 2 * Real.pi * y - 2 * Real.pi * w = x + 2 * Real.pi * (y - w) by intros; ring]
    refine (mul_le_mul_of_nonneg_left (norm_add_le _ _) (by positivity)).trans_eq ?_
    rw [norm_mul, show ‖(2 * Real.pi : ℂ)‖ = 2 * Real.pi by simp [abs_of_pos Real.pi_pos]]
    ring
  have : F ζ = 0 := eq_zero_of_steps hAD hA hD h1 h2 hire F step decay l (by rw [Ac] at u; linarith)
  rw [hF] at this
  exact sub_eq_zero.1 this

end Complex.Faddeev
