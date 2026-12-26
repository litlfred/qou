import QOU.Transcendental.Representations.SU2Irreducibles.DenseCoeffs

/-!
# The irreducible representations of `SU(2)` are the `V(n)`: `exists_intertwiner`

Part of `QOU.Transcendental.Representations.SU2Irreducibles`.

Archimedean step: T3 `exists_intertwiner`

-- Ref: [fulton-harris1991] Fulton, Harris, "Representation Theory", Lecture 11
-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. V
-/

set_option autoImplicit false

open TensorProduct Sl2Mod MeasureTheory SL2

namespace QOU.SU2

variable {G : Type*} [Group G] [TopologicalSpace G] (q : G →* SL2 ℂ)
variable {q}

namespace IsSU2

variable (h : IsSU2 q)
include h

section Main

variable [IsTopologicalGroup G] [CompactSpace G]
  {W : Type*} [AddCommGroup W] [Module ℂ W] [FiniteDimensional ℂ W] (π : Representation ℂ G W)

/-- **Averaging.** If the only map of representations `V(n) → W` is `0`, for every `n`, then
`W = 0`. -/
theorem exists_intertwiner [Nontrivial W]
    (hπ : ∀ (φ : Module.Dual ℂ W) (w : W), Continuous fun x => φ (π x w)) :
    ∃ n, ∃ T : (Fin (n + 1) → ℂ) →ₗ[ℂ] W, T ≠ 0 ∧ ∀ x v, T (repV n (q x) v) = π x (T v) := by
  by_contra hno
  push_neg at hno
  letI : MeasurableSpace G := borel G
  haveI : BorelSpace G := ⟨rfl⟩
  set μ : Measure G := Measure.haar
  have hint : ∀ {F : G → ℂ}, Continuous F → Integrable F μ := fun hF =>
    hF.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  obtain ⟨w, hw⟩ := exists_ne (0 : W)
  -- the averaged operator
  have orth : ∀ (n : ℕ) (l : Module.Dual ℂ (Fin (n + 1) → ℂ)) (v : Fin (n + 1) → ℂ)
      (φ : Module.Dual ℂ W), ∫ x, l (repV n (q x⁻¹) v) * φ (π x w) ∂μ = 0 := by
    intro n l v φ
    have hc : ∀ (v : Fin (n + 1) → ℂ) (φ : Module.Dual ℂ W),
        Continuous fun x => l (repV n (q x⁻¹) v) * φ (π x w) := fun v φ =>
      ((h.coeff n l v).continuous.comp continuous_inv).mul (hπ φ w)
    let I : (Fin (n + 1) → ℂ) →ₗ[ℂ] Module.Dual ℂ W →ₗ[ℂ] ℂ :=
      LinearMap.mk₂ ℂ (fun v φ => ∫ x, l (repV n (q x⁻¹) v) * φ (π x w) ∂μ)
        (fun v v' φ => by
          beta_reduce
          rw [← integral_add (hint (hc v φ)) (hint (hc v' φ))]
          simp only [map_add, add_mul])
        (fun c v φ => by
          rw [smul_eq_mul, ← integral_const_mul]; simp only [map_smul, smul_eq_mul, mul_assoc])
        (fun v φ φ' => by
          beta_reduce
          rw [← integral_add (hint (hc v φ)) (hint (hc v φ'))]
          simp only [LinearMap.add_apply, mul_add])
        (fun c v φ => by
          rw [smul_eq_mul, ← integral_const_mul]
          simp only [LinearMap.smul_apply, smul_eq_mul, mul_left_comm])
    let S : (Fin (n + 1) → ℂ) →ₗ[ℂ] W := (Module.evalEquiv ℂ W).symm.toLinearMap ∘ₗ I
    have hS : ∀ v (φ : Module.Dual ℂ W), φ (S v) = ∫ x, l (repV n (q x⁻¹) v) * φ (π x w) ∂μ := by
      intro v φ
      change φ ((Module.evalEquiv ℂ W).symm (I v)) = I v φ
      rw [Module.apply_evalEquiv_symm_apply]
    have hSeq : ∀ y v, S (repV n (q y) v) = π y (S v) := by
      intro y v
      rw [← sub_eq_zero, ← Module.forall_dual_apply_eq_zero_iff ℂ]
      intro φ
      rw [map_sub, sub_eq_zero, hS]
      have h1 : φ (π y (S v)) = (φ ∘ₗ π y) (S v) := rfl
      rw [h1, hS, ← integral_mul_left_eq_self _ y]
      refine integral_congr_ae (Filter.Eventually.of_forall fun x => ?_)
      have h2 : repV n (q (y * x)⁻¹) (repV n (q y) v) = repV n (q x⁻¹) v := by
        rw [← Module.End.mul_apply, ← map_mul, ← map_mul]; simp
      simp only [h2, map_mul, Module.End.mul_apply, LinearMap.comp_apply]
    have hS0 : S = 0 := by
      by_contra hne
      obtain ⟨x, v, hxv⟩ := hno n S hne
      exact hxv (hSeq x v)
    rw [← hS, hS0, LinearMap.zero_apply, map_zero]
  obtain ⟨φ, hφ⟩ : ∃ φ : Module.Dual ℂ W, φ w ≠ 0 := by
    by_contra hall
    push_neg at hall
    exact hw ((Module.forall_dual_apply_eq_zero_iff ℂ w).1 hall)
  have hf : Continuous fun x => φ (π x w) := hπ φ w
  let L : C(G, ℂ) →ₗ[ℂ] ℂ :=
    { toFun := fun c => ∫ x, c x⁻¹ * φ (π x w) ∂μ
      map_add' := fun c c' => by
        have hi : ∀ c : C(G, ℂ), Integrable (fun x => c x⁻¹ * φ (π x w)) μ := fun c =>
          hint ((c.continuous.comp continuous_inv).mul hf)
        rw [← integral_add (hi c) (hi c')]
        simp only [ContinuousMap.add_apply, add_mul]
      map_smul' := fun r c => by
        rw [RingHom.id_apply, smul_eq_mul, ← integral_const_mul]
        simp only [ContinuousMap.smul_apply, smul_eq_mul, mul_assoc] }
  have hLc : Continuous L := by
    refine (L.mkContinuous (∫ x, ‖φ (π x w)‖ ∂μ) fun c => ?_).continuous
    refine (norm_integral_le_integral_norm _).trans ?_
    rw [mul_comm, ← integral_const_mul]
    refine integral_mono (hint ((c.continuous.comp continuous_inv).mul hf)).norm
      ((hint hf).norm.const_mul _) fun x => ?_
    beta_reduce
    rw [norm_mul]
    exact mul_le_mul_of_nonneg_right (c.norm_coe_le_norm _) (norm_nonneg _)
  have hL0 : ∀ c, L c = 0 := by
    have hcl : IsClosed {c | L c = 0} := isClosed_eq hLc continuous_const
    have hsub : (h.coeffs : Set C(G, ℂ)) ⊆ {c | L c = 0} := by
      have : h.coeffs ≤ LinearMap.ker L := by
        refine Submodule.span_le.2 ?_
        rintro _ ⟨n, l, v, rfl⟩
        exact orth n l v φ
      exact this
    intro c
    have := hcl.closure_subset_iff.2 hsub
    rw [h.dense_coeffs.closure_eq] at this
    exact this (Set.mem_univ c)
  have h0 := hL0 ⟨fun x => star (φ (π x⁻¹ w)), continuous_star.comp (hf.comp continuous_inv)⟩
  have h1 : ∫ x, ‖φ (π x w)‖ ^ 2 ∂μ = 0 := by
    have : ((∫ x, ‖φ (π x w)‖ ^ 2 ∂μ : ℝ) : ℂ) = 0 := by
      refine (integral_ofReal (𝕜 := ℂ)).symm.trans (Eq.trans ?_ h0)
      refine integral_congr_ae (Filter.Eventually.of_forall fun x => ?_)
      change _ = star (φ (π x⁻¹⁻¹ w)) * φ (π x w)
      rw [inv_inv, Complex.star_def, mul_comm, Complex.mul_conj, Complex.normSq_eq_norm_sq]; rfl
    exact_mod_cast this
  have hcn : Continuous fun x => ‖φ (π x w)‖ ^ 2 := hf.norm.pow 2
  have h2 := (integral_eq_zero_iff_of_nonneg (fun x => by positivity)
    (hcn.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _))).1 h1
  have h3 := congrFun ((hcn.ae_eq_iff_eq μ continuous_const).1 h2) 1
  simp only [map_one, Module.End.one_apply] at h3
  exact hφ (norm_eq_zero.1 (pow_eq_zero_iff (two_ne_zero)|>.1 h3))

end Main

end IsSU2

end QOU.SU2
