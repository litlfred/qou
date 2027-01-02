import QOU.Transcendental.MathlibExt.InvariantClass
import QOU.Transcendental.MathlibExt.PositiveDefiniteCone
import QOU.Transcendental.MathlibExt.ProperlyDiscontinuousCone

/-!
# The cohomology of a discrete group of units through forms on the cone

Let `A` be a finite-dimensional real algebra with involution whose norm satisfies
`‖a* a‖ = ‖a‖²`, and suppose that the cone of the elements `g g*` is star-shaped.  This holds for
a product of algebras `End(V)`, with `V` a finite-dimensional real or complex inner product
space.  Let `f : Γ → Aˣ` be a homomorphism such that only finitely many `γ` have `‖f(γ)‖ ≤ R`,
for each real `R`.

Then `H^n(Γ; F)` is the cohomology of the `Γ`-invariant `F`-valued forms on the cone, for each
finite-dimensional representation `F` of `Aˣ`, and more generally for a Banach space `F` with a
representation of `Γ` by continuous linear maps.  The alternating `n`-forms on the self-adjoint
elements that are fixed by the unitary group map to `H^n(Γ; F)`, for `F` with the trivial action.

An example is `Γ = GL_N(𝒪)`, with `𝒪` the ring of integers of a number field, and `A` the product
of the matrix algebras at the archimedean places.

* `HermitianSquares.cutoff`: a cutoff function for `Γ` on the cone.
* `HermitianSquares.coneIso`: the comparison with invariant forms on the cone.
* `HermitianSquares.unitaryInvariantsMap`: the map from fixed alternating forms to `H^n(Γ; F)`.
* `HermitianSquares.unitaryInvariantsMap_eq_zero_iff`: its kernel.
* `HermitianSquares.unitaryInvariantsPairing`: the same map with values in the `F`-valued
  functionals on `H_n(Γ; ℝ)`.

Archimedean step: T3 `HermitianSquares.unitaryInvariantsMap_eq_zero_iff`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace CategoryTheory SmoothForms

variable {Γ A : Type} [Group Γ] [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [CStarRing A] [FiniteDimensional ℝ A] [CompleteSpace A]
  {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]
  (f : Γ →* Aˣ) (hf : ∀ R : ℝ, {γ : Γ | ‖(f γ : A)‖ ≤ R}.Finite)

/-- A cutoff function for a discrete group of units acting on the cone. -/
noncomputable def cutoff : Cutoff ((action A).comap f) :=
  (isProperlyDiscontinuous f hf).nonempty_cutoff.some

variable (hA : StarConvex ℝ 1 (squares A))

/-- The cohomology of a discrete group of units is the cohomology of the invariant forms on the
cone. -/
noncomputable def coneIso (σ : Γ →* (F →L[ℝ] F)) (n : ℕ) :
    (((action A).comap f).invariantFormsComplex σ).homology n ≅ groupCohomology (coeffRep σ) n :=
  (cutoff f hf).invariantFormsIso σ ⟨1, one_mem_squares⟩ hA n

/-- The map from the alternating forms on the self-adjoint elements that are fixed by the unitary
group to the cohomology of a discrete group of units. -/
noncomputable def unitaryInvariantsMap (n : ℕ) :
    (action A).isotropyInvariants (1 : Aˣ →* (F →L[ℝ] F)) n 1 →ₗ[ℝ]
      groupCohomology (coeffRep ((1 : Aˣ →* (F →L[ℝ] F)).comp f)) n :=
  (coneIso f hf hA ((1 : Aˣ →* (F →L[ℝ] F)).comp f) n).toLinearEquiv.toLinearMap ∘ₗ
    (action A).invariantClass 1 f (fun _ => d_eq_zero_of_invariant) ∘ₗ
      (invariantForms n).symm.toLinearMap

/-- A fixed alternating form of positive degree maps to zero in the cohomology of `Γ` if and only
if the invariant form with this value at `1` is the derivative of a `Γ`-invariant form. -/
theorem unitaryInvariantsMap_eq_zero_iff (n : ℕ)
    (α : (action A).isotropyInvariants (1 : Aˣ →* (F →L[ℝ] F)) (n + 1) 1) :
    unitaryInvariantsMap f hf hA (n + 1) α = 0 ↔
      ∃ ζ ∈ (((action A).comap f).formsρ ((1 : Aˣ →* (F →L[ℝ] F)).comp f) n).invariants,
        d ζ = ((invariantForms (n + 1)).symm α).1 :=
  (LinearEquiv.map_eq_zero_iff
    (coneIso f hf hA ((1 : Aˣ →* (F →L[ℝ] F)).comp f) (n + 1)).toLinearEquiv).trans
    ((action A).invariantClass_eq_zero_iff 1 f (fun _ => d_eq_zero_of_invariant) _)

/-- The representation underlying the trivial homomorphism is the trivial representation. -/
noncomputable def coeffRepOneIso :
    coeffRep ((1 : Aˣ →* (F →L[ℝ] F)).comp f) ≅ Rep.trivial ℝ Γ F :=
  Rep.mkIso { LinearEquiv.refl ℝ F with isIntertwining' := fun _ => rfl }

/-- The map from the alternating forms fixed by the unitary group to the `F`-valued functionals
on the homology of `Γ` with real coefficients. -/
noncomputable def unitaryInvariantsPairing (n : ℕ) :
    (action A).isotropyInvariants (1 : Aˣ →* (F →L[ℝ] F)) n 1 →ₗ[ℝ]
      (groupHomology (Rep.trivial ℝ Γ ℝ) n →ₗ[ℝ] F) :=
  haveI := Module.injective_of_isSemisimpleRing ℝ F
  (((groupCohomology.functor ℝ Γ n).mapIso (coeffRepOneIso (F := F) f)).toLinearEquiv.trans
    (groupCohomology.trivialEquiv Γ F n)).toLinearMap ∘ₗ unitaryInvariantsMap f hf hA n

end MathlibExt.HermitianSquares
