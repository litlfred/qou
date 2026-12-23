import QOU.Transcendental.MathlibExt.StableCohomology.ConjRealEmbedding

/-!
# The cohomology of arithmetic groups in the stable range, step 2 of 5: `restrict_basicClass`

The overview is in `QOU.Transcendental.MathlibExt.StableCohomology`.

Archimedean step: T3 `GeneralLinear.restrict_basicClass`
-/

namespace MathlibExt.GeneralLinear

open HermitianSquares NumberField Module

variable {K : Type} [Field K] [NumberField K]
  (E : Type) [NormedAddCommGroup E] [InnerProductSpace ℝ E] [CompleteSpace E]

section Classes

variable {N : ℕ} {Γ Γ' : Subgroup (GLK K (Fin N))}
  (hΓ : Γ.Commensurable (integerGroup K (Fin N)))
  (hΓ' : Γ'.Commensurable (integerGroup K (Fin N)))

include hΓ hΓ' in
/-- The classes of the basic forms are natural, in all degrees. -/
theorem restrict_basicClass {α : Γ' →* Γ} {g : GLK K (Fin N)}
    (h : ∀ γ, g * (α γ : GLK K (Fin N)) = γ * g)
    {q : ℕ} (β : basicForms (fun w : Places K => PlaceField w) (Fin N) E q) :
    groupCohomology.restrict ℝ α E (q + 1) (basicClass E hΓ q β) = basicClass E hΓ' q β :=
  map_basicFormsMap _ (finite_norm_realEmbedding_le hΓ) _ (finite_norm_realEmbedding_le hΓ')
    (conj_realEmbedding h) q β

end Classes

end MathlibExt.GeneralLinear
