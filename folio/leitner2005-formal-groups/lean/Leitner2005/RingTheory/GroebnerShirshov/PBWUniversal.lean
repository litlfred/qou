import Leitner2005.RingTheory.GroebnerShirshov.PBW
import Mathlib.Algebra.Lie.UniversalEnveloping
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basis
import Mathlib.RingTheory.MvPolynomial.Basic
import Mathlib.Order.WellFoundedSet

/-!
# PBW for Mathlib's universal enveloping algebra, and the comparison with `Sym L`

`PBW.lean` proves the Poincaré–Birkhoff–Witt theorem for the presentation `U B` of the enveloping
algebra on an ordered basis `B` of a Lie algebra `L` over any commutative ring, the index set
finite or infinite. This file moves the theorem to Mathlib's `UniversalEnvelopingAlgebra k L`
and compares it with the symmetric algebra.

* `equivUEA`: `U B ≃ₐ[k] UniversalEnvelopingAlgebra k L`, from the two universal properties.
* `pbwBasisUEA`: the non-decreasing products `ι(B a₁) ⋯ ι(B aₙ)`, `a₁ ≤ ⋯ ≤ aₙ`, are a `k`-basis
  of `UniversalEnvelopingAlgebra k L`.
* `sortedEquivFinsupp`: non-decreasing words are the same as multisets, `A →₀ ℕ`.
* `pbwEquivSymmetric`: the `k`-linear isomorphism `UniversalEnvelopingAlgebra k L ≃ₗ[k]
  SymmetricAlgebra k L` sending each non-decreasing product `ι(B a₁) ⋯ ι(B aₙ)` to the product
  `B a₁ ⋯ B aₙ` in the symmetric algebra.
* `free_of_free`, `nonempty_equiv_symmetric`: if `L` is a free `k`-module, its enveloping
  algebra is free and isomorphic as a `k`-module to `SymmetricAlgebra k L`. No order and no
  finiteness are assumed: an order on a basis is chosen.

The isomorphism with `Sym L` is one of modules, not of algebras: it depends on the ordered basis.
The canonical statement `gr U(L) ≅ Sym L` of graded algebras is not formalised here.

-- Ref: [leitner2005] F. C. Leitner, PhD thesis, U. Arizona 2005, Cor. 3.2.2.
-/

namespace GroebnerShirshov.PBW

universe u v w

variable {A : Type u} [LinearOrder A] {k : Type v} [CommRing k]
variable {L : Type w} [LieRing L] [LieAlgebra k L]

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

local notation "ιU" => UniversalEnvelopingAlgebra.ι k

/-! ## `U B` is Mathlib's universal enveloping algebra -/

/-- The map `U B → U(L)` given by the universal property of `U B`. -/
noncomputable def toUEA (B : Module.Basis A k L) : U B →ₐ[k] UniversalEnvelopingAlgebra k L :=
  (U_universal B (ιU)).exists.choose

theorem toUEA_ιLie (B : Module.Basis A k L) (x : L) : toUEA B (ιLie B x) = ιU x :=
  (U_universal B (ιU)).exists.choose_spec x

/-- The map `U(L) → U B` given by the universal property of `U(L)`. -/
noncomputable def ofUEA (B : Module.Basis A k L) : UniversalEnvelopingAlgebra k L →ₐ[k] U B :=
  UniversalEnvelopingAlgebra.lift k (ιLie B)

theorem ofUEA_ι (B : Module.Basis A k L) (x : L) : ofUEA B (ιU x) = ιLie B x :=
  UniversalEnvelopingAlgebra.lift_ι_apply k (ιLie B) x

/-- **`U B` is the universal enveloping algebra.** -/
noncomputable def equivUEA (B : Module.Basis A k L) : U B ≃ₐ[k] UniversalEnvelopingAlgebra k L :=
  AlgEquiv.ofAlgHom (toUEA B) (ofUEA B)
    (UniversalEnvelopingAlgebra.hom_ext k (LieHom.ext fun x => by
      show (toUEA B) (ofUEA B (ιU x)) = ιU x
      rw [ofUEA_ι, toUEA_ιLie]))
    ((U_universal B (ιLie B)).unique (fun x => by
      show (ofUEA B) (toUEA B (ιLie B x)) = ιLie B x
      rw [toUEA_ιLie, ofUEA_ι]) (fun x => rfl))

theorem equivUEA_ιLie (B : Module.Basis A k L) (x : L) : equivUEA B (ιLie B x) = ιU x :=
  toUEA_ιLie B x

/-! ## PBW for `UniversalEnvelopingAlgebra k L` -/

/-- **Poincaré–Birkhoff–Witt, for Mathlib's enveloping algebra.** For a Lie algebra `L` over a
commutative ring `k` with a basis `B` indexed by a linearly ordered set `A`, finite or infinite,
the products `ι(B a₁) ⋯ ι(B aₙ)` with `a₁ ≤ ⋯ ≤ aₙ` form a `k`-basis of
`UniversalEnvelopingAlgebra k L`. -/
noncomputable def pbwBasisUEA (B : Module.Basis A k L) :
    Module.Basis (Sorted A) k (UniversalEnvelopingAlgebra k L) :=
  (pbwBasis B).map (equivUEA B).toLinearEquiv

/-- Cited result: leitner2005-thesis#corollary:3.2.2 (the basis of non-decreasing words) -/
theorem pbwBasisUEA_apply (B : Module.Basis A k L) (w : Sorted A) :
    pbwBasisUEA B w = (w.1.map fun a => ιU (B a)).prod := by
  rw [pbwBasisUEA, Module.Basis.map_apply, cor_3_2_2, AlgEquiv.toLinearEquiv_apply, map_list_prod,
    List.map_map]
  congr 1
  exact List.map_congr_left fun a _ => equivUEA_ιLie B (B a)

