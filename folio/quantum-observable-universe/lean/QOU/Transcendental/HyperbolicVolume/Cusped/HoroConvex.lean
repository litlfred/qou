import QOU.Transcendental.HyperbolicVolume.Cusped.CoshDist

/-!
# Horoballs are convex

If the vertices of a straight simplex lie in a horoball, so does the simplex.

Archimedean step: T3 horo_straight_lt
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open QOU.FluidDynamics

/-- **Horoballs are convex.** -/
theorem horo_straight_lt {ι : Type*} [Fintype ι] {u : ℝ × ℂ × ℝ} (hu : Causal u) (h0 : u ≠ 0) {r : ℝ}
    {v : ι → H3} (h : ∀ i, horo u (v i) < r) (f : Bary ι) : horo u (straight v f) < r := by
  have hp : ∀ y : H3, 0 < 2 * Bf u (hypVec y) := fun y => by
    have := Bf_pos hu h0 (causal_hyp y) (by rw [Q_hyp]; exact one_pos)
    positivity
  have hv : ∀ i, 2 * Bf u (hypVec (v i)) < Real.exp r := fun i => (Real.log_lt_iff_lt_exp (hp _)).1 (h i)
  have hf0 : ∀ i, 0 ≤ ((f i : NNReal) : ℝ) := fun i => (f i).2
  have hf : ∑ i, ((f i : NNReal) : ℝ) = 1 := by exact_mod_cast (f.2 : ∑ i, f i = 1)
  have hz : hypVec (straight v f) = (Real.sqrt (Q (comb v f)))⁻¹ • comb v f := hypVec_rayPt _ _ _
  have hs : 0 < Real.sqrt (Q (comb v f)) := Real.sqrt_pos.2 (Q_comb_pos v f)
  -- the sum of the vertices has norm at least one
  have h1 : 1 ≤ Real.sqrt (Q (comb v f)) := by
    have e1 : Bf (hypVec (straight v f)) (comb v f) = Real.sqrt (Q (comb v f)) := by
      have : comb v f = Real.sqrt (Q (comb v f)) • hypVec (straight v f) := by
        rw [hz, smul_smul, mul_inv_cancel₀ hs.ne', one_smul]
      conv_lhs => rw [this]
      rw [Bf_smul_right, Bf_self, Q_hyp, mul_one]
    rw [← e1, comb, Bf_sum, ← hf]
    refine Finset.sum_le_sum fun i _ => le_mul_of_one_le_right (hf0 i) ?_
    rw [Bf_hypVec]; exact Real.one_le_cosh _
  have h2 : 2 * Bf u (comb v f) < Real.exp r := by
    rw [comb, Bf_sum, Finset.mul_sum, ← one_mul (Real.exp r), ← hf, Finset.sum_mul]
    obtain ⟨k, -, hk⟩ : ∃ k ∈ Finset.univ, 0 < ((f k : NNReal) : ℝ) := by
      by_contra hn
      push_neg at hn
      have := Finset.sum_nonpos hn
      linarith
    refine Finset.sum_lt_sum (fun i _ => ?_) ⟨k, Finset.mem_univ k, ?_⟩
    · nlinarith [hf0 i, hv i]
    · nlinarith [hv k]
  refine (Real.log_lt_iff_lt_exp (hp _)).2 (lt_of_le_of_lt ?_ h2)
  have hB := hp (straight v f)
  rw [hz, Bf_smul_right] at hB ⊢
  have h3 : 0 < Bf u (comb v f) := by
    by_contra hn
    have := mul_nonpos_of_nonneg_of_nonpos (inv_pos.2 hs).le (not_lt.1 hn)
    linarith
  have := mul_le_of_le_one_left h3.le (inv_le_one_of_one_le₀ h1)
  linarith

end QOU.HyperbolicVolume
