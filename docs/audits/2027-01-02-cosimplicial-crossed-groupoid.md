# The cosimplicial crossed groupoid (2027-01-02)

`conj:cosimplicial-crossed-groupoid` (bean qou-0xu7) becomes a proposition. Nothing is measured and no number moves.

## What was open

The conjecture asked that, for a gerbe at level 0 of the brane tower, the gerbes at the higher levels can be chosen so that the
cofaces and codegeneracies of the iterated tangent groups lift to them, as maps of crossed groupoids. It was known for a commutative
Hopf algebra and twisted cocycles (`prop:twisted-cocycle-lift`). Three points were listed as missing: structure groups with a
non-commutative algebra, the crossed structure of item 3, and the 2-morphisms that compare consecutive levels.

## The argument

S ↦ S[ε] is a monad on algebras, commutative or not. Its iterates satisfy the cosimplicial identities. A gerbe on a cover is a descent
datum for a functor from algebras to crossed groupoids (Yekutieli, Definitions 1.2, 1.4 and 1.5), and functors carry the identities and the
descent data along. So all three points follow at once, and the 2-morphisms that compare levels are identities. Setting ε = 0
shows that the strictly compatible lift is unique.

## Lean

| Statement | Declaration |
|---|---|
| The iterates of a monad are cosimplicial | `CategoryTheory.Monad.cosimplicialIdentities` |
| The levels of a gerbe are cosimplicial, for any monad | `MathlibExt.CrossedGroupoid.levels_cosimplicial` |
| Descent data lift; the strict lift is unique | `exists_cosimplicial_lift`, `existsUnique_lift` |
| Dual numbers, all algebras and commutative algebras | `MathlibExt.DualNumberMonad.cosimplicial_crossed_groupoid` |
| Units of A ⊗ S with central scalars, A any algebra | `MathlibExt.DualNumberMonad.unitsFunctor` |

By hand: the comparison with the iterated tangent groups of Spec A (the order of the directions is reversed).

## What this does not say

- The strict lift is constant, so the tower adds no new gerbe that is strictly compatible. Families compatible only up to 2-morphisms
  are not classified.
- The recursive brane tower is defined for commutative A. For other A the levels 𝒢(S[ε₁, …, εₙ]) are used in its place; no tower of
  algebras is built for them.
- It gives no five-term relation. So `archimedean-functor-uniqueness` keeps its hypothesis (C1), and its page no longer says that the
  hypothesis rests on this conjecture.

## Literature

A. Yekutieli, *Combinatorial descent data for gerbes*, arXiv:1109.1919, Section 1, gives the definitions. That the iterates of a monad
are cosimplicial is the standard (bar) construction, a classical fact.
