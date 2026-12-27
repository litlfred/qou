import QOU.Transcendental.MathlibExt.SchlafliBessel.SinhLeMulCosh

/-!
# `s cosh s - sinh s ≤ (s² / 3) sinh s` for `s ≥ 0`

Part of the error bound for the `q → 1` limit of the quantum dilogarithm. The overview is in
`QOU/Transcendental/MassTheory/DilogLimitError.lean`.

Archimedean step: T2 `mul_cosh_sub_sinh_le`
-/

set_option autoImplicit false

namespace QOU.Archimedean

/-- The upper bound `s coth s ≤ 1 + s² / 3`, with the denominator cleared. The difference of the two
    sides vanishes at `0` and has derivative `(s / 3) (s cosh s - sinh s) ≥ 0`. -/
theorem mul_cosh_sub_sinh_le {s : ℝ} (hs : 0 ≤ s) :
    s * Real.cosh s - Real.sinh s ≤ s ^ 2 / 3 * Real.sinh s := by
  let g : ℝ → ℝ := fun t => (t ^ 2 / 3 + 1) * Real.sinh t - t * Real.cosh t
  have hd : ∀ t, HasDerivAt g (t / 3 * (t * Real.cosh t - Real.sinh t)) t := by
    intro t
    have h1 : HasDerivAt (fun t : ℝ => t ^ 2 / 3 + 1) (2 * t / 3) t := by
      simpa using ((hasDerivAt_pow 2 t).div_const 3).add_const 1
    have h := (h1.mul (Real.hasDerivAt_sinh t)).sub ((hasDerivAt_id t).mul (Real.hasDerivAt_cosh t))
    refine h.congr_deriv ?_
    simp only [id]
    ring
  have hmono : MonotoneOn g (Set.Ici 0) := by
    refine monotoneOn_of_deriv_nonneg (convex_Ici 0)
      (fun t _ => (hd t).continuousAt.continuousWithinAt)
      (fun t _ => (hd t).differentiableAt.differentiableWithinAt) fun t ht => ?_
    rw [interior_Ici] at ht
    rw [(hd t).deriv]
    have h0 : (0 : ℝ) ≤ t := le_of_lt ht
    exact mul_nonneg (by linarith) (sub_nonneg.2 (MathlibExt.BesselAiry.sinh_le_mul_cosh h0))
  have h := hmono (Set.mem_Ici.2 le_rfl) (Set.mem_Ici.2 hs) hs
  simp only [g, Real.sinh_zero, mul_zero, zero_mul, sub_zero] at h
  linarith

end QOU.Archimedean
