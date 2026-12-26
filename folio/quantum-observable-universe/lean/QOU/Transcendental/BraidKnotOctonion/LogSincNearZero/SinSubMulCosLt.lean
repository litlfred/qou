import QOU.Transcendental.BraidKnotOctonion.LogSincNearZero.SinSubMulCosPos

/-!
# `LogSincNearZero`, step 5 of 12: `sin_sub_mul_cos_lt`

Split from `QOU.Transcendental.BraidKnotOctonion.LogSincNearZero` so that each module carries one archimedean step
(issue #12834). The file's overview is in `LogSincNearZero.lean`.

Archimedean step: T3 sin_sub_mul_cos_lt
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- `sin x − x·cos x < x²·sin x` on `(0,1]`.  From `v(0) = 0` and
`v′ = x(sin x + x cos x) > 0`, using `cos > 0` on `(0,1] ⊆ (0, π/2)`. -/
theorem sin_sub_mul_cos_lt {x : ℝ} (hx : 0 < x) (hx1 : x ≤ 1) :
    Real.sin x - x * Real.cos x < x ^ 2 * Real.sin x := by
  have hderiv : ∀ y : ℝ, HasDerivAt
      (fun z : ℝ => z ^ 2 * Real.sin z - Real.sin z + z * Real.cos z)
      (y * Real.sin y + y ^ 2 * Real.cos y) y := by
    intro y
    have hy2 : HasDerivAt (fun z : ℝ => z ^ 2) (2 * y) y := by
      have h := (hasDerivAt_id y).pow 2; norm_num at h; exact h.congr_deriv (by ring)
    have h := ((hy2.mul (Real.hasDerivAt_sin y)).sub (Real.hasDerivAt_sin y)).add
      ((hasDerivAt_id y).mul (Real.hasDerivAt_cos y))
    refine h.congr_deriv ?_
    simp only [id_eq]
    ring
  have hmono : StrictMonoOn
      (fun z : ℝ => z ^ 2 * Real.sin z - Real.sin z + z * Real.cos z)
      (Set.Icc 0 1) := by
    refine strictMonoOn_of_deriv_pos (convex_Icc 0 1)
      (fun y _ => ((hderiv y).continuousAt).continuousWithinAt) ?_
    intro y hy
    rw [interior_Icc, Set.mem_Ioo] at hy
    rw [(hderiv y).deriv]
    have hs : 0 < Real.sin y :=
      Real.sin_pos_of_pos_of_lt_pi hy.1 (by linarith [Real.two_le_pi, hy.2])
    have hc : 0 < Real.cos y :=
      Real.cos_pos_of_mem_Ioo ⟨by linarith [Real.pi_pos, hy.1],
        by linarith [Real.two_le_pi, hy.2]⟩
    have p1 : 0 < y * Real.sin y := mul_pos hy.1 hs
    have p2 : 0 < y ^ 2 * Real.cos y := mul_pos (pow_pos hy.1 2) hc
    linarith
  have h0 : (0 : ℝ) ∈ Set.Icc (0 : ℝ) 1 := ⟨le_rfl, by norm_num⟩
  have hxm : x ∈ Set.Icc (0 : ℝ) 1 := ⟨hx.le, hx1⟩
  have := hmono h0 hxm hx
  simp only at this
  norm_num at this
  linarith

end QOU.Knot.FigureEightVolume
