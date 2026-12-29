import QOU.Transcendental.MathlibExt.CommensurableFinite.FiniteIntegralEnd

/-!
# Bounded sets in an arithmetic group are finite

Let `K` be a number field.  Only finitely many linear maps of `Kⁿ` preserve the vectors with
integral coordinates and have norm at most `B` at each archimedean place.  The same is true for
the elements of a subgroup of `GL_n(K)` that is commensurable with `GL_n(𝓞)`.

* `GeneralLinear.finite_integralEnd`: the statement for linear maps.
* `GeneralLinear.finite_norm_realEmbedding_le`: the statement for groups.

Archimedean step: T1 `GeneralLinear.finite_norm_realEmbedding_le`
-/

namespace MathlibExt.GeneralLinear

open NumberField DiscreteLinearGroup

variable (K : Type) [Field K] [NumberField K] {κ : Type} [Fintype κ] [DecidableEq κ]

variable {K} {N : ℕ}

/-- **Bounded subsets of an arithmetic group are finite.** -/
theorem finite_norm_realEmbedding_le {Γ : Subgroup (GLK K (Fin N))}
    (hΓ : Γ.Commensurable (integerGroup K (Fin N))) (B : ℝ) :
    {γ : Γ | ‖(((realEmbedding K N).comp Γ.subtype) γ : PlacePoints K (Fin N))‖ ≤ B}.Finite := by
  have h₀ (B : ℝ) : {g : GLK K (Fin N) | g ∈ integerGroup K (Fin N) ∧
      ‖(realEmbedding K N g : PlacePoints K (Fin N))‖ ≤ B}.Finite := by
    refine Set.Finite.of_finite_image ((finite_integralEnd K B).subset ?_) Units.val_injective.injOn
    rintro _ ⟨g, ⟨hg, hB⟩, rfl⟩
    exact ⟨((Submonoid.mem_units_iff _ _).1 hg).1, fun w =>
      (norm_le_pi_norm (realEmbedding K N g : PlacePoints K (Fin N)) w).trans hB⟩
  obtain ⟨D, hD⟩ := CommensurableReduction.exists_finset_mul hΓ.2.relIndex_ne_zero
  refine Set.Finite.of_finite_image (((D.finite_toSet.biUnion fun d _ =>
    (h₀ (B * ‖(realEmbedding K N d⁻¹ : PlacePoints K (Fin N))‖)).image (· * d))).subset ?_)
    Subtype.val_injective.injOn
  rintro _ ⟨γ, hγ, rfl⟩
  obtain ⟨k, hk, d, hd, h⟩ := hD γ.1 γ.2
  refine Set.mem_iUnion₂.2 ⟨d, hd, k, ⟨hk, ?_⟩, h.symm⟩
  have h₁ : k = γ.1 * d⁻¹ := by rw [h, mul_inv_cancel_right]
  rw [h₁, map_mul]
  exact (norm_mul_le _ _).trans (mul_le_mul_of_nonneg_right hγ (norm_nonneg _))

end MathlibExt.GeneralLinear
