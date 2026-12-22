import QOU.Transcendental.MathlibExt.KZHolonomy.FlatTransport.ExistsUniformNearCompactNorm
import QOU.Transcendental.MathlibExt.KZHolonomy.FlatTransport

/-! Chain step of `QOU.Transcendental.MathlibExt.KZHolonomy.FlatTransport`: `norm_le_of_linear_defect`. Statement and proof unchanged. -/

namespace KZHolonomy
open Set Filter Topology Metric
variable {E A : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedRing A] [NormedAlgebra ℝ A]

/-- Grönwall for a function whose defect against a bounded linear equation is bounded. -/
lemma norm_le_of_linear_defect {G G' p : ℝ → A} {K r : ℝ}
    (hG : ∀ t ∈ Icc (0:ℝ) 1, HasDerivWithinAt G (G' t) (Icc 0 1) t)
    (hG0 : G 0 = 0) (hp : ∀ t ∈ Icc (0:ℝ) 1, ‖p t‖ ≤ K)
    (hr : ∀ t ∈ Icc (0:ℝ) 1, ‖G' t - p t * G t‖ ≤ r) :
    ‖G 1‖ ≤ gronwallBound 0 K r 1 := by
  have key := norm_le_gronwallBound_of_norm_deriv_right_le (f := G) (f' := G') (δ := 0)
    (K := K) (ε := r) (a := 0) (b := 1)
    (fun t ht => (hG t ht).continuousWithinAt)
    (fun t ht => (hG t (Ico_subset_Icc_self ht)).mono_of_mem_nhdsWithin
      (Icc_mem_nhdsGE_of_mem ht))
    (by simp [hG0])
    (fun t ht => by
      have ht' := Ico_subset_Icc_self ht
      calc ‖G' t‖ = ‖(G' t - p t * G t) + p t * G t‖ := by rw [sub_add_cancel]
        _ ≤ ‖G' t - p t * G t‖ + ‖p t * G t‖ := norm_add_le _ _
        _ ≤ r + K * ‖G t‖ := add_le_add (hr t ht')
            ((norm_mul_le _ _).trans (mul_le_mul_of_nonneg_right (hp t ht') (norm_nonneg _)))
        _ = K * ‖G t‖ + r := add_comm _ _)
    1 ⟨zero_le_one, le_rfl⟩
  simpa using key

end KZHolonomy
