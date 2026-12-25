import Mathlib.Algebra.MonoidAlgebra.Basic


/-!
# QOU.CategoricalLaplace — categorical Laplace transform

The categorical Laplace transform is the monoidal functor

  L : (R[G], ∗) → (R, ·),    L[f](s) = ⟨exp_q(-s·), f⟩ = Σ_g f(g) · exp s g,

pairing against the real-exponential grouplike exp_q(-s·), recorded as a
family of grouplikes (characters) `exp s : G →* R`.  The convolution `∗` is
the product of Mathlib's group algebra `MonoidAlgebra R G`, the product dual
to the group-like coproduct `Δ g = g ⊗ g`; the transform at `s` is the
algebra map `MonoidAlgebra.lift R G R (exp s)`, so it takes convolution to
the product and the unit to `1`.

LaTeX label: `def:categorical-laplace`

Display copy of the library structure in `QOU.Core.QIntegralTransforms`
(which proves the monoidal laws and the characterisation).

## References

- [leitner2026] §2-quantum-observable-universes/categorical-laplace

**Ground ring**: any commutative (semi)ring `R`, e.g. `R_q = ℤ[q, q⁻¹]`.
Base-ring independent — the pairing is Hopf-algebraic; integral
realisation is archimedean only.
-/

namespace QOU

/-- **Categorical Laplace transform data** over a commutative ring `R`,
    a commutative monoid `G` and a type `S` of spectral parameters: the
    family of grouplikes `exp s : G →* R`, the pairing of `exp_q(-s·)`
    with the group elements. -/
-- Ref: [leitner2026] §2
structure CategoricalLaplace (R : Type*) [CommSemiring R] (G : Type*) [CommMonoid G]
    (S : Type*) where
  /-- The grouplike family: `exp s g = ⟨exp_q(-s·), g⟩`, multiplicative in `g`. -/
  exp : S → G →* R

namespace CategoricalLaplace

variable {R : Type*} [CommSemiring R] {G : Type*} [CommMonoid G] {S : Type*}

/-- The transform at spectral parameter `s`: the algebra map `R[G] → R`
    induced by the grouplike `exp s`. -/
noncomputable def transform (L : CategoricalLaplace R G S) (s : S) :
    MonoidAlgebra R G →ₐ[R] R :=
  MonoidAlgebra.lift R G R (L.exp s)

/-- Monoidal: `L[f ∗ g](s) = L[f](s) · L[g](s)`. -/
theorem monoidal_mul (L : CategoricalLaplace R G S) (s : S) (f g : MonoidAlgebra R G) :
    L.transform s (f * g) = L.transform s f * L.transform s g :=
  map_mul (L.transform s) f g

/-- Unit preservation: `L[𝟙](s) = 1`. -/
theorem monoidal_unit (L : CategoricalLaplace R G S) (s : S) : L.transform s 1 = 1 :=
  map_one (L.transform s)

/-- **Laplace-Fourier Wick rotation**: Fourier at ξ equals Laplace
    at s = iξ (in any parameter ring containing √(-1)). -/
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
