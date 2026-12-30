import Mathlib.Tactic
import QOU.Transcendental.Observations.BraneTowerResolvent.PlusTowerNotSummable

/-!
# prop:brane-tower-q-laplacian-decay, in eigenbasis coordinates

Write `ρ = Σ c_k e_k` in an orthonormal eigenbasis of `Δ_q`, so that `‖ρ‖² = Σ c_k²`
(Parseval), and let `x_k = ℏ_q² λ_k ≥ 0`. The tower `T` acts on `e_k` by
`resolventMode x_k = x_k / (1 + x_k)` and `ℏ_q² Δ_q` by `x_k`. In these coordinates:

* item 1: `Σ (r(x_k) c_k)² ≤ Σ c_k²`, i.e. `‖T ρ‖ ≤ ‖ρ‖`;
* item 2: `Σ ((r(x_k) − x_k) c_k)² ≤ Σ (x_k² c_k)²`, i.e.
  `‖T ρ − ℏ_q² Δ_q ρ‖ ≤ ℏ_q⁴ ‖Δ_q² ρ‖` for `ρ` in the domain of `Δ_q²`;
* item 3: per mode, the alternating tower sums to `r(x)` for `0 ≤ x < 1`, and the
  all-plus tower is not summable for `x ≥ 1`.

The per-mode inequalities are `resolventMode_lt_one`, `resolventMode_nonneg`,
`resolventMode_sub_le`; item 3 is `alternatingTower_hasSum`, `plusTower_not_summable`.

LaTeX: `\label{prop:brane-tower-q-laplacian-decay}`
-/

namespace QOU.Observations.BraneTowerResolvent

/-- Item 1 in coordinates: the tower is a contraction. -/
theorem tower_contraction (x c : ℕ → ℝ) (hx : ∀ k, 0 ≤ x k)
    (hc : Summable (fun k => c k ^ 2)) :
    Summable (fun k => (resolventMode (x k) * c k) ^ 2) ∧
      ∑' k, (resolventMode (x k) * c k) ^ 2 ≤ ∑' k, c k ^ 2 := by
  have hle : ∀ k, (resolventMode (x k) * c k) ^ 2 ≤ c k ^ 2 := by
    intro k
    have h0 := resolventMode_nonneg (x k) (hx k)
    have h1 := resolventMode_lt_one (x k) (hx k)
    have hr2 : resolventMode (x k) ^ 2 ≤ 1 := by nlinarith
    rw [mul_pow]
    nlinarith [sq_nonneg (c k)]
  have hs : Summable (fun k => (resolventMode (x k) * c k) ^ 2) :=
    Summable.of_nonneg_of_le (fun k => sq_nonneg _) hle hc
  exact ⟨hs, hs.tsum_le_tsum hle hc⟩

/-- Item 2 in coordinates: the single-jet remainder is bounded by the `Δ_q²` term. -/
theorem tower_single_jet (x c : ℕ → ℝ) (hx : ∀ k, 0 ≤ x k)
    (hd : Summable (fun k => (x k ^ 2 * c k) ^ 2)) :
    Summable (fun k => ((resolventMode (x k) - x k) * c k) ^ 2) ∧
      ∑' k, ((resolventMode (x k) - x k) * c k) ^ 2 ≤ ∑' k, (x k ^ 2 * c k) ^ 2 := by
  have hle : ∀ k, ((resolventMode (x k) - x k) * c k) ^ 2 ≤ (x k ^ 2 * c k) ^ 2 := by
    intro k
    have h := resolventMode_sub_le (x k) (hx k)
    have hsq : (resolventMode (x k) - x k) ^ 2 ≤ (x k ^ 2) ^ 2 := by
      rw [← sq_abs (resolventMode (x k) - x k)]
      exact pow_le_pow_left₀ (abs_nonneg _) h 2
    rw [mul_pow, mul_pow]
    exact mul_le_mul_of_nonneg_right hsq (sq_nonneg _)
  have hs : Summable (fun k => ((resolventMode (x k) - x k) * c k) ^ 2) :=
    Summable.of_nonneg_of_le (fun k => sq_nonneg _) hle hd
  exact ⟨hs, hs.tsum_le_tsum hle hd⟩

/-- **prop:brane-tower-q-laplacian-decay**, bundled in eigenbasis coordinates. -/
theorem brane_tower_q_laplacian_decay (x c : ℕ → ℝ) (hx : ∀ k, 0 ≤ x k)
    (hc : Summable (fun k => c k ^ 2)) (hd : Summable (fun k => (x k ^ 2 * c k) ^ 2)) :
    (∑' k, (resolventMode (x k) * c k) ^ 2 ≤ ∑' k, c k ^ 2) ∧
    (∑' k, ((resolventMode (x k) - x k) * c k) ^ 2 ≤ ∑' k, (x k ^ 2 * c k) ^ 2) ∧
    (∀ k, x k < 1 → HasSum (fun n : ℕ => (-1) ^ n * x k ^ (n + 1)) (resolventMode (x k))) ∧
    (∀ k, 1 ≤ x k → ¬ Summable (fun n : ℕ => x k ^ n)) :=
  ⟨(tower_contraction x c hx hc).2, (tower_single_jet x c hx hd).2,
    fun k h => alternatingTower_hasSum (x k) (hx k) h,
    fun k h => plusTower_not_summable (x k) h⟩

end QOU.Observations.BraneTowerResolvent
