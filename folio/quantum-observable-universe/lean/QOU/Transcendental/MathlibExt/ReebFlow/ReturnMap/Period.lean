import QOU.Transcendental.MathlibExt.ReebFlow.ReturnMap.NotMemDisc

/-!
# ReturnMap, step 5 of 7: `period`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.ReturnMap.LiftMemWindow`.

Archimedean step: T3 period
-/

set_option autoImplicit false

open Set Complex Topology MeasureTheory

open scoped ContDiff ComplexConjugate

noncomputable section

namespace MathlibExt.SliceFlow

open MathlibExt.BoxIsotopy MathlibExt.ReebSphere MathlibExt.ReebSphere.Perturbation MathlibExt.LipschitzFlow

section period

variable {K : Perturbation} {N : ℕ} {p q : ℝ × ℝ} {z : ℝ → ℂ}

/-- **One period.** -/
theorem period (hN : 0 < N) (hq : ∀ θ ∈ Icc Real.pi (2 * Real.pi), z θ = toC ((N : ℝ)⁻¹ • q))
    (hp : ∀ θ ∈ Icc 0 (Real.pi / 3), z θ = toC ((N : ℝ)⁻¹ • p))
    (hz : ∀ θ ∈ Icc 0 (2 * Real.pi), ‖z θ‖ ≤ 1 / 2 ∧ HasDerivAt z (K.Y (cexp (θ * I), z θ)) θ)
    {φ : ℝ → E} (hφ : ∀ t, HasDerivAt φ (K.R (φ t)) t) (h0 : φ 0 = base N p) :
    ∃ T : ℝ, 1 ≤ T ∧ φ T = base N q ∧ (∀ t ∈ Ioo 0 T, φ t ∉ disc) ∧
      ∀ O : Set (ℝ × ℝ), p ∉ O → q ∉ O → ∀ t ∈ Icc 0 T, φ t ∉ window N O := by
  have hπ := Real.pi_pos
  have h2π : (0 : ℝ) ≤ 2 * Real.pi := by linarith
  obtain ⟨C, hC⟩ := exists_lipschitz K.contDiff_R K.hasCompactSupport_R
  set r : ℝ → ℝ := fun θ => K.ρ (cexp (θ * I), IccExtend h2π ((Icc 0 (2 * Real.pi)).restrict z) θ)
    with hr
  have hzc : ContinuousOn z (Icc 0 (2 * Real.pi)) := fun θ hθ =>
    (hz θ hθ).2.continuousAt.continuousWithinAt
  have hrc : Continuous r := by
    have h1 : Continuous K.ρ := by
      exact continuous_const.add (K.smooth.continuous.add (continuous_im.comp
        ((continuous_conj.comp continuous_snd).mul K.contDiff_Y.continuous)))
    exact h1.comp ((by fun_prop : Continuous fun θ : ℝ => cexp (θ * I)).prodMk
      hzc.restrict.Icc_extend')
  have hr1 : ∀ θ, 7 / 8 ≤ r θ ∧ r θ ≤ 9 / 8 := fun θ => K.ρ_mem (normSq_exp θ)
  have hr2 : ∀ θ ∈ Icc 0 (2 * Real.pi), r θ = K.ρ (cexp (θ * I), z θ) := fun θ hθ => by
    simp only [hr]; rw [IccExtend_of_mem _ _ hθ]; rfl
  have hc : ∀ θ ∈ Icc 0 (2 * Real.pi),
      HasDerivAt (fun θ => Perturbation.lift θ (z θ)) (r θ • K.R (Perturbation.lift θ (z θ))) θ := fun θ hθ => by
    obtain ⟨h1, h2⟩ := hz θ hθ
    have h3 : K.α (Perturbation.lift θ (z θ)) (K.V (Perturbation.lift θ (z θ))) = r θ := by
      rw [hr2 θ hθ]
      exact K.α_V (normSq_exp θ) (Real.sqrt_pos.2 (pos_of_le h1)) (sq_add h1)
    rw [K.R_eq (lift_mem h1), h3, smul_smul, mul_inv_cancel₀ (by linarith [(hr1 θ).1]), one_smul]
    exact K.hasDerivAt_lift h1 h2
  have hS := eq_of_reparam (γ := φ) (c := fun θ => Perturbation.lift θ (z θ)) (B := 9 / 8) hC hrc
    (fun θ _ => abs_le.2 ⟨by linarith [(hr1 θ).1], (hr1 θ).2⟩) hφ hc
    (by simp only [h0, base, hp 0 ⟨le_rfl, by positivity⟩])
  set S : ℝ → ℝ := fun t => ∫ x in (0 : ℝ)..t, r x with hSd
  have hS0 : S 0 = 0 := by simp [hSd]
  have hSc : Continuous S := intervalIntegral.continuous_primitive (fun _ _ => hrc.intervalIntegrable _ _) 0
  refine ⟨S (2 * Real.pi), ?_, ?_, fun t ht => ?_, fun O hpO hqO t ht => ?_⟩
  · have := intervalIntegral.integral_mono_on h2π (intervalIntegrable_const (c := (7 / 8 : ℝ)))
      (hrc.intervalIntegrable (μ := volume) 0 (2 * Real.pi)) fun x _ => (hr1 x).1
    simp only [intervalIntegral.integral_const, smul_eq_mul] at this
    have h2 := Real.two_le_pi
    simp only [hSd]; linarith
  · rw [hS _ ⟨h2π, le_rfl⟩]
    simp only [hq _ ⟨by linarith, le_rfl⟩, base, Perturbation.lift]
    simp
  · obtain ⟨θ, hθ, rfl⟩ := intermediate_value_Icc h2π hSc.continuousOn (hS0.symm ▸ Ioo_subset_Icc_self ht)
    rw [hS θ hθ, lift_mem_disc (hz θ hθ).1]
    refine not_mem_disc (lt_of_le_of_ne hθ.1 ?_) (lt_of_le_of_ne hθ.2 ?_)
    · rintro rfl; exact ht.1.ne' hS0
    · rintro rfl; exact ht.2.ne rfl
  · rw [← hS0] at ht
    obtain ⟨θ, hθ, rfl⟩ := intermediate_value_Icc h2π hSc.continuousOn ht
    rw [hS θ hθ, lift_mem_window (hz θ hθ).1]
    rintro ⟨h1, h2⟩
    rcases sixth h1 with h | h
    · rw [hp θ ⟨hθ.1, h⟩, scale_back hN] at h2; exact hpO h2
    · rw [hq θ ⟨h, hθ.2⟩, scale_back hN] at h2; exact hqO h2

end period

end MathlibExt.SliceFlow

end
