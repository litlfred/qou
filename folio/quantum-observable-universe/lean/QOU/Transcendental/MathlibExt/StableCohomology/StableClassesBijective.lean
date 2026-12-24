import QOU.Transcendental.MathlibExt.StableCohomology.RestrictBasicClass

/-!
# The cohomology of arithmetic groups in the stable range, step 3 of 5: `stable_classes_bijective`

The overview is in `QOU.Transcendental.MathlibExt.StableCohomology`.

Archimedean step: T3 `GeneralLinear.stable_classes_bijective`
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

include hq hn in
/-- **The basic forms give the cohomology of an arithmetic group in the stable range.** -/
theorem stable_classes_bijective : Function.Bijective (basicClass E hΓ q) :=
  basicFormsMap_bijective _ (finite_norm_realEmbedding_le hΓ)
    (stable_comparison hΓ hq hn)

end MathlibExt.GeneralLinear
