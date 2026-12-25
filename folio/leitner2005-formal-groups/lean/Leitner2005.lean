import Leitner2005.Algebra.Lie.OrderedBiderivation
import Leitner2005.Algebra.Lie.OrderedSymbol
import Leitner2005.Algebra.Lie.SkewedPoisson
import Leitner2005.HAdic.AssociatorNormalised
import Leitner2005.HAdic.ConstantDeformation
import Leitner2005.RingTheory.FormalGroup.CartierDuality
import Leitner2005.RingTheory.FormalGroup.DistPowCoeff
import Leitner2005.RingTheory.FormalGroup.DualNumberLaws
import Leitner2005.RingTheory.FormalGroup.StrongMultiplicativity
import Leitner2005.RingTheory.GroebnerShirshov.BuchbergerCounterexample
import Leitner2005.RingTheory.GroebnerShirshov.BuchbergerCriterion
import Leitner2005.RingTheory.GroebnerShirshov.FieldNormalForms
import Leitner2005.RingTheory.GroebnerShirshov.LeadingMonomialCriterion
import Leitner2005.RingTheory.GroebnerShirshov.LiePBW
import Leitner2005.RingTheory.GroebnerShirshov.OrderedBasis
import Leitner2005.RingTheory.GroebnerShirshov.OrderedNormalForm
import Leitner2005.RingTheory.GroebnerShirshov.PBW
import Leitner2005.RingTheory.GroebnerShirshov.PBWUniversal
import Leitner2005.RingTheory.GroebnerShirshov.RingNormalForms
import Leitner2005.RingTheory.GroebnerShirshov.UEATensorUnits
import Leitner2005.RingTheory.GroebnerShirshov.UEAUnits
import Leitner2005.Thesis.Basic
import Leitner2005.Thesis.BiderivationRigidity
import Leitner2005.Thesis.ChangeOfBasis
import Leitner2005.Thesis.DistAffineTorsion
import Leitner2005.Thesis.DistCommutativeModel
import Leitner2005.Thesis.DistCommutator
import Leitner2005.Thesis.DistDvps
import Leitner2005.Thesis.DistEquivalence
import Leitner2005.Thesis.DistFiltration
import Leitner2005.Thesis.DistFlatness
import Leitner2005.Thesis.DistHom
import Leitner2005.Thesis.DistIntegration
import Leitner2005.Thesis.DistMorphism
import Leitner2005.Thesis.DistMultBasis
import Leitner2005.Thesis.DistPresentation
import Leitner2005.Thesis.DistPresentationFull
import Leitner2005.Thesis.DistProduct
import Leitner2005.Thesis.DistSkewPoisson
import Leitner2005.Thesis.DistWeakFamily
import Leitner2005.Thesis.Errata
import Leitner2005.Thesis.ErrataFormalGroupLaw
import Leitner2005.Thesis.FormalGroups
import Leitner2005.Thesis.FreeProductRigidity
import Leitner2005.Thesis.Items
import Leitner2005.Thesis.LazardCommutativity
import Leitner2005.Thesis.LazardTheorem
import Leitner2005.Thesis.Multiplicative
import Leitner2005.Thesis.PBWFreeness
import Leitner2005.Thesis.Pending
import Leitner2005.Thesis.SkewPoissonIntegration
import Leitner2005.Thesis.Transport

/-!
# `Leitner2005` — Deformation theory of non-commutative formal groups in positive characteristic

Umbrella module for the `leitner2005-formal-groups` folio, which mirrors F. C. Leitner's 2005
University of Arizona thesis [leitner2005]. The tree is laid out by mathematical topic, as Mathlib
is (owner ruling 2026-11-28). The general files import only Mathlib, or `UGB` where noted, and
carry Mathlib-style namespaces so that a later move into a Mathlib-contribution package renames
nothing.

General results:
* `Leitner2005.RingTheory.FormalGroup.StrongMultiplicativity` (`FormalGroup.StrongMult`):
  strong multiplicativity and its form on primitive elements (thesis Def. 3.2.4.4);
* `Leitner2005.RingTheory.FormalGroup.DistPowCoeff` (`FormalGroup`, `Nat`): the leading
  coefficient of `δ_{x^{p^r}}^p` and its `p`-adic valuation (erratum E5.1, Ch. 7);
* `Leitner2005.RingTheory.FormalGroup.DualNumberLaws` (`FormalGroup.DualNumber`): the
  one-dimensional laws over `𝔽_p[ε]/ε²` of Ch. 7;
* `Leitner2005.Algebra.Lie.SkewedPoisson` (`PoissonAlgebra`): the skewed bracket `π_<` on `S𝔤`,
  a bi-derivation cohomologous to `½{ , }` (Prop. 2.2.3, Lemma 2.2.4);
* `Leitner2005.Algebra.Lie.OrderedSymbol` (`PoissonAlgebra`): the ordered symbol turns the product
  into the commutative product plus `ε π_<` (Prop. 3.2.3);
* `Leitner2005.Algebra.Lie.OrderedBiderivation` (`PoissonAlgebra`): the bi-derivation of a
  polynomial ring with given values on the variables, and digits without carries;
* `Leitner2005.RingTheory.GroebnerShirshov.LiePBW` (`GroebnerShirshov`, imports `UGB`): Jacobi
  implies Gröbner–Shirshov, and PBW for a finite basis (Prop. 3.2.1, Cor. 3.2.2);
