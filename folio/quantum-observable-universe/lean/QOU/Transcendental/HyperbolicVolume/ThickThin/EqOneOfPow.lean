import QOU.Transcendental.HyperbolicVolume.Cusped.CuspFree
import QOU.Transcendental.HyperbolicVolume.Straightening.HypSmulH

/-!
# An isometry of finite order has a fixed point

The sum of the points of an orbit on the hyperboloid is a fixed vector in the light cone.

Archimedean step: T3 exists_smulH_eq_of_pow_eq_one
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume

open QOU.FluidDynamics

/-- **An isometry of finite order has a fixed point** in `ℍ³`. -/
theorem exists_smulH_eq_of_pow_eq_one {g : SL2} {n : ℕ} (hn : n ≠ 0) (h : ∀ y : H3, smulH (g ^ n) y = y) : ∃ y : H3, smulH g y = y := by
  let f : ℕ → ℝ × ℂ × ℝ := fun k => hypVec (smulH (g ^ k) basePt)
  have hf : ∀ k, hermAct (ent g) (f k) = f (k + 1) := fun k => by
    show _ = hypVec _
    rw [pow_succ', smulH_mul, hyp_smulH]
  have hsum : ∀ m, Causal (∑ k ∈ Finset.range (m + 1), f k) ∧ 0 < Q (∑ k ∈ Finset.range (m + 1), f k) ∧
      hermAct (ent g) (∑ k ∈ Finset.range (m + 1), f k) = ∑ k ∈ Finset.range (m + 1), f (k + 1) := fun m => by
    induction m with
    | zero =>
      simp only [zero_add, Finset.sum_range_one]
      exact ⟨causal_hyp _, by rw [Q_hyp]; exact one_pos, hf 0⟩
    | succ m ih =>
      obtain ⟨h1, h2, h3⟩ := ih
      rw [Finset.sum_range_succ, Finset.sum_range_succ (fun k => f (k + 1))]
      exact ⟨h1.add (causal_hyp _), h2.trans_le (Q_add_ge h1 (causal_hyp _)), by rw [hermAct_add, h3, hf]⟩
  obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn
  obtain ⟨h1, h2, h3⟩ := hsum m
  refine ⟨rayPt _ h1 h2, ?_⟩
  rw [smulH_rayPt]
  refine rayPt_congr ?_ _ _ _ _
  have e : f (m + 1) = f 0 := by
    show hypVec (smulH (g ^ (m + 1)) basePt) = hypVec (smulH (g ^ 0) basePt)
    rw [h, pow_zero, smulH_one]
  rw [h3, Finset.sum_range_succ, e, ← Finset.sum_range_succ' f]

end QOU.HyperbolicVolume
