import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Topology.MetricSpace.Sequences
import Mathlib.Analysis.Complex.Basic

/-!
# Unit complex numbers return close to `1` together

For finitely many complex numbers of modulus one and any `ε > 0`, there are arbitrarily large
`r` with every `γᵢ ^ r` within `ε` of `1`: the points `(γᵢ ^ r)` of the compact torus have a
convergent subsequence, and quotients of two nearby terms are near `1`.
-/

set_option autoImplicit false

namespace RiemannRoch

/-- Unit complex numbers return close to `1` together at arbitrarily large times. -/
theorem exists_pow_near_one {ι : Type*} [Fintype ι] (γ : ι → ℂ) (hγ : ∀ i, ‖γ i‖ = 1)
    {ε : ℝ} (hε : 0 < ε) (R : ℕ) :
    ∃ d, R ≤ d ∧ ∀ i, ‖γ i ^ d - 1‖ < ε := by
  let x : ℕ → (ι → ℂ) := fun s i => γ i ^ (R * s)
  have hx : ∀ s, x s ∈ Metric.closedBall (0 : ι → ℂ) 1 := by
    intro s
    rw [mem_closedBall_zero_iff, pi_norm_le_iff_of_nonneg zero_le_one]
    intro i; simp [x, norm_pow, hγ]
  obtain ⟨a, -, φ, hφ, hlim⟩ := tendsto_subseq_of_bounded Metric.isBounded_closedBall hx
  obtain ⟨N, hN⟩ := Metric.tendsto_atTop.1 hlim (ε / 2) (by positivity)
  have h1 := hN N le_rfl
  have h2 := hN (N + 1) (Nat.le_succ N)
  have hlt : φ N < φ (N + 1) := hφ (Nat.lt_succ_self N)
  have hd : dist (x (φ (N + 1))) (x (φ N)) < ε := by
    calc dist (x (φ (N + 1))) (x (φ N)) ≤ dist (x (φ (N + 1))) a + dist a (x (φ N)) :=
          dist_triangle _ _ _
      _ < ε / 2 + ε / 2 := by
          rw [dist_comm a]; exact add_lt_add h2 h1
      _ = ε := by ring
  refine ⟨R * (φ (N + 1) - φ N), ?_, fun i => ?_⟩
  · calc R = R * 1 := (mul_one R).symm
      _ ≤ R * (φ (N + 1) - φ N) := Nat.mul_le_mul_left _ (by omega)
  · have hi : ‖x (φ (N + 1)) i - x (φ N) i‖ < ε :=
      by rw [← dist_eq_norm]; exact lt_of_le_of_lt (dist_le_pi_dist _ _ i) hd
    have e : x (φ (N + 1)) i - x (φ N) i = γ i ^ (R * φ N) * (γ i ^ (R * (φ (N + 1) - φ N)) - 1) := by
      simp only [x, mul_sub, mul_one, ← pow_add]
      congr 2
      rw [← Nat.mul_add, Nat.add_sub_cancel' hlt.le]
    rw [e, norm_mul, norm_pow, hγ, one_pow, one_mul] at hi
    exact hi

end RiemannRoch
