import QOU.Core.QIntegralTransforms
import Mathlib.Algebra.MonoidAlgebra.Basic

/-!
# QOU.Core.LaplaceGroupAlgebraModel — a no-go for `CategoricalLaplace` and a group-algebra model

Two results about the categorical Laplace transform.

1. **No-go.** `CategoricalLaplace.monoidal_mul` quantifies the convolution
   `q_conv` over *every* binary operation on `A → A`.  Choosing the constant
   operation `fun _ _ => id` and the unit law `monoidal_unit` forces
   `transform f s = id` for every `f` and `s`: every inhabitant of the
   structure is the trivial transform (`CategoricalLaplace.transform_eq_id`).

2. **Model.** The honest statement lives on the group algebra `R[G]`
   (`MonoidAlgebra R G`), whose product is the convolution dual to the
   group-like coproduct `Δ g = g ⊗ g`.  A character `χ : G →* R` induces the
   algebra map `MonoidAlgebra.lift R G R χ`, which is multiplicative for
   convolution and unital ("the Laplace transform is monoidal"), and an
   algebra map `R[G] → R` is determined by its values on group elements
   ("the mate of `Δ` is unique").  Composing a character with a ring
   homomorphism `φ : R →+* S` (a Wick rotation) gives a character into `S`
   whose induced map is again multiplicative.

Everything is ring-level: no field, no division.
-/

namespace QOU

namespace CategoricalLaplace

/-- **No-go.** Every inhabitant of `CategoricalLaplace` has the trivial
    transform: instantiating `monoidal_mul` at `g := id` and the constant
    convolution `fun _ _ => id`, and rewriting with `monoidal_unit`, gives
    `id = transform f s`. -/
theorem transform_eq_id {A : Type*} (L : CategoricalLaplace A)
    (f : A → A) (s : Archimedean.R_q) : L.transform f s = id := by
  have h := L.monoidal_mul f id s (fun _ _ => id)
  simp only [L.monoidal_unit] at h
  funext x
  exact (congrFun h x).symm

end CategoricalLaplace

namespace LaplaceGroupAlgebraModel

open MonoidAlgebra

variable {R : Type*} [CommSemiring R] {G : Type*} [CommMonoid G]

/-- The Laplace transform attached to a character `χ : G →* R`: the algebra
    map `R[G] → R` sending the basis element `g` to `χ g`. -/
noncomputable def laplace (χ : G →* R) : MonoidAlgebra R G →ₐ[R] R :=
  MonoidAlgebra.lift R G R χ

/-- On a group element the transform is the character. -/
theorem laplace_single (χ : G →* R) (g : G) (r : R) :
    laplace χ (MonoidAlgebra.single g r) = r * χ g := by
  simp [laplace, MonoidAlgebra.lift_single, smul_eq_mul]

/-- **Monoidal.** The transform takes convolution to the product:
    `L[f ∗ g] = L[f] · L[g]`. -/
theorem laplace_mul (χ : G →* R) (f g : MonoidAlgebra R G) :
    laplace χ (f * g) = laplace χ f * laplace χ g :=
  map_mul (laplace χ) f g

/-- **Unital.** The transform takes the convolution unit to `1`. -/
theorem laplace_one (χ : G →* R) : laplace χ 1 = 1 :=
  map_one (laplace χ)

/-- **Uniqueness (the mate of `Δ` is unique).** Two algebra maps
    `R[G] → R` that agree on every group element agree everywhere. -/
theorem algHom_eq_of_single {F F' : MonoidAlgebra R G →ₐ[R] R}
    (h : ∀ g : G, F (MonoidAlgebra.single g 1) = F' (MonoidAlgebra.single g 1)) :
    F = F' :=
  MonoidAlgebra.algHom_ext h

/-- Every algebra map `R[G] → R` is the transform of the character it
    restricts to on group elements. -/
theorem eq_laplace (F : MonoidAlgebra R G →ₐ[R] R) :
    F = laplace ((MonoidAlgebra.lift R G R).symm F) := by
  simp [laplace]

/-! ### Wick rotation -/

variable {S : Type*} [CommSemiring S]

/-- **Wick rotation.** Composing a character `χ : G →* R` with a ring
    homomorphism `φ : R →+* S` gives a character into `S`. -/
def wick (φ : R →+* S) (χ : G →* R) : G →* S :=
  (φ : R →* S).comp χ

theorem wick_apply (φ : R →+* S) (χ : G →* R) (g : G) :
    wick φ χ g = φ (χ g) := rfl

/-- The Wick-rotated transform is again monoidal for convolution in `S[G]`. -/
theorem laplace_wick_mul (φ : R →+* S) (χ : G →* R) (f g : MonoidAlgebra S G) :
    laplace (wick φ χ) (f * g) = laplace (wick φ χ) f * laplace (wick φ χ) g :=
  laplace_mul (wick φ χ) f g

/-- The Wick-rotated transform is unital. -/
theorem laplace_wick_one (φ : R →+* S) (χ : G →* R) :
    laplace (wick φ χ) 1 = 1 :=
  laplace_one (wick φ χ)

/-- On a group element the Wick-rotated transform is `φ ∘ χ`. -/
theorem laplace_wick_single (φ : R →+* S) (χ : G →* R) (g : G) :
    laplace (wick φ χ) (MonoidAlgebra.single g 1) = φ (χ g) := by
  rw [laplace_single, one_mul, wick_apply]

end LaplaceGroupAlgebraModel

end QOU
