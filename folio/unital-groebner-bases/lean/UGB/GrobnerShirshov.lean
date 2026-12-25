import UGB.GrobnerShirshov.Basic
import UGB.GrobnerShirshov.QuasiZeros
import UGB.GrobnerShirshov.CompositionLemma
import UGB.GrobnerShirshov.NormalForms
import UGB.GrobnerShirshov.Quotient
import UGB.GrobnerShirshov.NormalFormBasisProof
import UGB.GrobnerShirshov.CompositionDiamond
import UGB.GrobnerShirshov.QuotientModel

/-!
# Gröbner–Shirshov Bases — Module Root

This module re-exports the Gröbner–Shirshov formalization, which
provides the algebraic engine behind the QOU lifting mechanism.

## Module structure

| File | Contents |
|------|----------|
| `Basic` | Monomial orders, rewriting systems, S-polynomials |
| `QuasiZeros` | a ring with 1 has a quasi-zero exactly when it is `ZMod 2` |
| `CompositionLemma` | Diamond lemma / confluence proof |
| `NormalForms` | PBW-type bases for `U_q(sl₂)` and `Dist(G)` |
| `Quotient` | the quotient algebra `k⟨G⟩ / (Σ)` and `NormalFormBasis` |
| `NormalFormBasisProof` | proof that a GS basis with unit leading coefficients gives `NormalFormBasis` (commutative `k`) |
| `CompositionDiamond` | the converse, and the equivalence of the five clauses of the Composition–Diamond lemma (commutative `k`, unit leading coefficients) |
| `QuotientModel` | a model of the quotient in which the normal-form monomials are independent shows that the system is a GS basis |

## How the pieces fit together

```
Basic.lean
  ├─ AlgOps.lean              (algebra operations: add, smul, leftMulGen)
  ├─ CompositionLemma.lean    (diamond lemma: GS ⟹ confluence)
  │    └─ NormalForms.lean     (PBW bases for U_q and Dist(G))
  └─ Quotient.lean, NormalFormBasisProof.lean  (GS basis ⟹ normal-form basis)
     └─ CompositionDiamond.lean, QuotientModel.lean  (the converse)
```

## Moved to the QOU package (2026-11-28)

The Hecke, q-Serre and jet-order files are QOU project material, not part of
Leitner–Pawloski (arXiv:math/0409565). On the owner's ruling of 2026-11-28
("Restore to paper, move extras") they live in
`folio/quantum-observable-universe/lean/QOU/GrobnerShirshov/` as modules
`QOU.GrobnerShirshov.*`: `HeckeGS`, `HeckeCompletion`, `HeckeGSThree`,
`HeckeReducedCost`, `HeckeChainNormalForm`, `HeckeChainEveryPath`,
`QSerreCriticalPairs`, `QSerreGS`, `QSerrePBW`, `QSerreStandard`, `JetOrder`,
`SplayIntegration` (which imports `QSerreStandard`) and `UqSu2PBWCorollary`.

On the owner's choice of 2026-11-28 ("PR and tidy Lean", PR #10107) the
splay, flatness and refutation files followed them: `SplayPBW`, `LiePBW`,
`QuadraticPBW`, `BlockSplayPBW`, `FilteredSplayPBW`, `Flatness`,
`StrongMultiplicativity`, `LocalConfluenceRefutation`,
`LocalConfluenceSupportRefutation` and `NormalFormExistsRefutation`. The
declarations of all the moved files are named `QOU.GrobnerShirshov.*`
(and `QOU.BuchbergerPBW.*`); what stays here is `UGB.GrobnerShirshov.*`.


## References

- [leitner2005] F. Leitner, PhD thesis, University of Arizona, 2005.
- Bergman, *The diamond lemma for ring theory*, Adv. Math. 29 (1978).
- Bokut & Chen, *Gröbner–Shirshov bases*, Bull. Math. Sci. 4 (2014).
-/
