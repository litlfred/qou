import QOU.Transcendental.MassTheory.KZHolonomy.Continuity.NormFundSolLe

/-!
# `Continuity`, step 2 of 5: `continuous_fundSol_param`

Split from `QOU.Transcendental.MassTheory.KZHolonomy.Continuity` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Continuity.lean`.

Archimedean step: T1 continuous_fundSol_param
-/

open Set Filter Topology
namespace KZHolonomy
section General
variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]

/-- **Continuity of the fundamental solution in the coupling.**  If `U κ` is the fundamental
solution of `U' = (κ • B) U` on `[0,1]` for every `κ ∈ ℂ`, then `κ ↦ U κ 1` is continuous. -/
theorem continuous_fundSol_param {B : ℝ → A} (hB : ContinuousOn B (Icc 0 1))
    {U : ℂ → ℝ → A} (hU : ∀ κ, IsFundSol (fun t => κ • B t) (U κ)) :
    Continuous (fun κ => U κ 1) := by
  obtain ⟨M₀, hM₀⟩ := (isCompact_Icc (a := (0:ℝ)) (b := 1)).exists_bound_of_continuousOn hB
  set M : ℝ := max M₀ 0
  have hM0 : 0 ≤ M := le_max_right _ _
  have hM : ∀ t ∈ Icc (0:ℝ) 1, ‖B t‖ ≤ M := fun t ht => (hM₀ t ht).trans (le_max_left _ _)
  have hXb : ∀ κ : ℂ, ∀ t ∈ Icc (0:ℝ) 1, ‖κ • B t‖ ≤ ‖κ‖ * M := fun κ t ht => by
    rw [norm_smul]
    exact mul_le_mul_of_nonneg_left (hM t ht) (norm_nonneg _)
  -- the Lipschitz constant at `κ`
  let N : ℂ → ℝ := fun κ => ‖(1:A)‖ * Real.exp ((‖κ‖ + 1) * M)
  let C : ℂ → ℝ := fun κ => M * N κ * gronwallBound 0 (‖κ‖ * M) 1 1
  have est : ∀ κ κ' : ℂ, ‖κ' - κ‖ ≤ 1 → ‖U κ' 1 - U κ 1‖ ≤ ‖κ' - κ‖ * C κ := by
    intro κ κ' hκ
    have hκ' : ‖κ'‖ ≤ ‖κ‖ + 1 := by
      have := norm_le_insert' κ' κ
      linarith
    have hN : ∀ t ∈ Icc (0:ℝ) 1, ‖U κ' t‖ ≤ N κ :=
      norm_fundSol_le (hU κ') (by positivity)
        (fun t ht => (hXb κ' t ht).trans (mul_le_mul_of_nonneg_right hκ' hM0))
    have h := norm_le_of_linear_defect (G := fun t => U κ' t - U κ t)
      (G' := fun t => κ' • B t * U κ' t - κ • B t * U κ t) (p := fun t => κ • B t)
      (K := ‖κ‖ * M) (r := ‖κ' - κ‖ * (M * N κ))
      (fun t ht => ((hU κ').2 t ht).sub ((hU κ).2 t ht))
      (by simp [(hU κ').1, (hU κ).1]) (hXb κ)
      (fun t ht => by
        have e : κ' • B t * U κ' t - κ • B t * U κ t - κ • B t * (U κ' t - U κ t)
            = (κ' - κ) • B t * U κ' t := by
          simp only [mul_sub, sub_smul, sub_mul]
          abel
        rw [e, smul_mul_assoc, norm_smul]
        gcongr
        exact (norm_mul_le _ _).trans (mul_le_mul (hM t ht) (hN t ht) (norm_nonneg _) hM0))
    rw [gronwallBound_zero_eq] at h
    simpa only [C, mul_assoc] using h
  refine continuous_iff_continuousAt.2 fun κ => ?_
  rw [ContinuousAt, tendsto_iff_norm_sub_tendsto_zero]
  refine squeeze_zero' (Eventually.of_forall fun _ => norm_nonneg _) ?_
    (g := fun κ' => ‖κ' - κ‖ * C κ) ?_
  · filter_upwards [Metric.closedBall_mem_nhds κ zero_lt_one] with κ' hκ'
    exact est κ κ' (by simpa [dist_eq_norm] using hκ')
  · have h0 : Tendsto (fun κ' : ℂ => ‖κ' - κ‖) (𝓝 κ) (𝓝 ‖κ - κ‖) :=
      ((continuous_id.sub continuous_const).norm).tendsto κ
    rw [sub_self, norm_zero] at h0
    simpa using h0.mul_const (C κ)

end General

end KZHolonomy
