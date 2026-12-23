import Mathlib.Analysis.Analytic.Basic
import Mathlib.Analysis.Complex.Basic

/-!
# A Taylor bound near zero gives a global bound for a bounded function

Bean qou-vlow. Away from `0` a bounded function and the terms of degree below `m` are at most a
constant times `|x| ^ m`, so the hypothesis of `WatsonLemma.norm_integral_dilate_sub_le` holds on the
whole line for a function cut off to an interval around `0`.

Archimedean step: T3 exists_forall_norm_sub_le
-/

set_option autoImplicit false

namespace GaussianSaddle

open Filter Topology Set Complex

/-- A bounded function with a Taylor expansion at `0`, cut off or not, satisfies the global bound of
Watson's lemma. -/
theorem exists_forall_norm_sub_le {h : ℝ → ℂ} {p : ℕ → ℂ} {m : ℕ} {G : ℝ} (hG : ∀ x, ‖h x‖ ≤ G)
    (hT : (fun x : ℝ => h x - ∑ j ∈ Finset.range m, (x : ℂ) ^ j * p j) =O[𝓝 0] fun x => ‖x‖ ^ m) :
    ∃ K, 0 ≤ K ∧ ∀ x, ‖h x - ∑ j ∈ Finset.range m, (x : ℂ) ^ j * p j‖ ≤ K * ‖x‖ ^ m := by
  obtain ⟨K₀, hK₀, h1⟩ := hT.exists_nonneg
  obtain ⟨r, hr, h2⟩ := Metric.eventually_nhds_iff.1 h1.bound
  have hG0 : 0 ≤ G := (norm_nonneg _).trans (hG 0)
  set K₁ := G / r ^ m + ∑ j ∈ Finset.range m, ‖p j‖ * (r ^ j / r ^ m) with hK₁
  have hK₁0 : 0 ≤ K₁ :=
    add_nonneg (by positivity) (Finset.sum_nonneg fun j _ => by positivity)
  refine ⟨max K₀ K₁, le_max_of_le_left hK₀, fun x => ?_⟩
  rcases lt_or_ge ‖x‖ r with hx | hx
  · have := h2 (y := x) (by simpa [dist_eq_norm] using hx)
    rw [norm_pow, norm_norm] at this
    exact this.trans (by gcongr; exact le_max_left _ _)
  · have hx0 : 0 < ‖x‖ := hr.trans_le hx
    have hpow : ∀ j ≤ m, ‖x‖ ^ j ≤ r ^ j / r ^ m * ‖x‖ ^ m := by
      intro j hj
      obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le hj
      rw [pow_add, pow_add, div_mul_eq_mul_div, le_div_iff₀ (by positivity)]
      calc ‖x‖ ^ j * (r ^ j * r ^ i) = r ^ j * ‖x‖ ^ j * r ^ i := by ring
        _ ≤ r ^ j * ‖x‖ ^ j * ‖x‖ ^ i := by gcongr
        _ = _ := by ring
    calc _ ≤ ‖h x‖ + ‖∑ j ∈ Finset.range m, (x : ℂ) ^ j * p j‖ := norm_sub_le _ _
      _ ≤ G * (r ^ 0 / r ^ m * ‖x‖ ^ m)
          + ∑ j ∈ Finset.range m, ‖p j‖ * (r ^ j / r ^ m * ‖x‖ ^ m) := by
        refine add_le_add ?_ ((norm_sum_le _ _).trans (Finset.sum_le_sum fun j hj => ?_))
        · have h0 := hpow 0 (Nat.zero_le m)
          rw [pow_zero ‖x‖] at h0
          exact (hG x).trans (le_mul_of_one_le_right hG0 h0)
        · rw [norm_mul, norm_pow, Complex.norm_real, mul_comm]
          exact mul_le_mul_of_nonneg_left (hpow j (Finset.mem_range.1 hj).le) (norm_nonneg _)
      _ = K₁ * ‖x‖ ^ m := by
        rw [hK₁, add_mul, Finset.sum_mul]; simp only [pow_zero]; congr 1
        · ring
        · exact Finset.sum_congr rfl fun j _ => by ring
      _ ≤ _ := by gcongr; exact le_max_right _ _

end GaussianSaddle
