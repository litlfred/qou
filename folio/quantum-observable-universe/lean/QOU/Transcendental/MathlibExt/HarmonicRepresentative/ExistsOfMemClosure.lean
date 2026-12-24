import QOU.Transcendental.MathlibExt.HarmonicRepresentative.TendstoLintegralOfIsRep

/-!
# The harmonic part of a closed square-integrable form, step 9 of 10: `exists_of_mem_closure`

The overview is in `QOU.Transcendental.MathlibExt.HarmonicRepresentative`.

Archimedean step: T3 `SquareIntegrableForms.exists_of_mem_closure`
-/

namespace MathlibExt.SquareIntegrableForms

open Set MeasureTheory Filter SmoothForms HermitianSquares SmoothVectors HomogeneousRepresentation
  LieCohomology EquivariantForms EquivariantDecomposition CasimirDecomposition StarDecomposition
  PositiveTrace
open scoped Topology ContDiff ENNReal NNReal InnerProductSpace

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [FiniteDimensional ℝ A] [CompleteSpace A]
  [MeasurableSpace A] [BorelSpace A] {Λ : Subgroup Aˣ} [MeasurableSpace (Aˣ ⧸ Λ)]
  [BorelSpace (Aˣ ⧸ Λ)] [MeasurableSMul Aˣ (Aˣ ⧸ Λ)] {ν : Measure (Aˣ ⧸ Λ)} [IsFiniteMeasure ν]
  [SMulInvariantMeasure Aˣ (Aˣ ⧸ Λ) ν] {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

variable [StarRing A] [StarModule ℝ A] [ContinuousStar A] {n : ℕ} [CompleteSpace E]
  {l : Measure Aˣ} [l.IsMulLeftInvariant] [l.IsMulRightInvariant] [IsFiniteMeasureOnCompacts l]
  {β : Type*} [Fintype β] {b : Module.Basis β ℝ (selfAdjoint.submodule ℝ A)}

/-- From the decomposition of the class to the decomposition of the form. -/
theorem exists_of_mem_closure [ν.IsOpenPosMeasure] [l.IsOpenPosMeasure] (hν : ν ≠ 0)
    (hπc : ∀ F : Lp E 2 ν, Continuous fun g => rep Aˣ E ν 2 g F)
    {η : smoothForms E (cone A) (n + 1)} (h : IsSquareIntegrable Λ ν η)
    {F θ : Forms (rep Aˣ E ν 2) b (n + 1) fun k : unitaryUnits A =>
      (act k : selfAdjoint.submodule ℝ A →ₗ[ℝ] selfAdjoint.submodule ℝ A)}
    (hF : F ∈ closure (smoothedExact b n act l hπc))
    (hθ : ∀ g ∈ connectedComponent (1 : Aˣ), ∀ x, rep Aˣ E ν 2 g (θ.1 x) = θ.1 x)
    (hsum : ∀ x, F.1 x + θ.1 x = h.toForm fun j => b (x j)) :
    ∃ τ : smoothForms E (cone A) (n + 1),
      (∀ c ∈ Λ, ∀ (g : Aˣ) v, translate τ.1 v (c * g) = translate τ.1 v g) ∧
      (∀ g ∈ connectedComponent (1 : Aˣ), ∀ (k : Aˣ) v,
        translate τ.1 v (g * k) = translate τ.1 v k) ∧
      ∃ φ : ℕ → smoothForms E (cone A) n,
        (∀ i, ∀ c ∈ Λ, ∀ (g : Aˣ) v, translate (φ i).1 v (c * g) = translate (φ i).1 v g) ∧
        ∀ (m : Measure (Herm A)) [m.IsAddHaarMeasure] (C : Set (Herm A)), IsCompact C → C ⊆ cone A →
          Tendsto (fun i => ∫⁻ x in C, ‖(d (φ i) - (η - τ)).1 x‖ₑ ∂m) atTop (𝓝 0) := by
  let G : Subgroup Aˣ := Subgroup.connectedComponentOfOne Aˣ
  have : G.Normal := ⟨fun k hk g => by
    have h₁ : Continuous fun k : Aˣ => g * k * g⁻¹ := by fun_prop
    have h₂ := h₁.mapsTo_connectedComponent 1 hk
    rwa [mul_one, mul_inv_cancel] at h₂⟩
  have : LocallyConnectedSpace Aˣ := (Units.isOpenEmbedding_val (R := A)).locallyConnectedSpace
  have hGo : IsOpen (G : Set Aˣ) := isOpen_connectedComponent
  -- the invariant part
  have hθ' (v : Fin (n + 1) → Herm A) (g) (hg : g ∈ G) :
      rep Aˣ E ν 2 g (toForm θ v) = toForm θ v := by
    rw [toForm_apply, MultilinearValues.ext_apply, map_sum]
    exact Finset.sum_congr rfl fun x _ => by rw [map_smul, hθ g hg]
  obtain ⟨τ, hτ⟩ := exists_form (θ := toForm θ)
    (fun v => exists_isRep_of_fixed hν l hGo (hθ' v)) fun k hk v => by
      let k' : unitaryUnits A := ⟨k, by
        change star (k : A) = _
        rw [← left_inv_eq_right_inv k.inv_mul hk]⟩
      refine Eq.trans (congrArg (toForm θ) (funext fun j => ?_)) (θ.2.2 k' v)
      exact (act_eq_sandwich k' (v j)).symm
  refine ⟨τ, fun c hc g v => translate_mul_of_isRep (hτ v) hc g,
    fun g hg k v => translate_mul_of_fixed (G := G) (hτ v) (hθ' v) hg k, ?_⟩
  -- the differentials
  obtain ⟨S, hS, hSF⟩ := mem_closure_iff_seq_limit.1 hF
  choose φ hφ hφ' using fun i => exists_form_of_smoothedExact hν hπc (hS i)
  refine ⟨φ, hφ, fun m _ C hC hCU => ?_⟩
  have hr (i : ℕ) (x : Fin (n + 1) → _) : IsRep ((S i).1 x - F.1 x) fun a =>
      translate (d (φ i) - (η - τ)).1 (fun j => b (x j)) (Ring.inverse a) := by
    refine isRep_sub_sub (hφ' i fun j => b (x j)) (h.isRep fun j => b (x j)) (hτ fun j => b (x j))
        ?_
    rw [toForm_basis, toForm_basis, show (h.memLp fun j => b (x j)).toLp = F.1 x + θ.1 x
        from (hsum x).symm,
      neg_one_smul]
    abel
  refine tendsto_lintegral_of_isRep (l := l) b hr (fun x => ?_) hC hCU
  have h₂ : Tendsto (fun i => (S i).1 x) atTop (𝓝 (F.1 x)) :=
    (((PiLp.continuous_apply 2 _ x).comp continuous_subtype_val).tendsto F).comp hSF
  simpa only [edist_eq_enorm_sub] using tendsto_iff_edist_tendsto_0.1 h₂

end MathlibExt.SquareIntegrableForms
