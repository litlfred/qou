import QOU.Transcendental.MathlibExt.StateAxis.KernelUpper
import QOU.Transcendental.MathlibExt.StateAxis.AxisRoot
import QOU.Transcendental.MathlibExt.FigureEightGrowth.GrowthFunction.NormCLiTwoLe

/-!
# The integrand in the half strip

One step towards the state integral with `φ_b^{A+D}` for `b²` on the imaginary axis.

Archimedean step: T3 bent_strip_le
-/

set_option autoImplicit false

namespace Complex.StateAxis

open MeasureTheory Filter Topology Set

open Complex.Faddeev QOU.MathlibExt in
/-- **Decay in the upper half of a vertical strip**, for `ζ = 0` and `b² = it`: with `z = 2bw − 1 − it` above the real axis and to
the left of `Re z = 1`, the integrand is at most a multiple of `e^{−π(1 + t − 4βx)y/β}`, where `β = Re b`, `w = x + iy`. -/
theorem bent_strip_le {t : ℝ} (ht : 0 < t) (t1 : 2 * Real.pi * t ≤ 1) {b : ℂ} (hr : 0 < b.re) (hb : b ^ 2 = t * I) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ w : ℂ, 0 ≤ 2 * b.re * (w.re + w.im) - t → 2 * b.re * (w.re - w.im) ≤ 2 → 4 * b.re * w.re ≤ 1 + t →
      ‖powKernel 2 1 b 0 w‖ ≤ C * Real.exp (-(Real.pi * (1 + t - 4 * b.re * w.re) / b.re * w.im)) := by
  have pi := Real.pi_pos
  have tt : t ≤ 1 := by nlinarith [Real.two_le_pi]
  obtain ⟨eb, et⟩ := axis_root ht hb
  obtain ⟨S, hS⟩ : ∃ S : ℝ, ∀ x : ℂ, ‖x‖ ≤ 1 → (cLiTwo x).re ≤ S := ⟨Real.pi ^ 2 / 6, fun x hx =>
    (le_abs_self _).trans ((abs_re_le_norm _).trans (MathlibExt.FigureEightGrowth.norm_cLiTwo_le hx))⟩
  refine ⟨Real.exp 54 * Real.exp (3 / (2 * Real.pi) * S / t + Real.pi / 2 / t), by positivity, fun w h1 h2 h3 => ?_⟩
  obtain ⟨β, hβ⟩ : ∃ β, β = b.re := ⟨_, rfl⟩
  have hr' := hr
  rw [← hβ] at eb et h1 h2 h3 hr ⊢
  obtain ⟨z, hz⟩ : ∃ z, z = 2 * b * w - 1 - t * I := ⟨_, rfl⟩
  have re : z.re = 2 * β * (w.re - w.im) - 1 := by rw [hz, eb]; simp; ring
  have im : z.im = 2 * β * (w.re + w.im) - t := by rw [hz, eb]; simp; ring
  have k := kernel_upper (A := 2) (D := 1) rfl 0 ht t1 (w := w) (z := z) hr' hb (by rw [hb, hz]; ring) (by rw [im]; exact h1)
    (by rw [re]; linarith)
  rw [ofReal_zero, zero_div] at k
  refine k.trans ?_
  rw [mul_assoc]
  refine mul_le_mul_of_nonneg_left ?_ (Real.exp_pos _).le
  rw [← Real.exp_add]
  refine Real.exp_le_exp.2 ?_
  have n : ‖-exp (Real.pi * I * z)‖ ≤ 1 := by
    rw [norm_neg, norm_exp, show (Real.pi * I * z : ℂ) = ((Real.pi : ℝ) : ℂ) * (I * z) by ring, re_ofReal_mul, I_mul_re,
      Real.exp_le_one_iff, im]
    nlinarith
  have s := hS _ n
  rw [upper]
  generalize (cLiTwo (-exp (Real.pi * I * z))).re = L at s
  have sq : (z ^ 2).re = (1 + t - 4 * β * w.re) * (4 * β * w.im + (1 - t)) := by
    rw [sq, mul_re, re, im]; ring
  have e : (3 / (2 * Real.pi) * L - (2 : ℕ) * Real.pi / 4 * ((z ^ 2).re - 1) + Real.pi * 0 * (1 + z.re)) / t =
      3 / (2 * Real.pi) * L / t + Real.pi / 2 / t - Real.pi * (1 + t - 4 * β * w.re) / β * w.im -
        Real.pi / 2 * ((1 + t - 4 * β * w.re) * (1 - t)) / t := by
    rw [sq, ← et]; push_cast; field_simp; ring
  rw [e]
  have p1 : 3 / (2 * Real.pi) * L / t ≤ 3 / (2 * Real.pi) * S / t := by gcongr
  have p2 : 0 ≤ Real.pi / 2 * ((1 + t - 4 * β * w.re) * (1 - t)) / t :=
    div_nonneg (mul_nonneg (by positivity) (mul_nonneg (by linarith) (by linarith))) ht.le
  linarith

end Complex.StateAxis
