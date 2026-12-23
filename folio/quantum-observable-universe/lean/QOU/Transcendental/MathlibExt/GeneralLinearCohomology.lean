import Mathlib.NumberTheory.NumberField.InfinitePlace.Basic
import QOU.Transcendental.MathlibExt.GeneralLinearCohomology.StarConvexSquares

/-!
# The cohomology of `GL_n(𝒪)` through invariant forms

Let `R` be a commutative ring with finitely many ring homomorphisms `φᵢ : R → 𝕜ᵢ`, where `𝕜ᵢ` is
`ℝ` or `ℂ`, such that only finitely many `x ∈ R` satisfy `|φᵢ(x)| ≤ B` for all `i`, for each
real `B`.  The ring of integers of a number field, with its archimedean places, is an example.
Then `GL_n(R)` acts on the product `X` of the cones of positive definite operators on `𝕜ᵢⁿ`, and
its cohomology is the cohomology of the `GL_n(R)`-invariant forms on `X`.  The alternating forms on
the tangent space of `X` at `1` that are fixed by the product of the unitary groups map to it.

No statement is made here about the kernel or the image of this map.

* `GeneralLinear.RealPoints`: the algebra `∏ End(𝕜ᵢⁿ)`.
* `GeneralLinear.formsIso`: cohomology through invariant forms.
* `GeneralLinear.invariantsMap`: the map from fixed alternating forms.
* `GeneralLinear.finite_placeMap_le`: the hypothesis holds for a ring of integers.
* `GeneralLinear.integersInvariantsMap`: the map for a ring of integers.

Archimedean step: T1 `GeneralLinear.finite_placeMap_le`
-/

namespace MathlibExt.GeneralLinear

open HermitianSquares SmoothForms DiscreteLinearGroup

variable {ι : Type} [Fintype ι] (𝕜 : ι → Type) [∀ i, RCLike (𝕜 i)] (κ : Type) [Fintype κ]

/-- The algebra `∏ End(𝕜ᵢⁿ)` over `ℝ`. -/
abbrev RealPoints : Type := ∀ i, EndAlgebra (𝕜 i) κ

instance : StarModule ℝ (RealPoints 𝕜 κ) :=
  Pi.instStarModuleForall (f := fun i => EndAlgebra (𝕜 i) κ) (R := ℝ)

variable {𝕜 κ} {R : Type} [CommRing R] [DecidableEq κ] (φ : ∀ i, R →+* 𝕜 i)
  (hφ : ∀ B : ℝ, {x : R | ∀ i, ‖φ i x‖ ≤ B}.Finite)
  {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]

/-- The map from `GL_n(R)` to its real points. -/
noncomputable def toRealPoints : ((κ → R) →ₗ[R] κ → R)ˣ →* (RealPoints 𝕜 κ)ˣ := baseChange φ

/-- The cohomology of `GL_n(R)` is the cohomology of the invariant forms on the product of the
cones of positive definite operators. -/
noncomputable def formsIso (σ : ((κ → R) →ₗ[R] κ → R)ˣ →* (F →L[ℝ] F)) (n : ℕ) :
    (((action (RealPoints 𝕜 κ)).comap (toRealPoints φ)).invariantFormsComplex σ).homology n ≅
      groupCohomology (coeffRep σ) n :=
  coneIso (toRealPoints φ) (finite_norm_baseChange_le φ hφ)
    (starConvex_squares_pi fun i => starConvex_squares (𝕜 i) κ) σ n

/-- The alternating forms fixed by the unitary groups map to the functionals on the homology of
`GL_n(R)`. -/
noncomputable def invariantsMap (n : ℕ) :
    unitaryInvariants (RealPoints 𝕜 κ) F n →ₗ[ℝ]
      (groupHomology (Rep.trivial ℝ ((κ → R) →ₗ[R] κ → R)ˣ ℝ) n →ₗ[ℝ] F) :=
  unitaryInvariantsPairing (toRealPoints φ) (finite_norm_baseChange_le φ hφ)
    (starConvex_squares_pi fun i => starConvex_squares (𝕜 i) κ) n ∘ₗ
      unitaryInvariantsEquiv.symm.toLinearMap

section NumberField

open NumberField

variable (K : Type) [Field K] [NumberField K]

/-- The archimedean places of `K`: the real ones and the complex ones. -/
abbrev Places : Type := {w : InfinitePlace K // w.IsReal} ⊕ {w : InfinitePlace K // w.IsComplex}

noncomputable instance : Fintype (Places K) := Fintype.ofFinite _

/-- `ℝ` on the first summand and `ℂ` on the second. -/
def PlaceField {α β : Type} : α ⊕ β → Type
  | .inl _ => ℝ
  | .inr _ => ℂ

set_option synthInstance.checkSynthOrder false in
noncomputable instance instRCLikePlaceField {α β : Type} (w : α ⊕ β) : RCLike (PlaceField w) :=
  match w with
  | .inl _ => inferInstanceAs (RCLike ℝ)
  | .inr _ => inferInstanceAs (RCLike ℂ)

/-- The embedding of the ring of integers at an archimedean place. -/
noncomputable def placeMap : ∀ w : Places K, 𝓞 K →+* PlaceField w
  | .inl w => (w.1.embedding_of_isReal w.2).comp (algebraMap (𝓞 K) K)
  | .inr w => w.1.embedding.comp (algebraMap (𝓞 K) K)

/-- Bounded subsets of a ring of integers are finite. -/
theorem finite_placeMap_le (B : ℝ) : {x : 𝓞 K | ∀ w, ‖placeMap K w x‖ ≤ B}.Finite := by
  refine Set.Finite.of_finite_image ((Embeddings.finite_of_norm_le K ℂ B).subset ?_)
    RingOfIntegers.coe_injective.injOn
  rintro _ ⟨x, hx, rfl⟩
  refine ⟨x.2, fun φ => ?_⟩
  rw [← InfinitePlace.apply φ (x : K)]
  rcases (InfinitePlace.mk φ).isReal_or_isComplex with h | h
  · exact (InfinitePlace.norm_embedding_of_isReal h (x : K)).symm.trans_le (hx (.inl ⟨_, h⟩))
  · exact ((InfinitePlace.mk φ).norm_embedding_eq (x : K)).symm.trans_le (hx (.inr ⟨_, h⟩))

/-- The case of `GL_n` of the ring of integers of a number field. -/
noncomputable def integersInvariantsMap (n : ℕ) :
    unitaryInvariants (RealPoints (fun w : Places K => PlaceField w) κ) F n →ₗ[ℝ]
      (groupHomology (Rep.trivial ℝ ((κ → 𝓞 K) →ₗ[𝓞 K] κ → 𝓞 K)ˣ ℝ) n →ₗ[ℝ] F) :=
  invariantsMap (placeMap K) (finite_placeMap_le K) n

end NumberField

end MathlibExt.GeneralLinear
