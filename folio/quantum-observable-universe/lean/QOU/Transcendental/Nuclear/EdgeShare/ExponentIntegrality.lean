import Mathlib.Analysis.SpecialFunctions.Pow.Continuity
import Mathlib.Topology.Algebra.Polynomial
import QOU.Core.EdgeShareTraceAlgebra

/-!
# Exponent integrality

If `t^c · g t` agrees with a rational function on `(0, ∞)`, with `g` continuous and nonzero at
`0⁺`, then `c` is an integer: compare the orders at `0⁺`.

Issue qou#12781; audit `docs/audits/2026-12-07-tf-edge-share-gluing.md`. No measured value
appears.
-/

namespace QOU.Nuclear.EdgeShareTraceNoGo

open Filter Topology Polynomial

/-- **Exponent integrality.** If `t^c · g t` agrees with a rational function `P/Q` on `(0, ∞)`,
where `g` is continuous within `(0, ∞)` at `0` with `g 0 ≠ 0`, then `c` is an integer. -/
theorem exponent_int_of_eq_ratio {c : ℝ} {g : ℝ → ℝ}
    (hg : ContinuousWithinAt g (Set.Ioi 0) 0) (hg0 : g 0 ≠ 0) {P Q : ℝ[X]} (hQ : Q ≠ 0)
    (h : ∀ t : ℝ, 0 < t → t ^ c * g t * Q.eval t = P.eval t) : ∃ k : ℤ, c = k := by
  obtain ⟨b, Q1, rfl, hQ1⟩ := QOU.Core.EdgeShareTraceAlgebra.poly_split hQ
  have hQ1c : Tendsto (fun t => Q1.eval t) (𝓝[>] (0 : ℝ)) (𝓝 (Q1.eval 0)) :=
    (Q1.continuous.tendsto 0).mono_left nhdsWithin_le_nhds
  have hH : Tendsto (fun t => g t * Q1.eval t) (𝓝[>] (0 : ℝ)) (𝓝 (g 0 * Q1.eval 0)) :=
    hg.tendsto.mul hQ1c
  have hH0 : g 0 * Q1.eval 0 ≠ 0 := mul_ne_zero hg0 hQ1
  have hpos : ∀ᶠ t in 𝓝[>] (0 : ℝ), 0 < t := self_mem_nhdsWithin
  have hP : P ≠ 0 := by
    rintro rfl
    obtain ⟨t, ht0, htne⟩ := (hpos.and (hH.eventually_ne hH0)).exists
    have h1 := h t ht0
    simp only [eval_zero, eval_mul, eval_pow, eval_X] at h1
    have h2 : t ^ c * t ^ b * (g t * Q1.eval t) = 0 := by rw [← h1]; ring
    rcases mul_eq_zero.mp h2 with h3 | h3
    · exact mul_ne_zero (Real.rpow_pos_of_pos ht0 c).ne' (pow_ne_zero _ ht0.ne') h3
    · exact htne h3
  obtain ⟨a, P1, rfl, hP1⟩ := QOU.Core.EdgeShareTraceAlgebra.poly_split hP
  have hP1T : Tendsto (fun t => P1.eval t) (𝓝[>] (0 : ℝ)) (𝓝 (P1.eval 0)) :=
    (P1.continuous.tendsto 0).mono_left nhdsWithin_le_nhds
  have key : ∀ t : ℝ, 0 < t →
      t ^ (c + b - a) * (g t * Q1.eval t) = P1.eval t := by
    intro t ht
    have h1 := h t ht
    simp only [eval_mul, eval_pow, eval_X] at h1
    have hd : t ^ (c + b - a) * t ^ a = t ^ c * t ^ b := by
      rw [← Real.rpow_natCast, ← Real.rpow_natCast, ← Real.rpow_add ht, ← Real.rpow_add ht]
      congr 1; ring
    apply mul_left_cancel₀ (pow_ne_zero a ht.ne')
    calc t ^ a * (t ^ (c + b - a) * (g t * Q1.eval t))
        = (t ^ (c + b - a) * t ^ a) * (g t * Q1.eval t) := by ring
      _ = t ^ c * g t * (t ^ b * Q1.eval t) := by rw [hd]; ring
      _ = t ^ a * P1.eval t := h1
  have rpow_tendsto : ∀ e : ℝ, 0 < e → Tendsto (fun t : ℝ => t ^ e) (𝓝[>] (0 : ℝ)) (𝓝 0) := by
    intro e he
    have h1 := (Real.continuousAt_rpow_const 0 e (Or.inr he.le)).tendsto
    rw [Real.zero_rpow he.ne'] at h1
    exact h1.mono_left nhdsWithin_le_nhds
  rcases lt_trichotomy (c + b - a) 0 with hneg | hzero | hposd
  · have h2 : Tendsto (fun t => t ^ (-(c + b - a)) * P1.eval t) (𝓝[>] (0 : ℝ)) (𝓝 0) := by
      simpa using (rpow_tendsto _ (by linarith)).mul hP1T
    have h3 : (fun t => g t * Q1.eval t) =ᶠ[𝓝[>] (0 : ℝ)]
        (fun t => t ^ (-(c + b - a)) * P1.eval t) := by
      filter_upwards [hpos] with t ht
      rw [← key t ht, ← mul_assoc, ← Real.rpow_add ht]; simp
    exact absurd (tendsto_nhds_unique hH (h2.congr' h3.symm)) hH0
  · exact ⟨(a : ℤ) - b, by push_cast; linarith⟩
  · have h2 : Tendsto (fun t => t ^ (c + b - a) * (g t * Q1.eval t)) (𝓝[>] (0 : ℝ)) (𝓝 0) := by
      simpa using (rpow_tendsto _ hposd).mul hH
    have h3 : (fun t => t ^ (c + b - a) * (g t * Q1.eval t)) =ᶠ[𝓝[>] (0 : ℝ)]
        (fun t => P1.eval t) := by
      filter_upwards [hpos] with t ht using key t ht
    exact absurd (tendsto_nhds_unique (h2.congr' h3) hP1T).symm hP1

end QOU.Nuclear.EdgeShareTraceNoGo
