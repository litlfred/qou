import QOU.Transcendental.MathlibExt.HarmonicRepresentative.TranslateMulOfFixed

/-!
# The harmonic part of a closed square-integrable form, step 5 of 10: `exists_form_of_smoothedExact`

The overview is in `QOU.Transcendental.MathlibExt.HarmonicRepresentative`.

Archimedean step: T3 `SquareIntegrableForms.exists_form_of_smoothedExact`
-/

namespace MathlibExt.SquareIntegrableForms

open Set MeasureTheory Filter SmoothForms HermitianSquares SmoothVectors HomogeneousRepresentation
  LieCohomology EquivariantForms EquivariantDecomposition CasimirDecomposition StarDecomposition
  PositiveTrace
open scoped Topology ContDiff ENNReal NNReal InnerProductSpace

-- Lean v4.35 port: `LieRing.ofAssociativeRing` is no longer a global instance.
attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [FiniteDimensional ℝ A] [CompleteSpace A]
  [MeasurableSpace A] [BorelSpace A] {Λ : Subgroup Aˣ} [MeasurableSpace (Aˣ ⧸ Λ)]
  [BorelSpace (Aˣ ⧸ Λ)] [MeasurableSMul Aˣ (Aˣ ⧸ Λ)] {ν : Measure (Aˣ ⧸ Λ)} [IsFiniteMeasure ν]
  [SMulInvariantMeasure Aˣ (Aˣ ⧸ Λ) ν] {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

variable [StarRing A] [StarModule ℝ A] [ContinuousStar A] {n : ℕ} [CompleteSpace E]
  {l : Measure Aˣ} [l.IsMulLeftInvariant] [l.IsMulRightInvariant] [IsFiniteMeasureOnCompacts l]
  {β : Type*} [Fintype β] {b : Module.Basis β ℝ (selfAdjoint.submodule ℝ A)}

/-- **The differential of a smoothed form is the class of the differential of a smooth form** on the
cone. -/
theorem exists_form_of_smoothedExact [ν.IsOpenPosMeasure] (hν : ν ≠ 0)
    (hπc : ∀ F : Lp E 2 ν, Continuous fun g => rep Aˣ E ν 2 g F)
    {G : Forms (rep Aˣ E ν 2) b (n + 1) fun k : unitaryUnits A =>
      (act k : selfAdjoint.submodule ℝ A →ₗ[ℝ] selfAdjoint.submodule ℝ A)}
    (hG : G ∈ smoothedExact b n act l hπc) :
    ∃ φ : smoothForms E (cone A) n,
      (∀ c ∈ Λ, ∀ (g : Aˣ) v, translate φ.1 v (c * g) = translate φ.1 v g) ∧
        ∀ v, IsRep (toForm G v) fun a => translate (d φ).1 v (Ring.inverse a) := by
  have : Fact ((2 : ℝ≥0∞) ≠ ⊤) := ⟨ENNReal.ofNat_ne_top⟩
  obtain ⟨φ, w, hφ, hG⟩ := hG
  let θ := (2 : ℝ) • smoothed l hπc w φ
  have hθ (v) : ∃ U : A → E, IsRep (θ v : Lp E 2 ν) U := by
    obtain ⟨U, hU, -, hU', hU'', -⟩ := exists_smooth_representative (l := l) hν w.contDiff
        w.isCompact
      w.subset w.eq_zero (φ v : Lp E 2 ν)
    exact ⟨_, (IsRep.mk hU hU' hU'').smul 2⟩
  obtain ⟨ψ, hψ⟩ := exists_form (θ := (smoothVectors (rep Aˣ E ν 2)).subtype.compAlternatingMap θ)
      hθ
    fun k hk v => by
      let k' : unitaryUnits A := ⟨k, by
        change star (k : A) = _
        rw [← left_inv_eq_right_inv k.inv_mul hk]⟩
      have h := isInvariant_smoothed (l := l) hπc w hφ k' v
      have h₂ : θ (fun j => sandwich (k : A) (star (k : A)) (v j)) = restrict (rep Aˣ E ν 2) k
          (θ v) := by
        change (2 : ℝ) • smoothed l hπc w φ _ = _
        rw [show (fun j => sandwich (k : A) (star (k : A)) (v j)) = fun j => act k' (v j) from
          funext fun j => (act_eq_sandwich k' (v j)).symm, h]
        exact (map_smul _ _ _).symm
      exact congrArg Subtype.val h₂
  refine ⟨ψ, fun c hc g v => translate_mul_of_isRep (hψ v) hc g, fun v => ?_⟩
  · have h := isRep_formD (θ := θ) hψ v
    have h₂ : toForm G = (smoothVectors (rep Aˣ E ν 2)).subtype.compAlternatingMap
        ((2⁻¹ : ℝ) • formD θ) := by
      refine Module.Basis.ext_alternating b fun x _ => ?_
      rw [toForm_basis, hG]
      change _ = (((2⁻¹ : ℝ) • formD θ) fun i => b (x i) : smoothVectors (rep Aˣ E ν 2)).1
      refine congrArg Subtype.val ?_
      rw [AlternatingMap.smul_apply, formD_apply, formD_apply, Finset.smul_sum]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [smul_comm, AlternatingMap.smul_apply, lie_smul, inv_smul_smul₀ two_ne_zero]
    rw [h₂]
    exact h

end MathlibExt.SquareIntegrableForms
