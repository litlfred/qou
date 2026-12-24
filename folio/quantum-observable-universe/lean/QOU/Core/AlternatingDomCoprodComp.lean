/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.LinearAlgebra.Alternating.DomCoprod
import Mathlib.LinearAlgebra.TensorProduct.Associator

set_option autoImplicit false

/-!
# The exterior product of alternating maps commutes with precomposition

Over a commutative ring `R`, Mathlib's exterior product `AlternatingMap.domCoprod` of an
alternating `ιa`-map `a` and an alternating `ιb`-map `b` on `E'` is natural in `E'`:
precomposing both factors with a linear map `L : E →ₗ[R] E'` and then taking the product is the
same as taking the product and then precomposing (`domCoprod_compLinearMap`). The same holds
after the codomain map `R ⊗ N ≃ N` (`TensorProduct.lid`), which turns `domCoprod` of an
`R`-valued and an `N`-valued map into an `N`-valued one (`lidDomCoprod_compLinearMap`).

This is the algebraic fact behind "pullback commutes with the wedge product" for differential
forms; it is applied pointwise to tangent spaces in
`QOU.Transcendental.MathlibExt.ManifoldFormsPullback`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.AlternatingDomCoprodComp

open TensorProduct

variable {R E E' N₁ N₂ : Type*} [CommRing R] [AddCommGroup E] [Module R E] [AddCommGroup E']
  [Module R E'] [AddCommGroup N₁] [Module R N₁] [AddCommGroup N₂] [Module R N₂]
  {ιa ιb : Type*} [Fintype ιa] [Fintype ιb] [DecidableEq ιa] [DecidableEq ιb]

/-- Each summand of the exterior product commutes with precomposition by a linear map. -/
theorem summand_compLinearMap (a : E' [⋀^ιa]→ₗ[R] N₁) (b : E' [⋀^ιb]→ₗ[R] N₂)
    (L : E →ₗ[R] E') (σ : Equiv.Perm.ModSumCongr ιa ιb) (v : ιa ⊕ ιb → E) :
    AlternatingMap.domCoprod.summand (a.compLinearMap L) (b.compLinearMap L) σ v =
      AlternatingMap.domCoprod.summand a b σ (fun i ↦ L (v i)) := by
  induction σ using Quotient.inductionOn' with
  | h σ =>
    simp only [AlternatingMap.domCoprod.summand_mk'', MultilinearMap.smul_apply,
      MultilinearMap.domDomCongr_apply, MultilinearMap.domCoprod_apply,
      AlternatingMap.coe_multilinearMap, AlternatingMap.compLinearMap_apply]

/-- **The exterior product is natural**: `(L^* a) ∧ (L^* b) = L^* (a ∧ b)`. -/
theorem domCoprod_compLinearMap (a : E' [⋀^ιa]→ₗ[R] N₁) (b : E' [⋀^ιb]→ₗ[R] N₂)
    (L : E →ₗ[R] E') :
    (a.compLinearMap L).domCoprod (b.compLinearMap L) = (a.domCoprod b).compLinearMap L := by
  ext v
  simp only [AlternatingMap.domCoprod_apply, MultilinearMap.sum_apply,
    AlternatingMap.compLinearMap_apply, summand_compLinearMap]

/-- The `N`-valued exterior product of an `R`-valued and an `N`-valued alternating map,
`a ∧ b = lid (a ⊗ b)` (Mathlib's `domCoprod` followed by `R ⊗ N ≃ N`). -/
def lidDomCoprod (a : E' [⋀^ιa]→ₗ[R] R) (b : E' [⋀^ιb]→ₗ[R] N₂) : E' [⋀^ιa ⊕ ιb]→ₗ[R] N₂ :=
  (TensorProduct.lid R N₂).toLinearMap.compAlternatingMap (a.domCoprod b)

theorem lidDomCoprod_compLinearMap (a : E' [⋀^ιa]→ₗ[R] R) (b : E' [⋀^ιb]→ₗ[R] N₂)
    (L : E →ₗ[R] E') :
    lidDomCoprod (a.compLinearMap L) (b.compLinearMap L) = (lidDomCoprod a b).compLinearMap L := by
  ext v
  simp only [lidDomCoprod, LinearMap.compAlternatingMap_apply, domCoprod_compLinearMap,
    AlternatingMap.compLinearMap_apply]

end QOU.Core.AlternatingDomCoprodComp
