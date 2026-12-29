/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import CompactQuantumMetrics.OqSU2Hopf
import CompactQuantumMetrics.OqSU2Star

/-!
# Statement bundles for the structure of `O_q(SU(2))` over a commutative ring

One theorem per paper block, each collecting proved theorems:

* `pbw_basis_statement` (`prop:oq-su2-pbw-basis`): the ordered monomials span and are
  linearly independent (`OqSU2PBW.lean`), and the model representation is faithful.
* `hopf_statement` (`prop:oq-su2-hopf-bijective-antipode`): coassociativity
  (`OqSU2Coassoc.lean`), the counit laws, both antipode laws, and the inverse antipode
  (`OqSU2Hopf.lean`).
* `star_bialgebra_statement` (`prop:oq-su2-star-bialgebra`): the star is an involutive
  anti-automorphism with the stated values, and `Δ` and `ε` are `*`-maps (`OqSU2Star.lean`).

No new mathematics.
-/

namespace QOU.AlgebraicSubstrate.OqSU2

open TensorProduct

variable {R : Type*} [CommRing R] (q : Rˣ)

/-- PBW: the ordered monomials form an `R`-basis, and the model representation is faithful. -/
theorem pbw_basis_statement :
    monoSpan (R := R) q = ⊤ ∧ LinearIndependent R (pbwMono (R := R) q) ∧
      Function.Injective (monoRep (R := R) q) :=
  ⟨pbwMono_span q, pbwMono_linearIndependent q, monoRep_faithful q⟩

/-- `O_q(SU(2))` is a Hopf algebra with bijective antipode over any commutative ring. -/
theorem hopf_statement :
    (∀ x : OqSU2 R q, TensorProduct.assoc R _ _ _ ((coprod q).toLinearMap.rTensor _ (coprod q x)) =
      (coprod q).toLinearMap.lTensor _ (coprod q x)) ∧
    (Algebra.TensorProduct.map (counit q) (.id R (OqSU2 R q))).comp (coprod q) =
      (Algebra.TensorProduct.lid R (OqSU2 R q)).symm ∧
    (Algebra.TensorProduct.map (.id R (OqSU2 R q)) (counit q)).comp (coprod q) =
      ((Algebra.TensorProduct.rid R R (OqSU2 R q)).symm : OqSU2 R q →ₐ[R] OqSU2 R q ⊗[R] R) ∧
    (∀ x : OqSU2 R q, LinearMap.mul' R _ (TensorProduct.map (antipodeLin q) LinearMap.id (coprod q x)) =
      algebraMap R _ (counit q x)) ∧
    (∀ x : OqSU2 R q, LinearMap.mul' R _ (TensorProduct.map LinearMap.id (antipodeLin q) (coprod q x)) =
      algebraMap R _ (counit q x)) ∧
    MathlibExt.QuantumKoszul.IsCoAntipode (R := R) (coAntipode q) :=
  ⟨coprod_coassoc_apply q, counit_rTensor q, counit_lTensor q, antipode_law_left q,
    antipode_law_right q, isCoAntipode q⟩

/-- The real-form star: an involutive anti-automorphism with `α* = δ`, `β* = −qγ`,
`γ* = −q⁻¹β`, `δ* = α`, for which `Δ` and `ε` are `*`-maps. -/
theorem star_bialgebra_statement :
    (∀ x y : OqSU2 R q, compactStar q (x * y) = compactStar q y * compactStar q x) ∧
    (∀ x : OqSU2 R q, compactStar q (compactStar q x) = x) ∧
    compactStar q (α (R := R) q) = δ q ∧ compactStar q (β (R := R) q) = -(q : R) • γ q ∧
    compactStar q (γ (R := R) q) = -(((q⁻¹ : Rˣ) : R)) • β q ∧ compactStar q (δ (R := R) q) = α q ∧
    (∀ x : OqSU2 R q, coprod q (compactStar q x) = starTensor q (coprod q x)) ∧
    (∀ x : OqSU2 R q, counit q (compactStar q x) = counit q x) :=
  ⟨compactStar_mul q, compactStar_involutive q, compactStar_alpha q, compactStar_beta q,
    compactStar_gamma q, compactStar_delta q, coprod_compactStar q, counit_compactStar q⟩

end QOU.AlgebraicSubstrate.OqSU2
