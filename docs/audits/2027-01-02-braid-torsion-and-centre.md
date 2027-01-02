# Two of the three braid facts are proved in Lean (2027-01-02)

Bean qou-7h4w. Continues [2027-01-02-thirty-strands-and-instanton.md](2027-01-02-thirty-strands-and-instanton.md), section 1. "Lean" means
Lean 4.35 with the axioms propext, Classical.choice and Quot.sound only.

**Question.** `prop:bring-equivariant-braid-labellings` assumed (T) no torsion, (Z) the centre, (R) reduction to tubes. Which can be proved?

**Answer.** (T) and (Z) are proved for every number of strands. (R) is the only hypothesis left. One consequence needs no hypothesis: if the
image of an equivariant map is not commutative, a braid outside the centre commutes with all of it (`exists_commuting`, every n).

## Literature

- Garside 1969: positive braids embed, least common multiples, the centre. All of this is classical.
- Dehornoy, arXiv:math/0311327 (J. Algebra 281): no torsion, from least common multiples and the absence of invertible positive elements. Ours is a variant: it bounds the powers of a torsion element in an order.
- Older proofs of the two facts exist (from memory, not looked up: Chow 1948 for the centre, Fox and Neuwirth 1962 for torsion). Garside is cited as the source of the method, not for priority.
- Mathlib has no braid groups. The repository had the half twist and its commutation rule (`monoidGarside_intertwine`), not cancellation.

## Lean

| Module | Content |
|---|---|
| `MathlibExt/PositiveArtinMonoid.lean` | positive Artin monoid of a graph without triangles: Garside's lemma `key`, cancellation `cancel`, `exists_lcm` |
| `MathlibExt/TorsionFreeOfJoins.lean` | a group with a left-invariant order in which two elements have a least upper bound has no torsion |
| `HeckeTemperleyLieb/BraidGarside.lean` | `toBraid_injective`, `exists_frac`, `braid_torsion_free`, `braid_centre`, `exponentSum_full`, together `braid_garside` |
| `QOU/BringsSurface/ThirtyStrands.lean` | `torsion_and_centre` replaces a hypothesis; `exists_commuting`; `braid_labellings` |

The first module also covers the positive monoids of types D and E, which are not used here. The first three modules are general and
should move to the mathlib4 fork (bean qou-cxgm).

## What is left: (R)

(R) says that a subgroup of B_n embeds in ℤ², or has central centraliser, or reduces to tubes. The known proofs use the classification of Nielsen and Thurston, for
subgroups: pseudo-Anosov braids and their centralisers, canonical reduction systems, and the centralisers of periodic braids. None of this is in Mathlib or in this
repository, and no algebraic proof of the full statement was found in this round. Garside theory decides conjugacy and computes the centraliser of one braid, but the
argument needs a reduction that the whole normaliser of a subgroup respects. So (R) stays a cited theorem and a named hypothesis.
