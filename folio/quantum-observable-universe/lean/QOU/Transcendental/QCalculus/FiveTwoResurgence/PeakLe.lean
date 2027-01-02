import QOU.Transcendental.MathlibExt.FigureEightGrowth.EdgeExponents.HasDerivAtReLi
import QOU.Transcendental.MathlibExt.FigureEightGrowth.EdgeExponents.ContinuousOnReLi
import Mathlib.Analysis.Calculus.Deriv.MeanValue

/-!
# The largest term

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 peak_le
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology MeasureTheory

open MathlibExt.FigureEightGrowth in
/-- **The exponent of the terms** `−u² + 3 (Li₂(1) − Li₂(e^{−u}))` is largest at `u = 3 log p`, where `p³ = p + 1`. -/
theorem peak_le {p u : ℝ} (hp : p ^ 3 = p + 1) (p1 : 1 < p) (hu : 0 ≤ u) :
    -u ^ 2 + 3 * (reLi 0 - reLi (-u)) ≤ -(3 * Real.log p) ^ 2 + 3 * (reLi 0 - reLi (-(3 * Real.log p))) := by
  obtain ⟨x, hx⟩ : ∃ x, x = 3 * Real.log p := ⟨_, rfl⟩
  have p0 : 0 < p := by linarith
  have x0 : 0 < x := by rw [hx]; have := Real.log_pos p1; linarith
  rw [← hx]
  obtain ⟨f, hf⟩ : ∃ f : ℝ → ℝ, f = fun u => -u ^ 2 + 3 * (reLi 0 - reLi (-u)) := ⟨_, rfl⟩
  have cr : Real.log (1 - Real.exp (-x)) = -(2 * x / 3) := by
    have e : Real.exp (-x) = (p ^ 3)⁻¹ := by
      rw [hx, Real.exp_neg, mul_comm, Real.exp_mul, Real.exp_log p0]; norm_cast
    have : 1 - Real.exp (-x) = (p ^ 2)⁻¹ := by rw [e]; field_simp; linear_combination hp
    rw [this, Real.log_inv, Real.log_pow, hx]; push_cast; ring
  have d : ∀ v : ℝ, 0 < v → HasDerivAt f (-(2 * v) - 3 * Real.log (1 - Real.exp (-v))) v := fun v hv => by
    have h := (hasDerivAt_reLi (neg_lt_zero.2 hv)).comp v (hasDerivAt_neg v)
    have h2 := (hasDerivAt_pow 2 v).neg.add ((h.const_sub (reLi 0)).const_mul 3)
    rw [hf]
    refine (h2.congr_deriv ?_)
    push_cast; ring
  have cf : ContinuousOn f (Ici 0) := by
    rw [hf]
    exact (continuousOn_id.pow 2).neg.add (continuousOn_const.mul (continuousOn_const.sub
      (continuousOn_reLi.comp continuousOn_id.neg fun v hv => mem_Iic.2 (neg_nonpos.2 (mem_Ici.1 hv)))))
  have lg : ∀ v w : ℝ, 0 < v → v ≤ w → Real.log (1 - Real.exp (-v)) ≤ Real.log (1 - Real.exp (-w)) := fun v w hv hw => by
    refine Real.log_le_log (sub_pos.2 (Real.exp_lt_one_iff.2 (by linarith))) ?_
    have := Real.exp_le_exp.2 (neg_le_neg hw)
    linarith
  have key : f u ≤ f x := by
    rcases le_total u x with h | h
    · refine monotoneOn_of_deriv_nonneg (convex_Icc 0 x) (cf.mono fun v hv => hv.1) (fun v hv => ?_) (fun v hv => ?_)
        ⟨hu, h⟩ ⟨x0.le, le_rfl⟩ h
      · rw [interior_Icc] at hv; exact (d v hv.1).differentiableAt.differentiableWithinAt
      · rw [interior_Icc] at hv
        rw [(d v hv.1).deriv]
        have := lg v x hv.1 hv.2.le
        linarith [hv.2]
    · refine antitoneOn_of_deriv_nonpos (convex_Ici x) (cf.mono fun v hv => x0.le.trans hv) (fun v hv => ?_) (fun v hv => ?_)
        (mem_Ici.2 le_rfl) (mem_Ici.2 h) h
      · rw [interior_Ici] at hv; exact (d v (x0.trans hv)).differentiableAt.differentiableWithinAt
      · rw [interior_Ici] at hv
        rw [(d v (x0.trans hv)).deriv]
        have := lg x v x0 (le_of_lt hv)
        linarith [mem_Ioi.1 hv]
  rw [hf] at key; exact key

end QOU.QCalculus.FiveTwoResurgence
