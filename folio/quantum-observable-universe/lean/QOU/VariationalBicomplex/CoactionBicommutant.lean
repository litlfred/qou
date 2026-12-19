import Mathlib.LinearAlgebra.TensorProduct.Associator
import QOU.VariationalBicomplex.WeylAveraging

/-!
# The bicommutant premise from the frame coaction

`h2_vanishes_of_weyl` needs `hbicomm`: every `G`-equivariant endomorphism of
`End(L)` commutes with the adjoint action of each `x : L`. This file reduces it
to two statements about the frame coaction `δ : End(L) → A ⊗ End(L)`:

* (infinitesimal action) each `ad x` acts as a functional `φ x : A → R` on the
  aether, `ad x = (φ x ⊗ id) ∘ δ`. For a coordinate Hopf algebra this is the
  definition of the Lie algebra as tangent vectors at the counit;
* (equivariance) every `G`-equivariant endomorphism is a comodule map,
  `δ ∘ T = (id ⊗ T) ∘ δ`. For a coordinate algebra `O(G)` this is the standard
  identification of rational `G`-modules with `O(G)`-comodules (cited, not
  formalised here).

The key step is that a comodule map commutes with the action of every functional
(`comodule_map_comm_actBy`), the linear-algebra form of `avg_natural`. Neither
premise uses an order or a value of `q`.

Every proof is complete and uses no axiom beyond Mathlib's.
-/

namespace QOU.VariationalBicomplex

open TensorProduct

variable {R A M : Type*} [CommRing R] [AddCommGroup A] [Module R A] [AddCommGroup M] [Module R M]

/-- The action of a functional `φ` on a comodule: `m ↦ (φ ⊗ id)(δ m)`. -/
noncomputable def actBy (δ : M →ₗ[R] A ⊗[R] M) (φ : A →ₗ[R] R) : M →ₗ[R] M :=
  (TensorProduct.lid R M) ∘ₗ (LinearMap.rTensor M φ) ∘ₗ δ

/-- **A comodule map commutes with the action of every functional.** -/
theorem comodule_map_comm_actBy (δ : M →ₗ[R] A ⊗[R] M) (φ : A →ₗ[R] R) (T : M →ₗ[R] M)
    (hT : δ ∘ₗ T = (LinearMap.lTensor A T) ∘ₗ δ) :
    T ∘ₗ actBy δ φ = actBy δ φ ∘ₗ T := by
  have h1 : T ∘ₗ (TensorProduct.lid R M) = (TensorProduct.lid R M) ∘ₗ LinearMap.lTensor R T := by
    apply TensorProduct.ext'; intro r m; simp
  have h2 : LinearMap.lTensor R T ∘ₗ LinearMap.rTensor M φ =
      LinearMap.rTensor M φ ∘ₗ LinearMap.lTensor A T := by
    ext a; simp
  simp only [actBy, ← LinearMap.comp_assoc, h1]
  rw [LinearMap.comp_assoc _ (LinearMap.lTensor R T), h2, LinearMap.comp_assoc, LinearMap.comp_assoc,
    ← hT]
  simp only [LinearMap.comp_assoc]

section Bicomm

variable {R L A G : Type*} [CommRing R] [LieRing L] [LieAlgebra R L]
  [AddCommGroup A] [Module R A] [Group G]

/-- **`hbicomm` from the frame coaction.** -/
theorem hbicomm_of_coaction (ρ : G →* Module.End R (L →ₗ[R] L))
    (δ : (L →ₗ[R] L) →ₗ[R] A ⊗[R] (L →ₗ[R] L)) (φ : L → A →ₗ[R] R)
    (hinf : ∀ x w, adActLin x w = actBy δ (φ x) w)
    (hcomod : ∀ T : Module.End R (L →ₗ[R] L), (∀ g, ρ g * T = T * ρ g) →
      δ ∘ₗ T = (LinearMap.lTensor A T) ∘ₗ δ) :
    ∀ T : Module.End R (L →ₗ[R] L), (∀ g, ρ g * T = T * ρ g) →
      ∀ x w, T (adActLin x w) = adActLin x (T w) := by
  intro T hT x w
  rw [hinf, hinf]
  exact LinearMap.congr_fun (comodule_map_comm_actBy δ (φ x) T (hcomod T hT)) w

/-- **`H² = 0` from Weyl's averaging and the frame coaction.** The `hbicomm`
premise of `h2_vanishes_of_weyl` is replaced by the infinitesimal-action and
equivariance premises. -/
theorem h2_vanishes_of_weyl_coaction (B : L → L → R) (hB : IsBilinear B)
    (Binv : (L → R) → L) (hleft' : ∀ x, Binv (B x) = x)
    (hright : ∀ f, IsLinearFunctional f → B (Binv f) = f)
    (hinv : IsAdInvariant B) (hsym : ∀ x y, B x y = B y x)
    (hobs : AdObservable L)
    (ρ : G →* Module.End R (L →ₗ[R] L))
    (I : (G → Module.End R (L →ₗ[R] L)) → Module.End R (L →ₗ[R] L))
    (p₀ : Module.End R (L →ₗ[R] L))
    (hnorm : ∀ f, I (fun _ => f) = f)
    (hleft : ∀ F h, I (fun g => F (h * g)) = I F)
    (hcomp : ∀ a b F, I (fun g => a * F g * b) = a * I F * b)
    (hstab : ∀ g, p₀ * ρ g * p₀ = ρ g * p₀)
    (hrange : ∀ w, IsInnerDerivation (p₀ w))
    (hfix : ∀ w : L →ₗ[R] L, IsInnerDerivation w → p₀ w = w)
    (δ : (L →ₗ[R] L) →ₗ[R] A ⊗[R] (L →ₗ[R] L)) (φ : L → A →ₗ[R] R)
    (hinf : ∀ x w, adActLin x w = actBy δ (φ x) w)
    (hcomod : ∀ T : Module.End R (L →ₗ[R] L), (∀ g, ρ g * T = T * ρ g) →
      δ ∘ₗ T = (LinearMap.lTensor A T) ∘ₗ δ) :
    ∀ ω : L → L → R, IsBilinear ω → IsAltCocycle2 ω → IsCoboundary2 ω :=
  h2_vanishes_of_weyl ρ I p₀ B hB Binv hleft' hright hinv hsym hobs hnorm hleft hcomp hstab hrange hfix
    (hbicomm_of_coaction ρ δ φ hinf hcomod)

end Bicomm

end QOU.VariationalBicomplex
