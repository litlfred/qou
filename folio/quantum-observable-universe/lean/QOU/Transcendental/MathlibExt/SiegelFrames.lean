import QOU.Transcendental.MathlibExt.SiegelFrames.ExistsSiegelFrame

/-!
# Siegel frames and Siegel sets

The frames of `E^N`, for the mixed space `E` of a number field, that are Siegel in the sense of
reduction theory are, up to the constants, the frames that belong to the Siegel sets of the product
of the groups at the archimedean places.

* `GeneralLinear.exists_isSiegel`: a Siegel frame belongs to an element of a Siegel set.
* `GeneralLinear.exists_siegelFrame`: the converse.

Archimedean step: T1 `GeneralLinear.exists_isSiegel`
-/

namespace MathlibExt.GeneralLinear

open NumberField NumberField.InfinitePlace NumberField.mixedEmbedding StarDot HermitianSquares
  SquareIntegrableForms GramCoordinates Module EquivariantDecomposition

variable {K : Type} [Field K] [NumberField K]

variable {N : ℕ}

variable (N) in
/-- **Siegel frames belong to the elements of a Siegel set.** -/
theorem exists_isSiegel {ρ t c : ℝ} (hρ : 0 < ρ) : ∃ c' : ℝ,
    ∀ (a : (PlacePoints K (Fin N))ˣ) (δ : GLK K (Fin N)),
      SiegelFrame N ρ t c (mixedFrame a (δ : (Fin N → K) →ₗ[K] Fin N → K)) →
        (a * realEmbedding K N δ)⁻¹ ∈ siegelSet K N c' := by
  let M := ρ * (max t 1 ^ N * ρ)
  refine ⟨max (max c 1) M, fun a δ h => ?_⟩
  let v := mixedFrame a (δ : (Fin N → K) →ₗ[K] Fin N → K)
  have h₁ {k l : Fin N} (hkl : k ≤ l) (w w' : Places K) :
      radii (↑(a * realEmbedding K N δ) : PlacePoints K (Fin N)) w k ^ 2 ≤
        max 1 M * radii (↑(a * realEmbedding K N δ) : PlacePoints K (Fin N)) w' l ^ 2 := by
    rw [← normAtPlace_dot_gs, ← normAtPlace_dot_gs]
    have h₂ := ((h.1 k k.2).2 (placeOf w)).1
    have h₃ := h.norm_le (Fin.le_def.1 hkl) l.2
    have h₄ := ((h.1 l l.2).2 (placeOf w')).2
    have hd : finrank ℚ K ≠ 0 := finrank_pos.ne'
    have h₅ : (0 : ℝ) ≤ max 1 M := zero_le_one.trans (le_max_left _ _)
    refine (pow_le_pow_iff_left₀ (normAtPlace_nonneg _ _)
      (mul_nonneg h₅ (normAtPlace_nonneg _ _)) hd).1 ?_
    have hT : (0 : ℝ) ≤ max t 1 ^ N := pow_nonneg (zero_le_one.trans (le_max_right _ _)) _
    refine h₂.trans ((mul_le_mul_of_nonneg_left (h₃.trans (mul_le_mul_of_nonneg_left h₄ hT))
      hρ.le).trans ?_)
    rw [mul_pow, ← mul_assoc, ← mul_assoc]
    refine mul_le_mul_of_nonneg_right ?_ (pow_nonneg (normAtPlace_nonneg _ _) _)
    rw [mul_assoc]
    exact (le_max_right _ _).trans (le_self_pow₀ (le_max_left _ _) hd)
  have h₂ (w : Places K) (k l : Fin N) :
      ‖coord (stdVec (PlaceField w) N) (normSq (unitAt (a * realEmbedding K N δ) w)) k l‖ ≤
        max c 1 := by
    rw [← normAtPlace_coef_gs]
    rcases lt_trichotomy k l with hkl | rfl | hkl
    · exact (h.2.2 l l.2 k hkl _).trans (le_max_left _ _)
    · rw [coef_gs_v_self v fun m hm => (h.1 m (by omega)).1, map_one]
      exact le_max_right _ _
    · rw [coef_gs_v_of_lt v (fun m hm => (h.1 m (hm.trans k.2)).1) hkl, map_zero]
      exact zero_le_one.trans (le_max_right _ _)
  have h₃ (w : Places K) (k l : Fin N) : ‖coordAt (place (fun w : Places K => PlaceField w) N w) k l
      (pt (a * realEmbedding K N δ)⁻¹ : PlacePoints K (Fin N))‖ ≤ max (max c 1) M := by
    rw [coordAt, place_inverse_pt, inv_inv]
    exact (h₂ w k l).trans (le_max_left _ _)
  rintro (⟨w, k, l, _ | _⟩ | ⟨w, w', ⟨⟨k, l⟩, hkl⟩⟩)
  · exact (RCLike.abs_im_le_norm _).trans (h₃ w k l)
  · exact (RCLike.abs_re_le_norm _).trans (h₃ w k l)
  · change |lenAt (place (fun w : Places K => PlaceField w) N w) k _ /
      lenAt (place (fun w : Places K => PlaceField w) N w') l _| ≤ _
    have h₄ := pow_pos (radii_pos (a * realEmbedding K N δ) w' l) 2
    rw [lenAt_pt, lenAt_pt, inv_inv, abs_of_nonneg (div_nonneg (sq_nonneg _) (sq_nonneg _)),
      div_le_iff₀ h₄]
    refine (h₁ hkl w w').trans (mul_le_mul_of_nonneg_right ?_ h₄.le)
    exact max_le_max (le_max_right _ _) le_rfl

end MathlibExt.GeneralLinear