/-- The enveloping algebra of a Lie algebra that is free as a `k`-module is free. No order and
no finiteness are assumed: a basis is chosen and its index set given a linear order. -/
theorem free_of_free [Module.Free k L] : Module.Free k (UniversalEnvelopingAlgebra k L) := by
  let I := Module.Free.ChooseBasisIndex k L
  letI : LinearOrder I := by classical exact linearOrderOfSTO WellOrderingRel
  exact Module.Free.of_basis (pbwBasisUEA (Module.Free.chooseBasis k L))

/-! ## Non-decreasing words are multisets -/

theorem sorted_pairwise (w : Sorted A) : w.1.Pairwise (· ≤ ·) :=
  List.isChain_iff_pairwise.mp w.2

/-- A non-decreasing word is determined by its multiset of letters. -/
theorem sorted_eq_sort (w : Sorted A) : (w.1 : Multiset A).sort (· ≤ ·) = w.1 := by
  rw [Multiset.coe_sort]
  exact List.mergeSort_eq_self _ (by simpa using sorted_pairwise w)

/-- Non-decreasing words in `A` correspond to multisets on `A`, recorded as `A →₀ ℕ`. -/
noncomputable def sortedEquivFinsupp : Sorted A ≃ (A →₀ ℕ) where
  toFun w := Multiset.toFinsupp (w.1 : Multiset A)
  invFun s := ⟨(Multiset.toFinsupp.symm s).sort (· ≤ ·),
    List.isChain_iff_pairwise.mpr (by simpa using Multiset.pairwise_sort _ (· ≤ ·))⟩
  left_inv w := Subtype.ext (by
    show Multiset.sort (Multiset.toFinsupp.symm (Multiset.toFinsupp (w.1 : Multiset A))) (· ≤ ·) = _
    rw [AddEquiv.symm_apply_apply]; exact sorted_eq_sort w)
  right_inv s := by simp

/-- The product of the variables of a word is the monomial of its multiset of letters. -/
theorem prod_X_eq_monomial (w : List A) :
    (w.map fun a => (MvPolynomial.X a : MvPolynomial A k)).prod =
      MvPolynomial.monomial (Multiset.toFinsupp (w : Multiset A)) 1 := by
  induction w with
  | nil => simp
  | cons a w ih =>
    rw [List.map_cons, List.prod_cons, ih, MvPolynomial.X, MvPolynomial.monomial_mul, one_mul,
      ← Multiset.cons_coe, ← Multiset.singleton_add, Multiset.toFinsupp_add,
      Multiset.toFinsupp_singleton]

/-! ## Comparison with the symmetric algebra -/

/-- The `k`-basis of `SymmetricAlgebra k L` by the monomials in `B`, indexed by multisets. -/
noncomputable def symBasis (B : Module.Basis A k L) :
    Module.Basis (A →₀ ℕ) k (SymmetricAlgebra k L) :=
  (MvPolynomial.basisMonomials A k).map (SymmetricAlgebra.equivMvPolynomial B).symm.toLinearEquiv

/-- **The PBW isomorphism with the symmetric algebra.** For a Lie algebra with an ordered basis
`B`, the enveloping algebra and the symmetric algebra are isomorphic `k`-modules, the
non-decreasing products in `U(L)` going to the corresponding products in `Sym L`. -/
noncomputable def pbwEquivSymmetric (B : Module.Basis A k L) :
    UniversalEnvelopingAlgebra k L ≃ₗ[k] SymmetricAlgebra k L :=
  (pbwBasisUEA B).equiv (symBasis B) sortedEquivFinsupp

theorem pbwEquivSymmetric_apply (B : Module.Basis A k L) (w : Sorted A) :
    pbwEquivSymmetric B (w.1.map fun a => ιU (B a)).prod =
      (w.1.map fun a => SymmetricAlgebra.ι k L (B a)).prod := by
  rw [← pbwBasisUEA_apply, pbwEquivSymmetric, Module.Basis.equiv_apply, symBasis,
    Module.Basis.map_apply, MvPolynomial.coe_basisMonomials, AlgEquiv.toLinearEquiv_apply]
  show (SymmetricAlgebra.equivMvPolynomial B).symm
      (MvPolynomial.monomial (Multiset.toFinsupp (w.1 : Multiset A)) 1) = _
  rw [← prod_X_eq_monomial (k := k), map_list_prod, List.map_map]
  congr 1
  refine List.map_congr_left fun a _ => ?_
  simp only [Function.comp_apply, SymmetricAlgebra.equivMvPolynomial_symm_X]

/-- **PBW, symmetric-algebra form** (Leitner–Pawloski, Corollary 9; [leitner2005] Cor. 3.2.2).
For a Lie algebra `L` over a commutative ring `k` that is free as a `k`-module, on a basis of any
size, the universal enveloping algebra is isomorphic as a `k`-module to the symmetric algebra.

Cited result: leitner2005-thesis#corollary:3.2.2 (the isomorphism with the symmetric algebra) -/
theorem nonempty_equiv_symmetric [Module.Free k L] :
    Nonempty (UniversalEnvelopingAlgebra k L ≃ₗ[k] SymmetricAlgebra k L) := by
  let I := Module.Free.ChooseBasisIndex k L
  letI : LinearOrder I := by classical exact linearOrderOfSTO WellOrderingRel
  exact ⟨pbwEquivSymmetric (Module.Free.chooseBasis k L)⟩

end GroebnerShirshov.PBW
