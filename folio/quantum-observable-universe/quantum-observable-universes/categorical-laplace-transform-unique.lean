import QOU.Core.Basic
import QOU.Core.QIntegralTransforms


/-!
# QOU.CategoricalLaplace.unique — uniqueness of the categorical Laplace transform

`𝓛` is characterised as the mate of the coproduct under the pairing.  In the
group-algebra model (`QOU.CategoricalLaplace`, built on Mathlib's
`MonoidAlgebra R G`, whose convolution is dual to `Δ g = g ⊗ g`), an algebra
map `R[G] → R` is fixed by its values on group elements, so:

1. at each spectral parameter `s` the transform is the *unique* algebra map
   `R[G] → R` that restricts to the grouplike `exp s` on group elements
   (`CategoricalLaplace.transform_unique`);
2. two categorical Laplace data with the same transform are equal
   (`CategoricalLaplace.unique`).

LaTeX: `\label{prop:categorical-laplace-unique}`

## References

- [leitner2026] §2-quantum-observable-universes/categorical-laplace-transform-unique
- [kassel1995] Quantum Groups, §IV
-/

namespace QOU

open MonoidAlgebra

/-- **The transform is the unique mate of the grouplike.**  At each spectral
    parameter `s`, `L.transform s` is the only `R`-algebra map `R[G] → R`
    taking each group element `g` to `exp s g`. -/
-- Ref: [kassel1995] Quantum Groups, §IV
theorem CategoricalLaplace.transform_unique
    {R : Type*} [CommSemiring R] {G : Type*} [CommMonoid G] {S : Type*}
    (L : CategoricalLaplace R G S) (s : S) :
    ∃! F : MonoidAlgebra R G →ₐ[R] R, ∀ g : G, F (single g 1) = L.exp s g :=
  ⟨L.transform s, fun g => by rw [L.transform_single, one_mul],
    fun F hF => L.eq_transform s F hF⟩

/-- **Uniqueness of the categorical Laplace transform.**  Two categorical
    Laplace data with the same transform are equal: the transform determines
    the grouplike family (`exp_eq_of_transform_eq`), which is the whole
    datum. -/
-- Ref: [kassel1995] Quantum Groups, §IV
theorem CategoricalLaplace.unique
    {R : Type*} [CommSemiring R] {G : Type*} [CommMonoid G] {S : Type*}
    (L₁ L₂ : CategoricalLaplace R G S)
    (h : L₁.transform = L₂.transform) :
    L₁ = L₂ := by
  have he := CategoricalLaplace.exp_eq_of_transform_eq h
  cases L₁
  cases L₂
  simp only at he
  subst he
  rfl

end QOU
