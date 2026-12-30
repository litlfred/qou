# Do independent strands always split?

Question (Carl, 2026-12-29, 15:28 UTC): "how do we say categorically with out letters... that we can
split the strands alayws (e.g. agreoss Homs and duals?)". On the card "Require the fundamental strands
to be independent?" he tapped "Prove it, don't require it yet".

## Answer

Two families of strands are *independent* when every process from products of the first to
products of the second passes through the empty strand, in one way. This holds **exactly when** every
process on mixed products splits: Hom(X⊗Y, X'⊗Y') = Hom(X, X') ⊗ Hom(Y, Y').

Lean: `MathlibExt/StrandsSplit.lean` (`strands_split`, `separated_strands`, `split_three`) and
`MathlibExt/StrandsSplitSimple.lean` (`simple_strands_split`). Axioms used: `propext`,
`Classical.choice`, `Quot.sound`. Pages: `def:independent-strands`, `prop:strands-split`,
`prop:independent-strands-meet`, `prop:simple-strands-split`, `rem:strands-split-scope`.

## What changed against the first sketch

| First sketch | Result |
|---|---|
| The splitting needs duals and one crossing | Duals only. The crossing is needed only to sort a mixed product into X⊗Y |
| Some flatness or freeness over a general ring | None for the theorem. The tensor product is over R, and R = End(∅) is the intended case. Freeness matters when one checks the condition in a model of modules |
| "No force between V and W" is a separate condition | It follows, up to a phase, if the endomorphisms of V are the scalars. With volume forms of degree 2 and 3 the phase is 1 as well |
| Pairs are enough for three strands | Not in general: L₃ = L₁⊗L₂. It is enough if L counts its own copies, as the hypercharge line does |

The word: `def:strand-sector` already calls two sectors *independent* when they are transparent to each
other and share only the vacuum. That is a different condition. On 2026-12-29 at 15:57 UTC Carl chose "Define in Vol. I, require in Vol. II", so *independent strands* now has the definition above, in Lean `Separated`, and the older term stays for sectors that are also transparent.

## Where the paper is concerned

- `rem:sm-fc-assumptions` lists as assumed that V and W meet by a scalar and that their sectors share
  only the vacuum. Both follow from one assumption, that V and W are independent, if their endomorphisms
  are the scalars. Conversely, with simple objects, sharing only the vacuum gives independence.
- `def:standard-model-sectors` asks for independence in pairs. With simple objects and its condition on
  L (read for products of L and L*), the three sectors then split at once.
- `prop:sm-pair-terms` and `prop:sm-constituents-complete` do not use splitting silently. Their proofs
  use transparency and sorting only.
- The finite weight model (`QFaithfulWitness`, `FlavouredWitness`): the weights of V and of W lie in
  different planes of the lattice, so only weight zero is shared and the two are independent. (By hand.)

## Which fundamental strands can V and W build?

This uses the draft definition on branch `claude/one-noether-axiom-2026-12-29`
(`MathlibExt/FundamentalStrand.lean`): a volume form of degree k ≥ 2 with N0, W2 and W3. The guess was:
only V, W and W*.

**True for the quantum groups at generic q.** Let the strands be modules of SU_q(2) × SU_q(3) with
semisimple modules of the classical dimensions. The Lean on that branch shows that a fundamental strand
of rank at least three has rank three and is not its own antistrand. The modules of rank at most three
are sums of the trivial module, V, Sym²V, W and W*.

| Rank | Modules | Why excluded |
|---|---|---|
| 0, 1 | 0, ∅ | no chirality |
| 2 | ∅², **V** | ∅² has no chirality |
| 3 | ∅³, V⊕∅, Sym²V, **W**, **W*** | the first three are their own antistrands |

Status: by hand, from the cited Lean and the classical dimensions. Not in Lean as one theorem.

**False from the axioms alone.** Two examples.

1. *V⊗J with J a line, J⊗J = ∅, that does not braid with V and crosses itself by 1 or −1.* It has degree two and satisfies the axioms when V does. It is
   neither V nor V*, and it is not independent of V, since (V⊗J)⊗(V⊗J) = V⊗V.
2. *Sym²V⊗J with J a line, J⊗J⊗J = ∅, that does not braid with V.* It has rank three, so it is
   bigger than V, and it is not its own antistrand. If one crossing of J with itself is ω, with
   ω³ = 1, its crossing value is c = −q⁻²ω and one turn is s = q⁴ω, so (−c)²s = 1.
   Its volume form is the invariant form of degree three on Sym²V. The ring of first derivatives has the
   relations x₊x₀ = a x₀x₊, x₀x₋ = a x₋x₀, x₊x₋ = x₋x₊ + b x₀², with a a power of q. The one overlap
   x₊x₀x₋ resolves, both ways to a²x₋x₀x₊ + ab x₀³, so the ring is an iterated Ore extension and is
   Noetherian over a Noetherian ring.

In the second example W = Sym²V⊗J is secretly made of V: W⊗W* = Sym²V⊗Sym²V lies in ⟨V⟩. So "V and W are
fundamental strands and W is bigger than V" does not imply that they are independent.

An exact computation at q = 4 (`docs/audits/scripts/2026-12-29-sym2-volume-form.py`) confirms for Sym²V:
one form of degree three with crossing value −q⁻², none of degree four, (−c)²s = 1, and the
derivative ring has ranks 6, 10, 15 in degrees 2, 3, 4, like polynomials in three variables. The line J is
added by hand. The conditions N1, W0 and W1 on the whole universe are not checked for either example.

In the finite weight model the guess fails for another reason: there V is a sum of two lines, and for
example the weights ±(w₀−w₁) inside W⊗W* give a strand of rank two built from W alone.

## Literature

The splitting of a braided category into commuting parts that share only the unit is standard for
semisimple categories over a field: Müger, *On the structure of modular categories* (Proc. London Math.
Soc. 87 (2003), arXiv:math/0201017), and Drinfeld, Gelaki, Nikshych, Ostrik, *On braided fusion
categories I* (Selecta Math. 16 (2010), arXiv:0906.0620). The version here needs no field, no
semisimplicity and no transparency.
