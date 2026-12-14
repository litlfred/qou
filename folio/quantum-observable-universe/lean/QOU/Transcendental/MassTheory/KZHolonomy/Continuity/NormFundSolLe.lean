import QOU.Transcendental.HeckeTemperleyLieb.KZHolonomy.BraidRep
import Mathlib.Analysis.Normed.Ring.Units

/-!
# `Continuity`, step 1 of 5: `norm_fundSol_le`

Split from `QOU.Transcendental.MassTheory.KZHolonomy.Continuity` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Continuity.lean`.

Archimedean step: T3 norm_fundSol_le
-/

open Set Filter Topology

namespace KZHolonomy

section General

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]

/-- A uniform bound on a fundamental solution whose coefficient is bounded by `K`. -/
lemma norm_fundSol_le {X U : ℝ → A} {K : ℝ} (hU : IsFundSol X U) (hK : 0 ≤ K)
    (hX : ∀ t ∈ Icc (0:ℝ) 1, ‖X t‖ ≤ K) :
    ∀ t ∈ Icc (0:ℝ) 1, ‖U t‖ ≤ ‖(1:A)‖ * Real.exp K := by
  intro t ht
  have key := norm_le_gronwallBound_of_norm_deriv_right_le (f := U)
    (f' := fun s => X s * U s) (δ := ‖(1:A)‖) (K := K) (ε := 0) (a := 0) (b := 1)
    hU.continuousOn
    (fun s hs => hasDerivWithinAt_Ici_of_Icc hs (hU.2 s (Ico_subset_Icc_self hs)))
    (by rw [hU.1])
    (fun s hs => by
      rw [add_zero]
      exact (norm_mul_le _ _).trans
        (mul_le_mul_of_nonneg_right (hX s (Ico_subset_Icc_self hs)) (norm_nonneg _)))
    t ht
  rw [gronwallBound_ε0, sub_zero] at key
  exact key.trans (mul_le_mul_of_nonneg_left
    (Real.exp_le_exp.2 (mul_le_of_le_one_right hK ht.2)) (norm_nonneg _))

end General
end KZHolonomy
