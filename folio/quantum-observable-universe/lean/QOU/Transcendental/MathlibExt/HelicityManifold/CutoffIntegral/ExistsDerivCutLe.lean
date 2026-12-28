import QOU.Transcendental.MathlibExt.HelicityManifold.CutoffIntegral.DerivCut

/-!
# Cutoffs near the wall of a half space: `exists_deriv_cut_le`

One step towards Khesin's theorem on the invariance of helicity; see `HelicityManifold.lean`.

Archimedean step: T2 `exists_deriv_cut_le`
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped ContDiff

namespace MathlibExt.HelicityManifold

local notation "V3" => EuclideanSpace ℝ (Fin 3)

lemma exists_deriv_cut_le :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ (n : ℕ) (t : ℝ), |deriv (cut n) t| ≤ C * (n + 1) := by
  have hc : Continuous (deriv Real.smoothTransition) :=
    (Real.smoothTransition.contDiff (n := 1)).continuous_deriv le_rfl
  obtain ⟨C, hC⟩ := (isCompact_Icc (a := (0 : ℝ)) (b := 1)).exists_bound_of_continuousOn
    hc.continuousOn
  have h : ∀ t, |deriv Real.smoothTransition t| ≤ max C 0 := fun t => by
    by_cases ht : t ∈ Icc (0 : ℝ) 1
    · exact (hC t ht).trans (le_max_left _ _)
    · have h0 : deriv Real.smoothTransition t = 0 := by
        rcases lt_or_ge t 0 with h | h
        · have h1 : Real.smoothTransition =ᶠ[𝓝 t] fun _ => 0 :=
            (eventually_lt_nhds h).mono fun s hs => Real.smoothTransition.zero_of_nonpos hs.le
          rw [h1.deriv_eq, deriv_const]
        · have h1 : Real.smoothTransition =ᶠ[𝓝 t] fun _ => 1 :=
            (eventually_gt_nhds (not_le.1 fun h2 => ht ⟨h, h2⟩)).mono fun s hs =>
              Real.smoothTransition.one_of_one_le hs.le
          rw [h1.deriv_eq, deriv_const]
      rw [h0, abs_zero]
      exact le_max_right _ _
  refine ⟨max C 0, le_max_right _ _, fun n t => ?_⟩
  rw [deriv_cut, abs_mul, abs_of_nonneg (by positivity : (0 : ℝ) ≤ n + 1), mul_comm]
  exact mul_le_mul_of_nonneg_right (h _) (by positivity)

end MathlibExt.HelicityManifold
