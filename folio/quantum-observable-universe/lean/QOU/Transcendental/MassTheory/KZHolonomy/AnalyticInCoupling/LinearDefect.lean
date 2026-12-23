import QOU.Transcendental.MassTheory.KZHolonomy.Continuity

/-!
# Grönwall's inequality for a linear defect

Archimedean step: T1 norm_le_of_linear_defect_all
-/

set_option autoImplicit false

open Set Filter Topology
namespace KZHolonomy

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]

/-- Grönwall's inequality for a linear defect, at every time. -/
theorem norm_le_of_linear_defect_all {G G' p : ℝ → A} {K r : ℝ} (hK : 0 ≤ K) (hr0 : 0 ≤ r)
    (hG : ∀ t ∈ Icc (0:ℝ) 1, HasDerivWithinAt G (G' t) (Icc 0 1) t)
    (hG0 : G 0 = 0) (hp : ∀ t ∈ Icc (0:ℝ) 1, ‖p t‖ ≤ K)
    (hr : ∀ t ∈ Icc (0:ℝ) 1, ‖G' t - p t * G t‖ ≤ r) :
    ∀ t ∈ Icc (0:ℝ) 1, ‖G t‖ ≤ r * gronwallBound 0 K 1 1 := by
  intro t ht
  have key := norm_le_gronwallBound_of_norm_deriv_right_le (f := G) (f' := G') (δ := 0)
    (K := K) (ε := r) (a := 0) (b := 1)
    (fun t ht => (hG t ht).continuousWithinAt)
    (fun t ht => hasDerivWithinAt_Ici_of_Icc ht (hG t (Ico_subset_Icc_self ht)))
    (by simp [hG0])
    (fun t ht => by
      have ht' := Ico_subset_Icc_self ht
      calc ‖G' t‖ = ‖(G' t - p t * G t) + p t * G t‖ := by rw [sub_add_cancel]
        _ ≤ ‖G' t - p t * G t‖ + ‖p t * G t‖ := norm_add_le _ _
        _ ≤ r + K * ‖G t‖ := add_le_add (hr t ht')
            ((norm_mul_le _ _).trans (mul_le_mul_of_nonneg_right (hp t ht') (norm_nonneg _)))
        _ = K * ‖G t‖ + r := add_comm _ _)
    t ht
  rw [gronwallBound_zero_eq, sub_zero] at key
  refine key.trans (mul_le_mul_of_nonneg_left ?_ hr0)
  unfold gronwallBound
  split_ifs with h
  · simpa using ht.2
  · have hKpos : 0 < K := lt_of_le_of_ne hK (Ne.symm h)
    have : Real.exp (K * t) ≤ Real.exp (K * 1) :=
      Real.exp_le_exp.2 (mul_le_mul_of_nonneg_left ht.2 hK)
    gcongr

end KZHolonomy
