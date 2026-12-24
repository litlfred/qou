import QOU.Transcendental.LiftingDescent.AnalyticChenKZODE.NormPicardOpSubLe

/-!
# `AnalyticChenKZODE`, step 5 of 12: `isFundSol_norm_le_exp`

Split from `QOU.Transcendental.LiftingDescent.AnalyticChenKZODE` so that each module carries one archimedean step
(issue #12834). The file's overview is in `AnalyticChenKZODE.lean`.

Archimedean step: T3 isFundSol_norm_le_exp
-/

set_option autoImplicit false
open Matrix Set Filter Topology
open QOU.Torsion.ChenMultiplicativeIntegralBridge
namespace QOU.Transcendental.LiftingDescent.AnalyticChenKZODE
section PicardAndGronwall
variable {A : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [NormOneClass A]

/-- Uniform partition point `t_k = k / N` on `[0, 1]`. -/
noncomputable def meshPt (N k : ℕ) : ℝ := (k : ℝ) / (N : ℝ)

/-- Partial `k`-step time-ordered Euler–Riemann product `∏_{j=1}^k (1 + ∫_{t_{j-1}}^{t_j} X(s) ds)`. -/
noncomputable def eulerOrderedStep (X : ℝ → A) (N : ℕ) : ℕ → A
  | 0 => 1
  | k + 1 => (1 + ∫ s in (meshPt N k)..(meshPt N (k + 1)), X s) * eulerOrderedStep X N k

/-- Full `N`-step time-ordered multiplicative integral `∏_{j=1}^N (1 + ∫_{(j-1)/N}^{j/N} X(s) ds)`. -/
noncomputable def eulerOrderedProd (X : ℝ → A) (N : ℕ) : A :=
  eulerOrderedStep X N N

omit [CompleteSpace A] in
/-- Grönwall norm growth bound `‖U(t)‖ ≤ exp(M t)` for a fundamental solution `U' = X U`, `U(0) = 1`. -/
theorem isFundSol_norm_le_exp {X U : ℝ → A} (hU : IsLinearFundSol X U) {M : ℝ}
    (hX : ∀ t ∈ Icc (0 : ℝ) 1, ‖X t‖ ≤ M) {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) :
    ‖U t‖ ≤ Real.exp (M * t) := by
  have hbound := norm_le_gronwallBound_of_norm_deriv_right_le
    (f := U) (f' := fun s => X s * U s) (δ := 1) (K := M) (ε := 0) (a := 0) (b := 1)
    hU.continuousOn
    (fun s hs => hasDerivWithinAt_Ici_of_Icc_zero_one hs (hU.2 s (Ico_subset_Icc_self hs)))
    (by rw [hU.1, norm_one])
    (fun s hs => by
      rw [add_zero]
      calc ‖X s * U s‖ ≤ ‖X s‖ * ‖U s‖ := norm_mul_le _ _
        _ ≤ M * ‖U s‖ := mul_le_mul_of_nonneg_right (hX s (Ico_subset_Icc_self hs)) (norm_nonneg _))
    t ht
  simp only [gronwallBound, sub_zero, one_mul] at hbound
  split_ifs at hbound with hM0
  · subst hM0; simpa using hbound
  · simpa using hbound

end PicardAndGronwall
end QOU.Transcendental.LiftingDescent.AnalyticChenKZODE
