import QOU.Transcendental.MassTheory.KZHolonomy.AnalyticInCoupling.LinearDefect

/-!
# The derivative in the coupling of the endpoint of a fundamental solution

It is the endpoint of the solution of the variational equation.

Archimedean step: T1 hasDerivAt_fundSol_param
-/

set_option autoImplicit false

open Set Filter Topology
namespace KZHolonomy

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]

/-- **The derivative of the endpoint of the fundamental solution in the coupling**: the endpoint
of the solution `V` of the variational equation. -/
theorem hasDerivAt_fundSol_param {B : ℝ → A} (hB : ContinuousOn B (Icc 0 1))
    {U : ℂ → ℝ → A} (hU : ∀ κ, IsFundSol (fun t => κ • B t) (U κ)) {κ : ℂ} {V : ℝ → A}
    (hV0 : V 0 = 0) (hV : ∀ t ∈ Icc (0:ℝ) 1,
      HasDerivWithinAt V (κ • B t * V t + B t * U κ t) (Icc 0 1) t) :
    HasDerivAt (fun κ => U κ 1) (V 1) κ := by
  obtain ⟨M₀, hM₀⟩ := (isCompact_Icc (a := (0:ℝ)) (b := 1)).exists_bound_of_continuousOn hB
  set M : ℝ := max M₀ 0
  have hM0 : 0 ≤ M := le_max_right _ _
  have hM : ∀ t ∈ Icc (0:ℝ) 1, ‖B t‖ ≤ M := fun t ht => (hM₀ t ht).trans (le_max_left _ _)
  have hXb : ∀ κ : ℂ, ∀ t ∈ Icc (0:ℝ) 1, ‖κ • B t‖ ≤ ‖κ‖ * M := fun κ t ht => by
    rw [norm_smul]
    exact mul_le_mul_of_nonneg_left (hM t ht) (norm_nonneg _)
  have hK : 0 ≤ ‖κ‖ * M := by positivity
  set g : ℝ := gronwallBound 0 (‖κ‖ * M) 1 1
  set N : ℝ := ‖(1:A)‖ * Real.exp ((‖κ‖ + 1) * M)
  have hN0 : 0 ≤ N := by positivity
  -- the first-order bound
  have h1 : ∀ κ' : ℂ, ‖κ' - κ‖ ≤ 1 → ∀ t ∈ Icc (0:ℝ) 1,
      ‖U κ' t - U κ t‖ ≤ ‖κ' - κ‖ * (M * N) * g := by
    intro κ' hκ
    have hκ' : ‖κ'‖ ≤ ‖κ‖ + 1 := by
      have := norm_le_insert' κ' κ
      linarith
    have hN : ∀ t ∈ Icc (0:ℝ) 1, ‖U κ' t‖ ≤ N :=
      norm_fundSol_le (hU κ') (by positivity)
        (fun t ht => (hXb κ' t ht).trans (mul_le_mul_of_nonneg_right hκ' hM0))
    refine norm_le_of_linear_defect_all (G' := fun t => κ' • B t * U κ' t - κ • B t * U κ t)
      (p := fun t => κ • B t) hK (by positivity)
      (fun t ht => ((hU κ').2 t ht).sub ((hU κ).2 t ht)) (by simp [(hU κ').1, (hU κ).1]) (hXb κ)
      fun t ht => ?_
    have e : κ' • B t * U κ' t - κ • B t * U κ t - κ • B t * (U κ' t - U κ t)
        = (κ' - κ) • (B t * U κ' t) := by
      simp only [mul_sub, sub_smul, smul_mul_assoc]
      abel
    rw [e, norm_smul]
    gcongr
    exact (norm_mul_le _ _).trans (mul_le_mul (hM t ht) (hN t ht) (norm_nonneg _) hM0)
  -- the second-order bound
  have h2 : ∀ κ' : ℂ, ‖κ' - κ‖ ≤ 1 →
      ‖U κ' 1 - U κ 1 - (κ' - κ) • V 1‖ ≤ ‖κ' - κ‖ ^ 2 * (M * (M * N * g) * g) := by
    intro κ' hκ
    have h := norm_le_of_linear_defect_all (G := fun t => U κ' t - U κ t - (κ' - κ) • V t)
      (G' := fun t => κ' • B t * U κ' t - κ • B t * U κ t
        - (κ' - κ) • (κ • B t * V t + B t * U κ t))
      (p := fun t => κ • B t) (r := ‖κ' - κ‖ * (M * (‖κ' - κ‖ * (M * N) * g))) hK (by
        have := (norm_nonneg _).trans (h1 κ' hκ 0 ⟨le_rfl, zero_le_one⟩)
        positivity)
      (fun t ht => (((hU κ').2 t ht).sub ((hU κ).2 t ht)).sub ((hV t ht).const_smul (κ' - κ)))
      (by simp [(hU κ').1, (hU κ).1, hV0]) (hXb κ)
      (fun t ht => by
        have e : κ' • B t * U κ' t - κ • B t * U κ t - (κ' - κ) • (κ • B t * V t + B t * U κ t)
              - κ • B t * (U κ' t - U κ t - (κ' - κ) • V t)
            = (κ' - κ) • (B t * (U κ' t - U κ t)) := by
          simp only [mul_sub, sub_smul, smul_mul_assoc, smul_add, smul_sub, mul_smul_comm]
          abel
        rw [e, norm_smul]
        gcongr
        exact (norm_mul_le _ _).trans
          (mul_le_mul (hM t ht) (h1 κ' hκ t ht) (norm_nonneg _) hM0))
      1 ⟨zero_le_one, le_rfl⟩
    refine h.trans (le_of_eq ?_)
    ring
  refine hasDerivAt_iff_isLittleO.2 ?_
  refine Asymptotics.IsBigO.trans_isLittleO (g := fun κ' => ‖κ' - κ‖ ^ 2) ?_ ?_
  · refine Asymptotics.IsBigO.of_bound (M * (M * N * g) * g) ?_
    filter_upwards [Metric.closedBall_mem_nhds κ zero_lt_one] with κ' hκ'
    have := h2 κ' (by simpa [dist_eq_norm] using hκ')
    rwa [Real.norm_of_nonneg (by positivity), mul_comm]
  · exact Asymptotics.isLittleO_pow_sub_sub κ one_lt_two

end KZHolonomy