* `Leitner2005.RingTheory.GroebnerShirshov.PBW` (`GroebnerShirshov.PBW`): Jacobi if and only if
  Gröbner–Shirshov, and PBW, for any ordered basis (Prop. 3.2.1, Cor. 3.2.2);
* `Leitner2005.RingTheory.GroebnerShirshov.FieldNormalForms` (`GroebnerShirshov`, imports `UGB`):
  over a field, `A = I ⊕ O(I)` and the leading-monomial criterion for a Gröbner basis
  (Props. 3.1.5, 3.1.6);
* `Leitner2005.RingTheory.GroebnerShirshov.RingNormalForms` (`GroebnerShirshov.RingNormalForms`):
  over any commutative ring, `A = I ⊕ O(I)` exactly when `I` has monic leading elements
  (Prop. 3.1.5);
* `Leitner2005.RingTheory.GroebnerShirshov.LeadingMonomialCriterion` (`GroebnerShirshov`): the
  leading-monomial criterion over any commutative ring, for unital sets (Prop. 3.1.6).

Thesis glue (`Leitner2005.Thesis.*`, namespace `Leitner2005.Thesis` and the preprint's
`Leitner2005`, `Leitner2005.DistPresentation`):
* `Thesis.Basic`: the thesis's definitions and erratum E3.9;
* `Thesis.Items`: thesis-numbered aliases of the general results;
* `Thesis.Multiplicative` (imports `QOU`): the multiplicative law `x + y + xy` (Ex. 4.1.9);
* `Thesis.DistFiltration` (imports `QOU`): `Dist(G)` is a filtered algebra; Rem. 4.2.10;
  (5.1.1.1.2);
* `Thesis.ChangeOfBasis` (imports `QOU`): the change-of-basis algorithm of Prop. 5.1.3 ends and
  returns the coordinates in the multiplicative basis;
* `Thesis.DistMultBasis` (imports `QOU`): the multiplicative basis of `Dist(G)` (Prop. 5.1.3);
* `Thesis.DistProduct` (imports `QOU`): `δ_I δ_J = δ_{I+J}` for products of one-dimensional laws
  (Lemma 6.2.11);
* `Thesis.Transport`: transport of a deformation along `1 - λφ`, and Prop. 2.2.5;
* `Thesis.Pending`: statements whose proofs are pending (none at present);
* `Thesis.DistPresentation`, `Thesis.FormalGroups` (import `QOU`): the presentation of `Dist(G)`
  (Prop. 5.2.2) and the integration theorem (Prop. 6.2.13);
* `Thesis.DistCommutativeModel` (imports `QOU`): the commutative model `C_x` for 1-geometric
  coordinates (Prop. 6.2.2);
* `Thesis.DistCommutator` (imports `QOU`): commutators of ordered words in the presentation
  (Lemma 6.2.6);
* `Thesis.DistPresentationFull` (imports `QOU`): Prop. 5.2.2 without the basis hypothesis, the
  basis supplied by Prop. 5.1.3;
* `Thesis.DistSkewPoisson` (imports `QOU`): the skew bracket `π_<` on `C_x` (Prop. 6.2.5);
* `Thesis.DistWeakFamily` (imports `QOU`): the family `B_λ` between `C_x` and `Dist(G)`
  (Prop. 6.2.9);
* `Thesis.DistHom` (imports `QOU`): homomorphisms of formal group laws as bialgebra maps of
  `Dist(G)`, both directions (Prop. 4.2.7);
* `Thesis.DistMorphism` (imports `QOU`): morphisms of FG1 and of SPL1 (Props. 6.3.1, 6.3.2, 6.3.3);
* `Thesis.DistDvps`, `Thesis.DistIntegration` (import `QOU`): skew-Poisson data integrate to a
  1-geometric group (Prop. 6.2.13);
* `Thesis.BiderivationRigidity`: a bi-derivation of a non-commutative algebra is tied to the
  commutator (why Prop. 6.2.13 gives the bracket on letters);
* `Thesis.LazardCommutativity`, `Thesis.LazardTheorem` (import `QOU`): one-dimensional formal group
  laws are commutative exactly over the rings without nilpotent torsion;
* `Thesis.FreeProductRigidity` (imports `QOU`): a strongly filtered Poisson structure on a free
  product of commutative algebras vanishes;
* `Thesis.SkewPoissonIntegration` (imports `QOU`): Prop. 6.2.13 over commutative rings of
  characteristic `p`, and the vanishing of the bracket under the hypotheses printed in the preprint;
* `Thesis.DistAffineTorsion` (imports `QOU`): `B_λ` has no first order data for the affine group
  (errata E6.18, E2.6);
* `Thesis.DistFlatness` (imports `QOU`): `Dist(G)` commutes with change of base ring, and `B_λ` is
  flat exactly when its relations form a Gröbner–Shirshov basis;
* `Thesis.DistEquivalence` (imports `QOU`): FGL1 and SPL1 are equivalent categories
  (Theorem 1.0.1);
* `Thesis.PBWFreeness`: a Lie algebra over a commutative ring that does not embed in its
  enveloping algebra, so freeness is needed in Cor. 3.2.2.

-- Ref: [leitner2005] F. C. Leitner, PhD thesis, U. Arizona 2005, hdl:10150/193802.
-- Ref: [leitner2006] F. Leitner, arXiv:math/0602138.
-/
