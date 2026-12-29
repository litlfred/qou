import QOU.Transcendental.MathlibExt.VectorIntegral.LintegralNorm

/-!
# Integrals over a vector in coordinates along an orthonormal family

Let `o₁, …, o_k` be orthonormal vectors in `𝕜ⁿ`, where `𝕜` is `ℝ` or `ℂ` and `n = k + m` with
`m > 0`.  The integral of a function of the length of the component of `x` orthogonal to all
`oᵢ`, over the vectors `x` with `|⟪oᵢ, x⟫| ≤ ρᵢ`, is at most a constant times the product of the
powers `ρᵢ^e` and the integral in the length `s` with the density `s^(em-1)`, where `e` is the
degree of `𝕜` over `ℝ`.  The constant does not depend on the vectors `oᵢ`.

* `FrameIntegral.lintegral_norm`: a function of the norm.
* `FrameIntegral.exists_lintegral_vector_le`: the estimate.

Archimedean step: T1 `FrameIntegral.exists_lintegral_vector_le`
-/

namespace MathlibExt.FrameIntegral

open Set MeasureTheory Measure Metric Module
open scoped ENNReal InnerProductSpace

variable (𝕜 : Type*) [RCLike 𝕜]

theorem exists_lintegral_vector_le {k m : ℕ} (hm : 0 < m)
    (μ : Measure (EuclideanSpace 𝕜 (Fin (k + m)))) [μ.IsAddHaarMeasure] :
    ∃ C : ℝ≥0∞, C ≠ ⊤ ∧ ∀ o : Fin k → EuclideanSpace 𝕜 (Fin (k + m)), Orthonormal 𝕜 o →
      ∀ ρ : Fin k → ℝ, (∀ i, 0 ≤ ρ i) → ∀ G : ℝ → ℝ≥0∞, Measurable G →
        ∫⁻ x in {x | ∀ i, ‖⟪o i, x⟫_𝕜‖ ≤ ρ i}, G ‖x - ∑ i, ⟪o i, x⟫_𝕜 • o i‖ ∂μ ≤
          C * (∏ i, ENNReal.ofReal (ρ i ^ finrank ℝ 𝕜)) *
            ∫⁻ s in Ioi (0 : ℝ), ENNReal.ofReal (s ^ (finrank ℝ 𝕜 * m - 1)) * G s := by
  let F := EuclideanSpace 𝕜 (Fin m)
  have : Nonempty (Fin m) := ⟨⟨0, hm⟩⟩
  have hF : finrank ℝ F = finrank ℝ 𝕜 * m := by
    rw [← finrank_mul_finrank ℝ 𝕜, finrank_euclideanSpace_fin]
  let ν₁ : Measure 𝕜 := addHaar
  let ν₂ : Measure F := addHaar
  let ν : Measure ((Fin k → 𝕜) × F) := (Measure.pi fun _ => ν₁).prod ν₂
  let B : Set ((Fin k → 𝕜) × F) := {p | ∑ i, ‖p.1 i‖ ^ 2 + ‖p.2‖ ^ 2 < 1}
  have hB : IsOpen B := isOpen_lt (by fun_prop) continuous_const
  have hB₀ : ν B ≠ 0 := (hB.measure_pos ν ⟨0, by simp [B]⟩).ne'
  let S := ν₂.toSphere univ
  have hS : S ≠ ⊤ := measure_ne_top _ _
  refine ⟨μ (ball 0 1) / ν B * (ν₁ (ball 0 1) ^ k * S), ?_, fun o ho ρ hρ G hG => ?_⟩
  · refine ENNReal.mul_ne_top (ENNReal.div_ne_top measure_ball_lt_top.ne hB₀) ?_
    exact ENNReal.mul_ne_top (ENNReal.pow_ne_top measure_ball_lt_top.ne) hS
  -- an orthonormal basis that extends the given vectors
  obtain ⟨β, hβ⟩ : ∃ β : OrthonormalBasis (Fin k ⊕ Fin m) 𝕜 (EuclideanSpace 𝕜 (Fin (k + m))),
      ∀ i, β (.inl i) = o i := by
    let f (x : range (Sum.inl : Fin k → Fin k ⊕ Fin m)) : Fin k := x.2.choose
    have hf (x) : Sum.inl (f x) = (x : Fin k ⊕ Fin m) := x.2.choose_spec
    have h₁ : Orthonormal 𝕜 ((range (Sum.inl : Fin k → Fin k ⊕ Fin m)).restrict
        (Sum.elim o 0)) := by
      have h₂ := ho.comp f fun x y h => Subtype.ext (by rw [← hf x, ← hf y, h])
      convert h₂ using 1
      funext x
      show Sum.elim o 0 (x : Fin k ⊕ Fin m) = o (f x)
      rw [← hf x]
      rfl
    obtain ⟨β, hβ⟩ := h₁.exists_orthonormalBasis_extension_of_card_eq (by simp)
    exact ⟨β, fun i => hβ _ (mem_range_self i)⟩
  let Ψ : EuclideanSpace 𝕜 (Fin (k + m)) ≃+ (Fin k → 𝕜) × F :=
    { toFun x := (fun i => ⟪β (.inl i), x⟫_𝕜, WithLp.toLp 2 fun j => ⟪β (.inr j), x⟫_𝕜)
      invFun p := β.repr.symm (WithLp.toLp 2 (Sum.elim p.1 p.2))
      left_inv x := by
        refine β.repr.injective ?_
        rw [LinearIsometryEquiv.apply_symm_apply]
        ext i
        rw [β.repr_apply_apply]
        rcases i with i | i <;> rfl
      right_inv p := by
        refine Prod.ext (funext fun i => ?_) ?_
        · change ⟪β (.inl i), _⟫_𝕜 = _
          rw [← β.repr_apply_apply, LinearIsometryEquiv.apply_symm_apply]
          rfl
        · ext i
          change ⟪β (.inr i), _⟫_𝕜 = _
          rw [← β.repr_apply_apply, LinearIsometryEquiv.apply_symm_apply]
          rfl
      map_add' x y := by
        refine Prod.ext (funext fun i => inner_add_right _ _ _) ?_
        ext i
        exact inner_add_right _ _ _ }
  have hΨ : Continuous Ψ := by
    change Continuous fun x => ((fun i => ⟪β (.inl i), x⟫_𝕜 : Fin k → 𝕜),
      (WithLp.toLp 2 fun j => ⟪β (.inr j), x⟫_𝕜 : F))
    refine (continuous_pi fun i => by fun_prop).prodMk ?_
    exact (PiLp.continuous_toLp 2 _).comp (continuous_pi fun i => by fun_prop)
  have hΨ' : Continuous Ψ.symm := by
    change Continuous fun p : (Fin k → 𝕜) × F => β.repr.symm (WithLp.toLp 2 (Sum.elim p.1 p.2))
    refine β.repr.symm.continuous.comp ((PiLp.continuous_toLp 2 _).comp (continuous_pi fun i => ?_))
    rcases i with i | i
    · exact (continuous_apply i).comp continuous_fst
    · exact (EuclideanSpace.proj i : F →L[𝕜] 𝕜).continuous.comp continuous_snd
  have hsq (x) : ‖x‖ ^ 2 = ∑ i, ‖(Ψ x).1 i‖ ^ 2 + ‖(Ψ x).2‖ ^ 2 := by
    rw [← β.sum_sq_norm_inner_right x, Fintype.sum_sum_type, EuclideanSpace.norm_sq_eq]
    rfl
  have : (μ.map Ψ).IsAddHaarMeasure := Ψ.isAddHaarMeasure_map μ hΨ hΨ'
  have hc : μ.map Ψ = (μ (ball 0 1) / ν B) • ν := by
    have h₁ := isAddLeftInvariant_eq_smul (μ.map Ψ) ν
    have h₂ : (μ.map Ψ) B = μ (ball 0 1) := by
      rw [map_apply hΨ.measurable hB.measurableSet]
      refine congrArg μ (ext fun x => ?_)
      rw [mem_ball_zero_iff, ← sq_lt_one_iff₀ (norm_nonneg x), hsq]
      rfl
    have hB₁ : ν B ≠ ⊤ := by
      refine ((measure_mono fun p hp => ?_).trans_lt
        (measure_closedBall_lt_top (x := (0 : (Fin k → 𝕜) × F)) (r := 1))).ne
      have h₃ : ∑ i, ‖p.1 i‖ ^ 2 + ‖p.2‖ ^ 2 < 1 := hp
      have h₄ : 0 ≤ ∑ i, ‖p.1 i‖ ^ 2 := Finset.sum_nonneg fun i _ => sq_nonneg _
      rw [mem_closedBall_zero_iff, Prod.norm_def]
      refine max_le ((pi_norm_le_iff_of_nonneg zero_le_one).2 fun i => ?_) ?_
      · have h₅ := Finset.single_le_sum (f := fun i => ‖p.1 i‖ ^ 2) (fun i _ => sq_nonneg _)
          (Finset.mem_univ i)
        exact (sq_le_one_iff₀ (norm_nonneg _)).1 (by nlinarith [sq_nonneg ‖p.2‖])
      · exact (sq_le_one_iff₀ (norm_nonneg _)).1 (by linarith)
    rw [h₁] at h₂
    have h₃ : (addHaarScalarFactor (μ.map Ψ) ν : ℝ≥0∞) = μ (ball 0 1) / ν B :=
      (ENNReal.eq_div_iff hB₀ hB₁).2 ((mul_comm _ _).trans h₂)
    rw [← h₃]
    exact h₁
  let T : Set (Fin k → 𝕜) := Set.pi univ fun i => closedBall 0 (ρ i)
  have hT : MeasurableSet T := MeasurableSet.univ_pi fun i => measurableSet_closedBall
  have hG' : Measurable fun p : (Fin k → 𝕜) × F => G ‖p.2‖ := hG.comp measurable_snd.norm
  have h₁ : ∫⁻ x in {x | ∀ i, ‖⟪o i, x⟫_𝕜‖ ≤ ρ i}, G ‖x - ∑ i, ⟪o i, x⟫_𝕜 • o i‖ ∂μ =
      ∫⁻ p in T ×ˢ univ, G ‖p.2‖ ∂(μ.map Ψ) := by
    rw [setLIntegral_map (hT.prod MeasurableSet.univ) hG' hΨ.measurable]
    have h₂ : {x | ∀ i, ‖⟪o i, x⟫_𝕜‖ ≤ ρ i} = Ψ ⁻¹' (T ×ˢ univ) := by
      ext x
      simp only [mem_setOf_eq, mem_preimage, mem_prod, mem_univ, and_true, T, mem_pi,
        mem_closedBall_zero_iff, true_imp_iff, ← hβ]
      rfl
    rw [h₂]
    refine lintegral_congr fun x => congrArg G ?_
    have h₃ : x - ∑ i, ⟪o i, x⟫_𝕜 • o i = Ψ.symm (0, (Ψ x).2) := by
      have h₄ := (β.sum_repr x).symm
      rw [Fintype.sum_sum_type] at h₄
      have h₅ : ∑ i, β.repr x (.inl i) • β (.inl i) = ∑ i, ⟪o i, x⟫_𝕜 • o i :=
        Finset.sum_congr rfl fun i _ => by rw [β.repr_apply_apply, hβ]
      have h₆ := β.sum_repr_symm (WithLp.toLp 2 (Sum.elim (0 : Fin k → 𝕜) (Ψ x).2))
      rw [Fintype.sum_sum_type, Finset.sum_eq_zero fun i _ => by exact zero_smul 𝕜 _,
          zero_add] at h₆
      rw [h₅] at h₄
      refine (sub_eq_iff_eq_add'.2 h₄).trans (Eq.trans ?_ h₆)
      exact Finset.sum_congr rfl fun i _ => by rw [β.repr_apply_apply]; rfl
    have h₄ := hsq (Ψ.symm (0, (Ψ x).2))
    rw [Ψ.apply_symm_apply] at h₄
    simp only [Pi.zero_apply, norm_zero, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow,
      Finset.sum_const_zero, zero_add] at h₄
    rw [h₃]
    exact (sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).1 h₄
  rw [h₁, hc, restrict_smul, lintegral_smul_measure, smul_eq_mul, ← prod_restrict, restrict_univ,
    lintegral_prod _ hG'.aemeasurable]
  change _ * ∫⁻ _, ∫⁻ y, G ‖y‖ ∂ν₂ ∂_ ≤ _
  rw [lintegral_const, restrict_apply_univ, lintegral_norm ν₂ hG, hF, pi_pi]
  simp only [addHaar_closedBall ν₁ _ (hρ _)]
  rw [Finset.prod_mul_distrib, Finset.prod_const, Finset.card_univ, Fintype.card_fin]
  refine le_of_eq ?_
  ring

end MathlibExt.FrameIntegral
