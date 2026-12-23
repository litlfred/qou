---
# qou-v8x2
$schema: bean/1.0.0
title: PBW for a Lie algebra free on any basis, and U(g) ≅ S(g) in Lean
status: completed
type: task
priority: normal
created_at: 2026-12-23T01:03:11Z
updated_at: 2026-12-23T08:52:30Z
parent: qou-1o8n
---

From the UGB audit (coordinator note 2026-12-23, for thread "Extend Gröbner bases to h-adic algebras"). Owner rule 2026-12-22: "No exceptions. Do everything as general as possible".

Now: pbw-corollary links Leitner2005.Thesis.cor_3_2_2_pbw → QOU.GrobnerShirshov.Splay.lie_pbw (QOU/GrobnerShirshov/LiePBW.lean), which needs [Fintype G], an injective rank G → ℕ (so a countable basis), and at least two basis elements. Not formalised: the step from the basis of sorted words to U g ≅ S g, and the identification with Mathlib's UniversalEnvelopingAlgebra.

Plan:
1. Structure constants with finite support (c x y : G →₀ k), Jacobi in that form, from any Module.Basis of a LieAlgebra.
2. Deg-lex well-order on FreeMonoid G for any well-ordered G (WellOrderingRel gives one on any type).
3. Splay Gröbner–Shirshov system on any well-ordered alphabet; drop the two-element hypothesis (0 or 1 generator: the quotient is k or k[x]).
4. Sorted words basis ⇒ R-linear iso with the symmetric algebra (MvPolynomial G k ≅ SymmetricAlgebra of the free module), and the iso with Mathlib's UniversalEnvelopingAlgebra.
Alternative route: the UGB library (NormalFormsRing.theorem2_unital + BuchbergerConverse) on FreeAlgebra with basisFreeMonoid, once step 2 exists.

2026-12-23: done locally at commit e2db247dc1 (not pushed; patch /mnt/project-files/ugb-pbw-general/pbw-general.patch). Corpus: general PBW (any linearly ordered basis) was already Leitner2005 PBW.lean cor_3_2_2. Added PBWUniversal.lean: equivUEA, pbwBasisUEA, pbwEquivSymmetric, free_of_free, nonempty_equiv_symmetric. cor:pbw restated for any basis; agreement reviewed twice (pass). Awaiting the owner's card on PR routing.

2026-12-23: pushed into PR 17940 at d1650636c0 (owner card: Add PBW to PR 17940). Handed to the merge steward via the coordinator.

2026-12-23: merged in PR 17940.
