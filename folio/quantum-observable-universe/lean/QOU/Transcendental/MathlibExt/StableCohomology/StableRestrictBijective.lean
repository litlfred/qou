import QOU.Transcendental.MathlibExt.StableCohomology.StableClassesBijective

/-!
# The cohomology of arithmetic groups in the stable range, step 4 of 5: `stable_restrict_bijective`

The overview is in `QOU.Transcendental.MathlibExt.StableCohomology`.

Archimedean step: T3 `GeneralLinear.stable_restrict_bijective`
-/

namespace MathlibExt.GeneralLinear

open HermitianSquares NumberField Module

variable {K : Type} [Field K] [NumberField K]
  (E : Type) [NormedAddCommGroup E] [InnerProductSpace ℝ E] [CompleteSpace E]

variable {n : ℕ} {Γ Γ' : Subgroup (GLK K (Fin (n + 1)))}
  (hΓ : Γ.Commensurable (integerGroup K (Fin (n + 1))))
  (hΓ' : Γ'.Commensurable (integerGroup K (Fin (n + 1)))) {q : ℕ}
variable (hq : 16 * (q + 1) < n * finrank ℚ K)
  (hn : ∀ w : Places K, 4 * (q + 1) <
    if finrank ℝ (PlaceField w) = 1 then n + 3 else 2 * (n + 1))

include hΓ hΓ' hq hn in
/-- **Conjugations induce isomorphisms in the stable range.** -/
theorem stable_restrict_bijective {α : Γ' →* Γ} {g : GLK K (Fin (n + 1))}
    (h : ∀ γ, g * (α γ : GLK K (Fin (n + 1))) = γ * g) :
    Function.Bijective (groupCohomology.restrict ℝ α E (q + 1)) :=
  restrict_bijective _ (finite_norm_realEmbedding_le hΓ) _ (finite_norm_realEmbedding_le hΓ')
    (conj_realEmbedding h) (stable_comparison hΓ hq hn) (stable_comparison hΓ' hq hn)

end MathlibExt.GeneralLinear
