# The cosimplicial crossed groupoid (2027-01-02)

`conj:cosimplicial-crossed-groupoid` (bean qou-0xu7) becomes a proposition. Nothing is measured and no number moves.

## What was open

The conjecture asked that, for a gerbe at level 0 of the brane tower, the gerbes at the higher levels can be chosen so that the
cofaces and codegeneracies of the iterated tangent groups lift to them, as maps of crossed groupoids. It was known for a commutative
Hopf algebra and twisted cocycles (`prop:twisted-cocycle-lift`). Three points were listed as missing: structure groups with a
non-commutative algebra, the crossed structure of item 3, and the 2-morphisms that compare consecutive levels.

## The argument

S ↦ S[ε] is a monad on algebras, commutative or not. Its iterates satisfy the cosimplicial identities. A gerbe that is trivial on a cover is
given by a descent datum for a functor from algebras to crossed groupoids (Yekutieli, Definition 1.5 and Remark 3.1), and functors carry the
identities and the descent data along. Setting ε = 0 shows that the strictly compatible lift is unique.

- *Crossed structure.* The structure maps are morphisms of crossed groupoids, so they respect it, also when the twisting is not trivial.
- *2-morphisms between levels.* They are identities in the lift. A prescribed a⁽⁰⁾ in 𝒢₀ is absorbed by a gauge transformation at level 0.
- *Transition maps in Aut(Aₙ), as in the lifting triples, with a fixed band.* T is a functor and its structure maps are natural, so the
  transition maps Tⁿ(g) with g in Aut(A) are compatible. No structure maps between the full groups Aut(Aₙ) are claimed.
- *Quantum groups.* Over commutative overlaps the points lie on the torus, where the lift exists. Over non-commutative overlaps the points do not form
  a group, no notion of gerbe is fixed, and the recursive brane tower is not defined. This is outside the statement, old and new.

## Lean

| Statement | Declaration |
|---|---|
| The iterates of a monad are cosimplicial | `CategoryTheory.Monad.cosimplicialIdentities` |
| The levels of a gerbe are cosimplicial, for any monad | `MathlibExt.CrossedGroupoid.levels_cosimplicial` |
| Descent data lift; the strict lift is unique | `exists_cosimplicial_lift`, `existsUnique_lift` |
| Dual numbers, all algebras and commutative algebras | `MathlibExt.DualNumberMonad.cosimplicial_crossed_groupoid` |
| A prescribed a⁽⁰⁾ | `exists_cosimplicial_lift_of_gauge` |
| Automorphisms of the levels, same twist | `CategoryTheory.Comonad.iterAut_twisted` |
| Units of A ⊗ S with central scalars, A any algebra | `MathlibExt.DualNumberMonad.unitsFunctor` |

By hand: the comparison with the iterated tangent groups of Spec A (the order of the directions is reversed), and that T
commutes with restriction to smaller overlaps.

## What this does not say

- The strict lift is constant, so the tower adds no new gerbe that is strictly compatible. Families compatible only up to 2-morphisms
  are not classified.
- It says nothing about gerbes for a quantum group over overlaps with non-commutative functions.
- It is about descent data on one cover. Passing to refinements is not discussed.
- It gives no five-term relation. So `archimedean-functor-uniqueness` keeps its hypothesis (C1), and its page no longer says that the
  hypothesis rests on this conjecture.

## Literature

A. Yekutieli, *Combinatorial descent data for gerbes*, arXiv:1109.1919, Section 1, gives the definitions. That the iterates of a monad
are cosimplicial is the standard (bar) construction, a classical fact.

## Independent check

A second agent read the pages, this note and the Lean statements without running Lean. It found the theorem and its proof right, and the first text too broad:
it had skipped transition maps in Aut(Aₙ) with a fixed band, it had dropped a prescribed a⁽⁰⁾, and its example with O_q(SU(2)) had nothing in it, because the units
of that algebra are not the points of the quantum group. The first two are now proved and the example is replaced. A second reading of the corrected text found five
smaller points, among them the limits of the version with Aut(Aₙ), a Lean statement weaker than its description, and a sentence on the
archimedean functor; these are corrected and were not read a third time.
