import MathlibExt.NumberFieldSiegelFinite
import MathlibExt.WeightedProductBound
import QOU.Transcendental.MathlibExt.MixedPlaces

/-!
# Siegel frames and Siegel sets, step 1 of 2: `exists_siegelFrame`

The overview is in `QOU.Transcendental.MathlibExt.SiegelFrames`.

Archimedean step: T3 `GeneralLinear.exists_siegelFrame`
-/

namespace MathlibExt.GeneralLinear

open NumberField NumberField.InfinitePlace NumberField.mixedEmbedding StarDot HermitianSquares
  SquareIntegrableForms GramCoordinates Module EquivariantDecomposition

variable {K : Type} [Field K] [NumberField K]

variable {N : ℕ}

variable (K N) in
/-- The elements of a Siegel set give Siegel frames. -/
theorem exists_siegelFrame (c : ℝ) : ∃ ρ t c' : ℝ, 0 < ρ ∧ 0 ≤ t ∧ 0 ≤ c' ∧
    ∀ (a : (PlacePoints K (Fin N))ˣ) (δ : GLK K (Fin N)),
      (a * realEmbedding K N δ)⁻¹ ∈ siegelSet K N c →
        SiegelFrame N ρ t c' (mixedFrame a (δ : (Fin N → K) →ₗ[K] Fin N → K)) := by
  let ρ₀ := max c 1
  have hρ₀ : 1 ≤ ρ₀ := le_max_right _ _
  have hb : 0 < (ρ₀ ^ 2) ^ finrank ℚ K := pow_pos (pow_pos (one_pos.trans_le hρ₀) _) _
  have hs : Function.Surjective (placeOf (K := K)) := fun w =>
    w.isReal_or_isComplex.elim (fun h => ⟨.inl ⟨w, h⟩, rfl⟩) fun h => ⟨.inr ⟨w, h⟩, rfl⟩
  have hp {x y : InfinitePlace K → ℝ} {b : ℝ} (hx : ∀ w, 0 ≤ x w) (h : ∀ w, x w ≤ b * y w) :
      ∏ w, x w ^ mult w ≤ b ^ finrank ℚ K * ∏ w, y w ^ mult w := by
    rw [← sum_mult_eq]
    exact prod_pow_le_mul _ _ (fun w _ => hx w) fun w _ => h w
  have hc (r : ℝ) : ∏ w : InfinitePlace K, r ^ mult w = r ^ finrank ℚ K := by
    rw [Finset.prod_pow_eq_pow_sum, sum_mult_eq]
  refine ⟨(ρ₀ ^ 2) ^ finrank ℚ K, (ρ₀ ^ 2) ^ finrank ℚ K, max (2 * c) 0, hb, hb.le,
    le_max_right _ _, fun a δ h => ?_⟩
  let v := mixedFrame a (δ : (Fin N → K) →ₗ[K] Fin N → K)
  have h₁ {k l : Fin N} (hkl : k ≤ l) (w w' : InfinitePlace K) :
      normAtPlace w (dot (gs v k) (gs v k)) ≤ ρ₀ ^ 2 * normAtPlace w' (dot (gs v l) (gs v l)) := by
    obtain ⟨w, rfl⟩ := hs w
    obtain ⟨w', rfl⟩ := hs w'
    rw [normAtPlace_dot_gs, normAtPlace_dot_gs, ← mul_pow]
    have h₂ := radii_le h (le_max_left _ _) hρ₀ w w' hkl
    rw [inv_inv] at h₂
    exact pow_le_pow_left₀ (radii_pos (a * realEmbedding K N δ) w k).le h₂ 2
  refine ⟨fun j hj => ⟨(gs_mixedFrame a δ hj).1, fun w => ⟨?_, ?_⟩⟩, fun j hj => ?_,
    fun j hj i hi w => ?_⟩
  · rw [mixedEmbedding.norm_apply, ← hc]
    exact hp (fun _ => normAtPlace_nonneg _ _) fun w' => h₁ (k := ⟨j, hj⟩) le_rfl w w'
  · rw [mixedEmbedding.norm_apply, ← hc (normAtPlace w _)]
    exact hp (fun _ => normAtPlace_nonneg _ _) fun w' => h₁ (k := ⟨j, hj⟩) le_rfl w' w
  · rw [mixedEmbedding.norm_apply, mixedEmbedding.norm_apply]
    exact hp (fun _ => normAtPlace_nonneg _ _) fun w => h₁ (k := ⟨j, by omega⟩)
      (l := ⟨j + 1, hj⟩) (Fin.mk_le_mk.2 j.le_succ) w w
  · obtain ⟨w, rfl⟩ := hs w
    refine (normAtPlace_coef_gs a δ ⟨i, hi.trans hj⟩ ⟨j, hj⟩ w).trans_le ?_
    have h₂ := norm_coord_le h w ⟨i, hi.trans hj⟩ ⟨j, hj⟩
    rw [inv_inv] at h₂
    exact h₂.trans (le_max_left _ _)

end MathlibExt.GeneralLinear
