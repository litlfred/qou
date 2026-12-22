import QOU.Core.QIntegralTransforms


/-!
# QOU.CategoricalFourier.exists — the Fourier transform as the Wick-rotated Laplace transform

`𝓕` is obtained by **Wick rotation** of the Laplace transform `𝓛`: for an
element `i` of the parameter ring with `i * i = -1`, the Laplace data at
`s = i·ξ` (`CategoricalLaplace.toFourier`) has transform
`𝓕[f](ξ) = 𝓛[f](iξ)`.  In the group-algebra model (`QOU.CategoricalLaplace`,
built on Mathlib's `MonoidAlgebra R G`) the convolution is the product of
`R[G]`, and the Fourier transform takes it to the pointwise product because
the Laplace transform does (`CategoricalLaplace.monoidal_mul`).

LaTeX: `\label{conj:categorical-fourier-exists}`

## References

- [leitner2026] §2-quantum-observable-universes/categorical-fourier-transform-exists
- [kassel1995] Quantum Groups, §IV
-/

namespace QOU

/-- **The Wick-rotated Laplace transform intertwines convolution with the
    product.**  For categorical Laplace data `L` and `i` with `i * i = -1`,
    there are Laplace data `F` with `F[f](ξ) = L[f](iξ)` for every `ξ`, and
    `F[f ∗ g](ξ) = F[f](ξ) · F[g](ξ)`. -/
-- Ref: [kassel1995]
theorem CategoricalLaplace.wickFourier_exists
    {R : Type*} [CommSemiring R] {G : Type*} [CommMonoid G] {S : Type*} [Ring S]
    (L : CategoricalLaplace R G S) (i : S) (i_sq : i * i = -1) :
    ∃ F : CategoricalLaplace R G S,
      (∀ ξ : S, F.transform ξ = L.transform (i * ξ)) ∧
      ∀ (ξ : S) (f g : MonoidAlgebra R G),
        F.transform ξ (f * g) = F.transform ξ f * F.transform ξ g :=
  ⟨L.toFourier i i_sq, L.toFourier_transform i i_sq,
    fun ξ f g => (L.toFourier i i_sq).monoidal_mul ξ f g⟩

end QOU
