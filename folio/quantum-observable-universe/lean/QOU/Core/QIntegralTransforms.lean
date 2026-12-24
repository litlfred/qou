import HeckeTemperleyLieb.GroundRing
import QOU.Core.LaplaceGroupAlgebraModel


/-!
# QOU.QuantumObservableUniverses.QIntegralTransforms — q-integral-transform display structures

Authoritative library home for the categorical Fourier and Laplace
transform data, previously defined only inside content-object display
snippets (`categorical-fourier-transform.lean`,
`categorical-laplace-transform.lean`).  Relocated here (2026-06-09
axiom audit) so the companion `*-unique.lean` display files can
`import` the real structures and carry genuinely type-checked
uniqueness statements.

Ground ring `R_q = ℤ[q, q⁻¹]` from `QOU.Archimedean.GroundRing`.

`CategoricalLaplace` is built on Mathlib's group algebra `MonoidAlgebra R G`
(`QOU.Core.LaplaceGroupAlgebraModel`): its data is a family of grouplikes
(characters) `exp s : G →* R`, its transform at `s` is the induced algebra map
`R[G] → R`, and the monoidal laws (convolution to product, unit to unit) are
theorems, not fields.

## References

- [leitner2026] §2-quantum-observable-universes
- [kassel1995] Quantum Groups (Springer GTM 155), §IV
-/

namespace QOU

/-- **Categorical Fourier transform data**: a monoidal functor
    intertwining q-convolution with pointwise product, given as the
    family of Peter–Weyl projections. -/
-- Ref: [leitner2026] §2
structure CategoricalFourier (A : Type*) (Irreps : Type*) where
  /-- The Fourier-image family: one projection per irreducible. -/
  project : Irreps → (A → A) → (A → A)
  /-- Monoidal property: convolution becomes pointwise product
      on each irreducible component. -/
  monoidal :
    ∀ (j : Irreps) (f g : A → A) (q_conv : (A → A) → (A → A) → (A → A)),
      project j (q_conv f g) = fun x => project j f (project j g x)

/-- **Categorical Laplace transform data** over a commutative ring `R`,
    a commutative monoid `G` and a type `S` of spectral parameters: the
    family of grouplikes `exp s : G →* R`, one for each `s : S`, the
    pairing of `exp_q(-s·)` with the group elements.  The transform it
    induces is `CategoricalLaplace.transform`. -/
-- Ref: [leitner2026] §2
structure CategoricalLaplace (R : Type*) [CommSemiring R] (G : Type*) [CommMonoid G]
    (S : Type*) where
  /-- The grouplike family: `exp s g = ⟨exp_q(-s·), g⟩`, multiplicative in `g`. -/
  exp : S → G →* R

namespace CategoricalLaplace

open MonoidAlgebra

variable {R : Type*} [CommSemiring R] {G : Type*} [CommMonoid G] {S : Type*}

/-- The transform at spectral parameter `s`: the algebra map
    `R[G] → R` induced by the grouplike `exp s` (Mathlib's
    `MonoidAlgebra.lift`), `L[f](s) = Σ_g f(g) · exp s g`. -/
noncomputable def transform (L : CategoricalLaplace R G S) (s : S) :
    MonoidAlgebra R G →ₐ[R] R :=
  LaplaceGroupAlgebraModel.laplace (L.exp s)

/-- On a group element the transform is the grouplike. -/
theorem transform_single (L : CategoricalLaplace R G S) (s : S) (g : G) (r : R) :
    L.transform s (single g r) = r * L.exp s g :=
  LaplaceGroupAlgebraModel.laplace_single (L.exp s) g r

/-- **Monoidal:** `L[f ∗ g](s) = L[f](s) · L[g](s)`, with `∗` the
    convolution product of `R[G]`. -/
theorem monoidal_mul (L : CategoricalLaplace R G S) (s : S) (f g : MonoidAlgebra R G) :
    L.transform s (f * g) = L.transform s f * L.transform s g :=
  LaplaceGroupAlgebraModel.laplace_mul (L.exp s) f g

/-- **Unit preservation:** `L[𝟙](s) = 1`, with `𝟙` the convolution unit. -/
theorem monoidal_unit (L : CategoricalLaplace R G S) (s : S) : L.transform s 1 = 1 :=
  LaplaceGroupAlgebraModel.laplace_one (L.exp s)

/-- **Characterisation.** An algebra map `R[G] → R` that agrees with the
    grouplike `exp s` on every group element is the transform at `s`. -/
theorem eq_transform (L : CategoricalLaplace R G S) (s : S)
    (F : MonoidAlgebra R G →ₐ[R] R) (h : ∀ g : G, F (single g 1) = L.exp s g) :
    F = L.transform s :=
  LaplaceGroupAlgebraModel.algHom_eq_of_single fun g => by
    rw [h g, transform_single, one_mul]

/-- The transform determines the grouplike family. -/
theorem exp_eq_of_transform_eq {L₁ L₂ : CategoricalLaplace R G S}
    (h : L₁.transform = L₂.transform) : L₁.exp = L₂.exp := by
  funext s
  ext g
  have := congrArg (fun F => F s (single g 1)) h
  simpa only [transform_single, one_mul] using this

/-- **Wick rotation** of the spectral parameter: the Laplace data at
    `s = i·ξ`, for an element `i` of the parameter ring with `i * i = -1`.
    Its transform is the Fourier transform `F[f](ξ) = L[f](iξ)`. -/
-- Ref: [leitner2026] §2
def toFourier {S : Type*} [Ring S] (L : CategoricalLaplace R G S) (i : S)
    (_i_sq : i * i = -1) : CategoricalLaplace R G S :=
  ⟨fun ξ => L.exp (i * ξ)⟩

theorem toFourier_transform {S : Type*} [Ring S] (L : CategoricalLaplace R G S) (i : S)
    (i_sq : i * i = -1) (ξ : S) :
    (L.toFourier i i_sq).transform ξ = L.transform (i * ξ) :=
  rfl

end CategoricalLaplace

end QOU
