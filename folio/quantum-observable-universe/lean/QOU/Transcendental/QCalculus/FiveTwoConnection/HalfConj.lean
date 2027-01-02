import QOU.Transcendental.QCalculus.FigureEightResurgence.KernelConj
import QOU.Transcendental.MathlibExt.PowerStateIntegral.PowKernelAnalyticAt

/-!
# Faddeev's function for real `b` under complex conjugation

One step of the chain in `FiveTwoConnection.lean`.

Archimedean step: T3 half_conj
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoConnection

open Complex Set Filter Topology

open Complex.Faddeev
open FigureEightResurgence (nrm)

/-- For real `b`, Faddeev's function times half of its Gaussian commutes with complex conjugation. -/
theorem half_conj {b : ℝ} (hb : 0 < b) {w : ℂ} (h0 : 0 < w.re) (h1 : w.re < b + b⁻¹) :
    (starRingEnd ℂ) (extension b ((starRingEnd ℂ) w) *
      exp (-(Real.pi * I * (((starRingEnd ℂ) w) ^ 2 - (b + (b : ℂ)⁻¹) * (starRingEnd ℂ) w + ((b : ℂ) ^ 2 + (b : ℂ)⁻¹ ^ 2 + 3) / 6) / 2))) =
    extension b w * exp (-(Real.pi * I * (w ^ 2 - (b + (b : ℂ)⁻¹) * w + ((b : ℂ) ^ 2 + (b : ℂ)⁻¹ ^ 2 + 3) / 6) / 2)) := by
  have hb' : 0 < (b : ℂ).re := by simpa using hb
  have hbi : 0 < b⁻¹ := inv_pos.2 hb
  let S : Set ℂ := {w | 0 < w.re} ∩ {w | w.re < b + b⁻¹}
  have cS : IsPreconnected S := ((convex_halfSpace_re_gt 0).inter (convex_halfSpace_re_lt _)).isPreconnected
  obtain ⟨g, hg⟩ : ∃ g : ℂ → ℂ, g = fun w => extension b w *
    exp (-(Real.pi * I * (w ^ 2 - (b + (b : ℂ)⁻¹) * w + ((b : ℂ) ^ 2 + (b : ℂ)⁻¹ ^ 2 + 3) / 6) / 2)) := ⟨_, rfl⟩
  have g2 : ∀ w, g w ^ 2 = nrm b * stateKernel b 0 w := fun w => by
    rw [hg, stateKernel, nrm]
    simp only [mul_pow, ← exp_nat_mul]
    rw [show ∀ a x y z : ℂ, a * (x ^ 2 * y * z) = x ^ 2 * (a * y * z) by intros; ring, ← exp_add, ← exp_add]
    congr 2
    push_cast; ring
  have np : ∀ w ∈ S, ∀ m n : ℕ, w * (b : ℂ) ≠ -(m + n * ((b : ℂ) * b)) := fun w hw m n h => by
    have h2 := congrArg re h
    rw [show w * (b : ℂ) = ((b : ℝ) : ℂ) * w by ring, re_ofReal_mul,
      show (-(m + n * ((b : ℂ) * b)) : ℂ) = ((-(m + n * (b * b)) : ℝ) : ℂ) by push_cast; ring, ofReal_re] at h2
    have h3 : 0 < b * w.re := mul_pos hb hw.1
    have h4 : (0 : ℝ) ≤ m + n * (b * b) := by positivity
    linarith
  have cg : ContinuousOn g S := fun w hw => by
    have a : ContinuousAt (fun w => powKernel 1 0 b 0 w) w :=
      ContinuousAt.comp (g := fun p : ℂ × ℂ × ℂ => powKernel 1 0 p.2.1 p.1 p.2.2) (f := fun w : ℂ => ((0 : ℂ), (b : ℂ), w))
        (powKernel_analyticAt hb' (np w hw)).continuousAt (by fun_prop)
    have e : g = fun w => powKernel 1 0 b 0 w *
        exp (Real.pi * I * ((w ^ 2 - (b + (b : ℂ)⁻¹) * w) - ((b : ℂ) ^ 2 + (b : ℂ)⁻¹ ^ 2 + 3) / 6) / 2) := funext fun w => by
      rw [hg, powKernel]
      simp only [add_zero, pow_one, mul_zero, zero_mul, exp_zero, mul_one]
      rw [mul_assoc (extension _ _), ← exp_add]
      congr 2; push_cast; ring
    rw [e]
    exact (a.mul (by fun_prop)).continuousWithinAt
  have mc : ∀ w ∈ S, (starRingEnd ℂ) w ∈ S := fun w hw => by simpa [S] using hw
  have cf : ContinuousOn (fun w => (starRingEnd ℂ) (g ((starRingEnd ℂ) w))) S :=
    continuous_conj.comp_continuousOn (cg.comp continuous_conj.continuousOn mc)
  have eq2 : EqOn ((fun w => (starRingEnd ℂ) (g ((starRingEnd ℂ) w))) ^ 2) (g ^ 2) S := fun w hw => by
    have hw' := mc w hw
    simp only [Pi.pow_apply]
    rw [← map_pow, g2, g2, FigureEightResurgence.kernel_conj hb hw'.1 hw'.2, conj_conj]
  have ne : ∀ w ∈ S, g w ≠ 0 := fun w hw h => by
    have := g2 w
    rw [h, FigureEightResurgence.kernel_eq_exp hb hw.1 hw.2] at this
    rw [zero_pow two_ne_zero] at this
    exact exp_ne_zero _ this.symm
  -- the centre
  have c : (((b + b⁻¹) / 2 : ℝ) : ℂ) ∈ S := by
    constructor
    · rw [mem_setOf_eq, ofReal_re]; positivity
    · rw [mem_setOf_eq, ofReal_re]; linarith
  have val : g (((b + b⁻¹) / 2 : ℝ) : ℂ) ^ 2 = 1 := by
    rw [g2, FigureEightResurgence.kernel_eq_exp hb c.1 c.2]
    have : (2 * (b : ℂ) * (((b + b⁻¹) / 2 : ℝ) : ℂ) - 1 - (b : ℂ) ^ 2) = 0 := by
      have : (b : ℂ) ≠ 0 := by exact_mod_cast hb.ne'
      push_cast; field_simp; ring
    rw [this]
    simp [FigureEightResurgence.expo]
  have real : (starRingEnd ℂ) (g ((starRingEnd ℂ) (((b + b⁻¹) / 2 : ℝ) : ℂ))) = g (((b + b⁻¹) / 2 : ℝ) : ℂ) := by
    rw [conj_ofReal]
    rcases sq_eq_one_iff.1 val with h | h <;> rw [h] <;> simp
  have key := cS.eq_of_sq_eq cf cg eq2 (fun {x} hx => ne x hx) c real ⟨h0, h1⟩
  rw [hg] at key
  exact key

end QOU.QCalculus.FiveTwoConnection
