import MathlibExt.LieCohomology.PlaceCount
import MathlibExt.LieCohomology.ProductPair
import QOU.Transcendental.MathlibExt.LieCohomologyComplexPlace
import QOU.Transcendental.MathlibExt.LieCohomologyRealPlace

/-!
# The product of the groups `GL_N` over the infinite places

Let `V v` be real and `W w` complex finite-dimensional inner product spaces, for `v` and `w` in two
finite sets: the real and the complex places. This file sets up the real Lie algebra

  `𝔤 = ∏_v 𝔤𝔩(V v) × ∏_w 𝔤𝔩(W w)`,

the product `𝔨` of the Lie algebras of the orthogonal and unitary groups, and the action of
`∏_v O(V v) × ∏_w U(W w)` by conjugation. It is a symmetric pair, and in degrees `n ≤ N`, for `N` at
most every dimension, its cohomology is counted by the power series

  `placesSeries = ∏_v ∏_i (1 + X^{4i+1}) · ∏_w ∏_i (1 + X^{2i+1})`.

Archimedean step: T3 isPair_places (the orthonormal bases of real inner product spaces and the
adjoint of complex ones). Everything else is algebra: `LieCohomology.hasCount_orthogonal`,
`LieCohomology.SemilinearInvolution.hasCount_end` and the product theorems.
-/

set_option autoImplicit false

namespace LieCohomology

universe u

variable {ι₁ ι₂ : Type} (V : ι₁ → Type u) (W : ι₂ → Type u)
variable [∀ v, NormedAddCommGroup (V v)] [∀ v, InnerProductSpace ℝ (V v)]
variable [∀ v, FiniteDimensional ℝ (V v)]
variable [∀ w, NormedAddCommGroup (W w)] [∀ w, InnerProductSpace ℂ (W w)]
variable [∀ w, FiniteDimensional ℂ (W w)] [∀ w, Module ℝ (W w)] [∀ w, IsScalarTower ℝ ℂ (W w)]

/-- The Lie algebra `∏_v 𝔤𝔩(V v) × ∏_w 𝔤𝔩(W w)`. -/
abbrev PlacesLie : Type u := (∀ v, Module.End ℝ (V v)) × ∀ w, Module.End ℂ (W w)

/-- The Lie algebra of the product of the orthogonal and unitary groups. -/
noncomputable def placesK : LieSubalgebra ℝ (PlacesLie V W) :=
  prodSubalgebra (piSubalgebra fun v => skewAdjointLieSubalgebra (bilinFormOfRealInner (F := V v)))
    (piSubalgebra fun w => skewAdjointEnd (W w))

/-- The self-adjoint part. -/
noncomputable def placesP : Submodule ℝ (PlacesLie V W) :=
  (piPart fun v => (bilinFormOfRealInner (F := V v)).selfAdjointSubmodule).prod
    (piPart fun w => (negAdjoint (W w)).antifixed isQuadratic_complex)

/-- The product of the orthogonal and unitary groups. -/
abbrev PlacesGroup : Type u := (∀ v, orthogonalGroup (bilinFormOfRealInner (F := V v))) ×
  ∀ w, unitary (Module.End ℂ (W w))

/-- The action of the product of the orthogonal and unitary groups by conjugation. -/
noncomputable def placesConj : PlacesGroup V W → PlacesLie V W →ₗ⁅ℝ⁆ PlacesLie V W :=
  prodSymm (piSymm fun v => orthogonalConj (bilinFormOfRealInner (F := V v)))
    (piSymm fun w => unitaryConj (W w))

variable [Fintype ι₁] [Fintype ι₂] [DecidableEq ι₁] [DecidableEq ι₂]

/-- **The pair of the infinite places, with its count.** -/
theorem isPair_places {N : ℕ} (hV : ∀ v, N ≤ Module.finrank ℝ (V v))
    (hW : ∀ w, N ≤ Module.finrank ℂ (W w)) :
    IsPair (placesK V W) (placesP V W) (placesConj V W) ∧
      HasCount ℂ (pairDer (placesK V W) (placesP V W)) (pairSubst (placesConj V W) (placesP V W)) N
        (placesSeries (Fintype.card ι₁) (Fintype.card ι₂) N) := by
  have h2 : IsUnit (2 : ℝ) := isUnit_iff_ne_zero.mpr two_ne_zero
  have hB : ∀ v, IsOrthonormalBasis (bilinFormOfRealInner (F := V v))
      (stdOrthonormalBasis ℝ (V v)).toBasis := fun v i j => by
    rw [OrthonormalBasis.coe_toBasis, bilinFormOfRealInner_apply_apply]
    exact orthonormal_iff_ite.mp (stdOrthonormalBasis ℝ (V v)).orthonormal i j
  have hσ : ∀ w (g : unitary (Module.End ℂ (W w))) X,
      unitaryConj (W w) g ((negAdjoint (W w)).toAddMonoidHom X) =
        (negAdjoint (W w)).toAddMonoidHom (unitaryConj (W w) g X) := fun w g X => by
    change star (g : Module.End ℂ (W w)) * (-star X) * g =
      -star (star (g : Module.End ℂ (W w)) * X * g)
    simp only [star_mul, star_star, mul_neg, neg_mul, mul_assoc]
  have h₁ := fun v => isPair_orthogonal (hB v) h2
  have h₂ := fun w => (negAdjoint (W w)).isPair isQuadratic_complex (unitaryConj (W w)) (hσ w)
    ⟨1, fun X => by
      change star (1 : Module.End ℂ (W w)) * X * 1 = X
      rw [star_one, one_mul, mul_one]⟩
  refine ⟨(IsPair.pi h₁).prod (IsPair.pi h₂), ?_⟩
  have c₁ := hasCount_pi (S := ℂ) (N := N) (fun v => hasCount_orthogonal ℂ (hB v) h2
    ((hV v).trans_eq (Fintype.card_fin _).symm)) fun v => (h₁ v).exists_id
  have c₂ := hasCount_pi (N := N) (fun w => (negAdjoint (W w)).hasCount_end isQuadratic_complex
    (Module.finBasis ℂ (W w)) (unitaryConj (W w)) (hσ w)
    (fun g => ⟨⟨star (g : Module.End ℂ (W w)), g, unitary.coe_star_mul_self g,
      unitary.coe_mul_star_self g⟩, fun _ => rfl⟩)
    ((hW w).trans_eq (Fintype.card_fin _).symm)) fun w => (h₂ w).exists_id
  rw [Finset.prod_const, Finset.card_univ] at c₁ c₂
  exact hasCount_prod c₁ c₂ (IsPair.pi h₁).exists_id (IsPair.pi h₂).exists_id

end LieCohomology
