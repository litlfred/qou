/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.LegendreHalfSum.ExistsSum

set_option autoImplicit false

/-!
# Sums of the coefficients of `(1 - x) ^ (-1/2)` on the unit circle: `half_limit`
-/

namespace MathlibExt.LegendreSum

open Finset Filter Topology

noncomputable section

variable {w : ℂ}

/-- **The limit of the half sums.** -/
theorem half_limit (hw : ‖w‖ ≤ 1) (h1 : w ≠ 1) {s : ℂ}
    (hs : Tendsto (fun N => ∑ k ∈ range N, ((gc k : ℝ) : ℂ) * w ^ k) atTop (𝓝 s)) {N : ℕ → ℕ}
    (hN : Tendsto N atTop atTop) (hN2 : ∀ m, 2 * N m ≤ m + 2) :
    Tendsto (fun m : ℕ => ∑ k ∈ range (N m), ((√(2 * m + 1) * (gc (m - k) * gc k) : ℝ) : ℂ) * w ^ k) atTop
      (𝓝 (√(2 / Real.pi) * s)) := by
  have p : 0 < ‖1 - w‖ := norm_pos_iff.2 (sub_ne_zero.2 h1.symm)
  rw [Metric.tendsto_atTop]
  intro ε hε
  set c : ℝ := √(2 / Real.pi) with hc
  have c0 : 0 ≤ c := Real.sqrt_nonneg _
  have tK : Tendsto (fun K => (2 * (2 * gc K) / ‖1 - w‖)) atTop (𝓝 0) := by
    have := ((tendsto_gc.const_mul 2).const_mul 2).div_const ‖1 - w‖
    simpa using this
  have tS : Tendsto (fun K => c * ‖∑ k ∈ range K, ((gc k : ℝ) : ℂ) * w ^ k - s‖) atTop (𝓝 0) := by
    have := ((hs.sub_const s).norm).const_mul c
    simpa using this
  obtain ⟨K, hK1, hK2⟩ := ((tK.eventually (gt_mem_nhds (show 0 < ε / 3 by linarith))).and
    (tS.eventually (gt_mem_nhds (show 0 < ε / 3 by linarith)))).exists
  have fin : Tendsto (fun m : ℕ => ∑ k ∈ range K, ((√(2 * m + 1) * (gc (m - k) * gc k) : ℝ) : ℂ) * w ^ k) atTop
      (𝓝 (∑ k ∈ range K, ((c * gc k : ℝ) : ℂ) * w ^ k)) := by
    refine tendsto_finset_sum _ fun k _ => Tendsto.mul_const _ ?_
    refine (Complex.continuous_ofReal.tendsto _).comp ?_
    have := (tendsto_gc_shift k).mul_const (gc k)
    simpa only [mul_assoc] using this
  have ev := (Metric.tendsto_nhds.1 fin (ε / 3) (by linarith)).and
    ((hN.eventually_ge_atTop K).and (eventually_ge_atTop (2 * K)))
  obtain ⟨m₀, hm₀⟩ := eventually_atTop.1 ev
  refine ⟨m₀, fun m hm => ?_⟩
  obtain ⟨e1, e2, e3⟩ := hm₀ m hm
  have tail : ‖∑ k ∈ Ico K (N m), ((√(2 * m + 1) * (gc (m - k) * gc k) : ℝ) : ℂ) * w ^ k‖ ≤
      2 * (2 * gc K) / ‖1 - w‖ := by
    refine (abel_bound hw h1 (a := fun k => √(2 * m + 1) * (gc (m - k) * gc k)) (fun k _ h => ?_) fun k => ?_).trans ?_
    · have := hN2 m
      exact mul_le_mul_of_nonneg_left (half_anti (by omega)) (Real.sqrt_nonneg _)
    · have := gc_pos (R := ℝ) (m - k); have := gc_pos (R := ℝ) k; positivity
    · have q : √(2 * m + 1) * gc (m - K) ≤ 2 := by
        rw [← Real.sqrt_sq (gc_pos (R := ℝ) (m - K)).le, ← Real.sqrt_mul (by positivity)]
        refine Real.sqrt_le_iff.2 ⟨by norm_num, ?_⟩
        have g := (gc_sq_le (R := ℝ) (m - K)).trans one_le_two
        have : (2 * (m : ℝ) + 1) ≤ 2 * (2 * ((m - K : ℕ) : ℝ) + 1) := by
          rw [Nat.cast_sub (by omega)]
          have : (2 : ℝ) * K ≤ m := by exact_mod_cast e3
          linarith
        nlinarith [sq_nonneg (gc (m - K) : ℝ)]
      have := mul_le_mul_of_nonneg_right q (gc_pos (R := ℝ) K).le
      refine div_le_div_of_nonneg_right ?_ p.le
      show 2 * (√(2 * m + 1) * (gc (m - K) * gc K)) ≤ _
      rw [← mul_assoc (√(2 * (m : ℝ) + 1))]; linarith
  rw [← Finset.sum_range_add_sum_Ico _ e2, dist_eq_norm]
  rw [dist_eq_norm] at e1
  have e4 : ‖∑ k ∈ range K, ((c * gc k : ℝ) : ℂ) * w ^ k - c * s‖ = c * ‖∑ k ∈ range K, ((gc k : ℝ) : ℂ) * w ^ k - s‖ := by
    have : ∀ x : ℂ, c * ‖x‖ = ‖(c : ℂ) * x‖ := fun x => by rw [norm_mul, Complex.norm_real, Real.norm_of_nonneg c0]
    rw [this, mul_sub, mul_sum]
    simp [mul_assoc]
  set A := ∑ k ∈ range K, ((√(2 * m + 1) * (gc (m - k) * gc k) : ℝ) : ℂ) * w ^ k
  set B := ∑ k ∈ range K, ((c * gc k : ℝ) : ℂ) * w ^ k
  set T := ∑ k ∈ Ico K (N m), ((√(2 * m + 1) * (gc (m - k) * gc k) : ℝ) : ℂ) * w ^ k
  calc ‖A + T - c * s‖ = ‖(A - B) + T + (B - c * s)‖ := by congr 1; ring
    _ ≤ ‖A - B‖ + ‖T‖ + ‖B - c * s‖ := norm_add₃_le
    _ < ε := by rw [e4]; linarith

end

end MathlibExt.LegendreSum
