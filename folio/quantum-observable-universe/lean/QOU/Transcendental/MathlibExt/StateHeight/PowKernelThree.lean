import QOU.Transcendental.MathlibExt.StateHeight.PowKernelStrip
import QOU.Transcendental.MathlibExt.StateHeight.PowKernelHalf
import QOU.Transcendental.MathlibExt.StateHeight.PowKernelNegLe
import QOU.Transcendental.MathlibExt.PowerStateIntegral.PowKernelAnalyticAt
import Mathlib.Analysis.Complex.Hadamard

/-!
# Three lines for the integrand of 5₂

One step towards the size of the state integrals near `b = 0`.

Archimedean step: T3 powKernel_three
-/

set_option autoImplicit false

namespace Complex.StateHeight

open MeasureTheory Set Filter Topology

open Complex.Faddeev in
/-- **The integrand of `5₂` at `ζ = −1/b` close to the line `Re w = b/2`**, by the three lines theorem between the lines
`Re w = b/4` and `Re w = b/2`. -/
theorem powKernel_three {b : ℝ} (hb : 0 < b) (hb1 : b ≤ 1 / 2) (y : ℝ) :
    ‖powKernel 2 1 b (-(b : ℂ)⁻¹) (((23 * b / 48 : ℝ) : ℂ) + y * I)‖ ≤
      (Real.exp 1 * b⁻¹ ^ 6) ^ (1 / 12 : ℝ) * Real.exp (-(Real.pi * b / 12 * |y|)) := by
  have pi := Real.pi_pos
  obtain ⟨M, hM⟩ := powKernel_strip hb hb1
  -- the factor
  have fac : ∀ (ε : ℝ) (w : ℂ), ‖exp (((ε * (2 * Real.pi) : ℝ) : ℂ) * (I * (w - b / 2) ^ 2))‖ =
      Real.exp (ε * (2 * Real.pi * (b - 2 * w.re) * w.im)) := fun ε w => by
    rw [norm_exp, re_ofReal_mul, I_mul_re, sq, mul_im, sub_re, sub_im]
    congr 1
    have e1 : ((b : ℂ) / 2).re = b / 2 := by rw [show (b : ℂ) / 2 = ((b / 2 : ℝ) : ℂ) by push_cast; ring, ofReal_re]
    have e2 : ((b : ℂ) / 2).im = 0 := by rw [show (b : ℂ) / 2 = ((b / 2 : ℝ) : ℂ) by push_cast; ring, ofReal_im]
    rw [e1, e2]; ring
  have key : ∀ ε : ℝ, |ε| = 1 → ‖powKernel 2 1 b (-(b : ℂ)⁻¹) (((23 * b / 48 : ℝ) : ℂ) + y * I)‖ *
      Real.exp (ε * (Real.pi * b / 12 * y)) ≤ (Real.exp 1 * b⁻¹ ^ 6) ^ (1 / 12 : ℝ) := fun ε hε => by
    obtain ⟨f, hf⟩ : ∃ f : ℂ → ℂ, ∀ w, f w = powKernel 2 1 b (-(b : ℂ)⁻¹) w *
      exp (((ε * (2 * Real.pi) : ℝ) : ℂ) * (I * (w - b / 2) ^ 2)) := ⟨_, fun _ => rfl⟩
    have nf : ∀ w, ‖f w‖ = ‖powKernel 2 1 b (-(b : ℂ)⁻¹) w‖ * Real.exp (ε * (2 * Real.pi * (b - 2 * w.re) * w.im)) := fun w => by
      rw [hf, norm_mul, fac]
    have up : ∀ a : ℝ, 0 ≤ a → ∀ v : ℝ, Real.exp (ε * (a * v)) ≤ Real.exp (a * |v|) := fun a ha v => by
      refine Real.exp_le_exp.2 ((le_abs_self _).trans ?_)
      rw [abs_mul, hε, one_mul, abs_mul, abs_of_nonneg ha]
    have wd : ∀ w : ℂ, w = (w.re : ℂ) + w.im * I := fun w => (re_add_im w).symm
    have df : ∀ w : ℂ, 0 < w.re → DifferentiableAt ℂ f w := fun w hw => by
      have a := powKernel_analyticAt (A := 2) (D := 1) (b := b) (ζ := -(b : ℂ)⁻¹) (w := w) (by simpa using hb) fun m n e => by
        have := congrArg Complex.re e
        rw [show (w * b : ℂ) = (b : ℂ) * w by ring, re_ofReal_mul,
          show (-(m + n * (b * b)) : ℂ) = ((-(m + n * (b * b)) : ℝ) : ℂ) by push_cast; ring, ofReal_re] at this
        have p : 0 < b * w.re := mul_pos hb hw
        have q : (0 : ℝ) ≤ m + n * (b * b) := by positivity
        linarith
      have d1 : DifferentiableAt ℂ (fun w => powKernel 2 1 b (-(b : ℂ)⁻¹) w) w :=
        (a.fun_comp (g := fun p : ℂ × ℂ × ℂ => powKernel 2 1 p.2.1 p.1 p.2.2) (f := fun w : ℂ => (-(b : ℂ)⁻¹, (b : ℂ), w))
          (analyticAt_const.prod (analyticAt_const.prod analyticAt_id))).differentiableAt
      rw [funext hf]
      exact d1.mul (by fun_prop)
    have cl : closure (HadamardThreeLines.verticalStrip (b / 4) (b / 2)) ⊆ HadamardThreeLines.verticalClosedStrip (b / 4) (b / 2) :=
      closure_minimal (fun w hw => ⟨hw.1.le, hw.2.le⟩) (isClosed_Icc.preimage continuous_re)
    have h := HadamardThreeLines.norm_le_interp_of_mem_verticalClosedStrip' (f := f) (l := b / 4) (u := b / 2)
      (z := ((23 * b / 48 : ℝ) : ℂ) + y * I) (a := Real.exp 1 * b⁻¹ ^ 6) (b := 1) (by linarith)
      (by constructor <;> simp <;> linarith)
      (DifferentiableOn.diffContOnCl fun w hw => (df w (by linarith [(cl hw).1])).differentiableWithinAt)
      ⟨M, by
        rintro _ ⟨w, hw, rfl⟩
        have k := hM w.re w.im hw.1 hw.2
        rw [← wd] at k
        change ‖f w‖ ≤ M
        rw [nf]
        have a0 : 0 ≤ 2 * Real.pi * (b - 2 * w.re) := 
          mul_nonneg (by positivity) (by have := hw.2; linarith)
        refine (mul_le_mul k (up _ a0 w.im) (Real.exp_pos _).le ((norm_nonneg _).trans k)).trans (le_of_eq ?_)
        rw [mul_assoc, ← Real.exp_add, neg_add_cancel, Real.exp_zero, mul_one]⟩
      (fun w hw => by
        have hw' : w.re = b / 4 := hw
        have k := powKernel_neg_le hb hb1 w.im
        rw [← hw', ← wd] at k
        rw [nf, hw']
        have a := up (Real.pi * b) (by positivity) w.im
        rw [show 2 * Real.pi * (b - 2 * (b / 4)) * w.im = Real.pi * b * w.im by ring]
        refine (mul_le_mul k a (Real.exp_pos _).le ((norm_nonneg _).trans k)).trans (le_of_eq ?_)
        rw [← mul_assoc, mul_assoc _ (Real.exp _) (Real.exp _), ← Real.exp_add, neg_add_cancel, Real.exp_zero, mul_one])
      (fun w hw => by
        have hw' : w.re = b / 2 := hw
        have k := powKernel_half hb w.im
        rw [← hw', ← wd] at k
        rw [nf, hw', show ε * (2 * Real.pi * (b - 2 * (b / 2)) * w.im) = 0 by ring, Real.exp_zero, mul_one]
        exact k)
    have zr : (((23 * b / 48 : ℝ) : ℂ) + y * I).re = 23 * b / 48 := by simp
    have zi : (((23 * b / 48 : ℝ) : ℂ) + y * I).im = y := by simp
    rw [nf, zr, zi, Real.one_rpow, mul_one, show 1 - (23 * b / 48 - b / 4) / (b / 2 - b / 4) = (1 / 12 : ℝ) by field_simp; ring,
      show 2 * Real.pi * (b - 2 * (23 * b / 48)) * y = Real.pi * b / 12 * y by ring] at h
    exact h
  have fin : ∀ {N a X : ℝ}, N * Real.exp a ≤ X → N ≤ X * Real.exp (-a) := fun {N a X} h => by
    calc N = N * Real.exp a * Real.exp (-a) := by rw [mul_assoc, ← Real.exp_add, add_neg_cancel, Real.exp_zero, mul_one]
      _ ≤ _ := by gcongr
  rcases le_total 0 y with hy | hy
  · have := fin (key 1 abs_one)
    rw [one_mul] at this
    rw [abs_of_nonneg hy]; exact this
  · have := fin (key (-1) (by simp))
    rw [neg_one_mul, ← mul_neg] at this
    rw [abs_of_nonpos hy]; exact this

end Complex.StateHeight
