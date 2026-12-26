import QOU.Transcendental.MathlibExt.RealPointsCohomology
import QOU.Transcendental.MathlibExt.CommensurableFinite
import QOU.Transcendental.MathlibExt.NumberFieldReductionTheory

/-!
# The cohomology of arithmetic groups in the stable range, step 1 of 5: `conj_realEmbedding`

The overview is in `QOU.Transcendental.MathlibExt.StableCohomology`.

Archimedean step: T3 `GeneralLinear.conj_realEmbedding`
-/

namespace MathlibExt.GeneralLinear

open HermitianSquares NumberField Module

variable {K : Type} [Field K] [NumberField K]
  (E : Type) [NormedAddCommGroup E] [InnerProductSpace ℝ E] [CompleteSpace E]

section Classes

variable {N : ℕ} {Γ Γ' : Subgroup (GLK K (Fin N))}
  (hΓ : Γ.Commensurable (integerGroup K (Fin N)))
  (hΓ' : Γ'.Commensurable (integerGroup K (Fin N)))

/-- The class of a basic alternating form in the cohomology of a group commensurable with
`GL_N(𝓞)`. -/
noncomputable def basicClass (q : ℕ) :
    basicForms (fun w : Places K => PlaceField w) (Fin N) E q →ₗ[ℝ]
      groupCohomology (Rep.trivial ℝ Γ E) (q + 1) :=
  basicFormsMap ((realEmbedding K N).comp Γ.subtype) (finite_norm_realEmbedding_le hΓ) q

omit [NumberField K] in
theorem conj_realEmbedding {α : Γ' →* Γ} {g : GLK K (Fin N)}
    (h : ∀ γ, g * (α γ : GLK K (Fin N)) = γ * g) (γ : Γ') :
    realEmbedding K N g * (realEmbedding K N).comp Γ.subtype (α γ) =
      (realEmbedding K N).comp Γ'.subtype γ * realEmbedding K N g :=
  (map_mul _ _ _).symm.trans ((congrArg _ (h γ)).trans (map_mul _ _ _))

end Classes

end MathlibExt.GeneralLinear
