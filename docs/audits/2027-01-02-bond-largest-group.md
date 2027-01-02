# One rule for the group a bond is read on (2027-01-02)

Lean: [`QOU/Nuclear/BondLargestGroup.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/BondLargestGroup.lean)
and [`BraidKnotOctonion/StrandWalks.lean`](../../folio/quantum-observable-universe/lean/BraidKnotOctonion/StrandWalks.lean)
(no `sorry`; axioms `propext`, `Classical.choice`, `Quot.sound`). It continues
[the note of 2027-01-01](2027-01-01-bond-choices-cut.md), after the owner's "keep deriving. formalize and close gaps"
(2027-01-02 01:19:56Z). The result is `prop:bond-share-largest-group`, and the bond-share page states the one rule (owner
card tap 09:34:24Z, "Yes, and rewrite the page"). No table label or number changes. No measured value is used.

## Questions

`def:bond-share-is-contact-count` gives every bond the share 1/2. Two choices were left in it: that a bond is read on a
closed tetrahedron, and that a bond in no tetrahedron also has share 1/2.

1. Does anything force the tetrahedron?
2. What share does a bond in no tetrahedron have?

## Answer

Nothing proved so far forces it. But both choices follow, except for one bond, from a single rule that does not mention
a tetrahedron:

> Read a bond on a largest set of nucleons around it that are all bonded to each other, one two-state strand for each
> nucleon, with the lowest total spin.

| Largest set around the bond | Strands, total spin | Share |
|---|---|---|
| The two nucleons only | 2, spin 0 | 1 |
| A triangle | 3, spin 1/2 | 1/2 |
| A tetrahedron | 4, spin 0 | 1/2 |

So the share is 1/2 when the two nucleons have a common neighbour and 1 when they have none, at every q
(`share_of_group`, `bond_share_fcc`).

* **Why a triangle gives 1/2.** Three strands cannot close to the vacuum. Their lowest spin is 1/2, and three strands of
  spin 1/2 have the same module as four strands closed to the vacuum (`walks_succ_zero`).
* **No conflict between sets.** One bond can lie in a tetrahedron and in a triangle that is not part of a tetrahedron of
  the nucleus. Both give 1/2.
* **Why not the octahedron.** In the face-centred cubic lattice at most four sites are all neighbours of each other
  (`fcc_cliqueFree`), and every triangle lies in such a set of four (`fcc_triangle_extends`). Opposite corners of an
  octahedron are not bonded. So the rule gives a tetrahedron for every bond of the full lattice.

## Which nuclei are affected

In the production placement (`build_fcc_shell_ordering`), counted for every A from 2 to 300:

* bonds in no tetrahedron occur at almost every A: 295 of the 299. There are 11 of them at A = 12, 24
  at A = 40 and 43 at A = 208;
* bonds in no triangle occur only at A = 2, the single bond of the deuteron.

So the second choice, 1/2 on a bond in no tetrahedron, follows from the rule everywhere except in the deuteron. There
the rule gives 1. This count is about positions only.

## What is still a choice

* The rule. Other rules for the group use the same trace and give other numbers: the two nucleons alone give 1 on every
  bond, and an octahedron gives 2/5 (`share_six`).
* "Largest". A triangle inside a tetrahedron gives the same 1/2, so for a bond with a common neighbour the word does not
  matter. It matters only in that the pair alone is not used.
* The lowest spin. Three strands of spin 3/2 have share 0 (`share_three_high`).
* One strand for each nucleon, with no orientation. The [earlier note](2027-01-01-bond-choices-cut.md) explains why this
  is not reconciled with colour neutrality.
* The trace. On the single bond of the deuteron, the trace of a crossing on two open strands gives q³/(q² + 1), which is
  1/2 at q = 1. That is another reading, and it is not the one used here.
* One end for each bond. Pull request 22769 reads only complete quartets as closed and counts both ends. That is a
  different reading, and its note says that the two must not be combined on the bulk.

## Literature

The count `walks` is the multiplicity of a spin in a product of two-state strands, a ballot number: Temperley and Lieb,
Proc. R. Soc. A 322 (1971) 251; Jones, Invent. Math. 72 (1983) 1. That the face-centred cubic lattice is filled by
tetrahedra and octahedra, each triangle between one of each, is classical (Conway and Sloane, Sphere Packings, Lattices
and Groups). Nothing is claimed as new mathematics.
