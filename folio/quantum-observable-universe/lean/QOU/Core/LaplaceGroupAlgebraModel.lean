import Mathlib.Algebra.MonoidAlgebra.Basic

/-!
# QOU.Core.LaplaceGroupAlgebraModel — the group-algebra Laplace model

The categorical Laplace transform lives on the group algebra `R[G]`
(`MonoidAlgebra R G`), whose product is the convolution dual to the
group-like coproduct `Δ g = g ⊗ g`.  A character `χ : G →* R` induces the
algebra map `MonoidAlgebra.lift R R G χ`, which is multiplicative for
convolution and unital ("the Laplace transform is monoidal"), and an
algebra map `R[G] → R` is determined by its values on group elements
("the mate of `Δ` is unique").  Composing a character with a ring
homomorphism `φ : R →+* S` (a Wick rotation) gives a character into `S`
whose induced map is again multiplicative.

`QOU.CategoricalLaplace` (`QOU.Core.QIntegralTransforms`) is built on this
model: its transform at a spectral parameter `s` is `laplace (exp s)`.

Everything is ring-level: no field, no division.
-/

namespace QOU

namespace LaplaceGroupAlgebraModel

open MonoidAlgebra

variable {R : Type*} [CommSemiring R] {G : Type*} [CommMonoid G]

/-- The Laplace transform attached to a character `χ : G →* R`: the algebra
    map `R[G] → R` sending the basis element `g` to `χ g`. -/
noncomputable def laplace (χ : G →* R) : MonoidAlgebra R G →ₐ[R] R :=
  MonoidAlgebra.lift R R G χ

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
  MonoidAlgebra.algHom_ext h (Subsingleton.elim _ _)

/-- Every algebra map `R[G] → R` is the transform of the character it
    restricts to on group elements. -/
theorem eq_laplace (F : MonoidAlgebra R G →ₐ[R] R) :
    F = laplace ((MonoidAlgebra.lift R R G).symm F) := by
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
