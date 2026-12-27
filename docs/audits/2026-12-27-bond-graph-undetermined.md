# Which pairs of nucleons in a nucleus are bonded?

Bean `qou-v0yw`. The July audit (`2026-07-11-eigenfunction-weight-kernel-link-and-wn-derive-or-refute.md`) found the energy of a bond but not the graph: which pairs are bonded.

**Answer.** The rules on hand do not determine the graph. For identical nucleons, no rule that treats them alike can name it. The two selection rules on hand fix the number of bonds, but not the graph and not the number of triangles.

Lean: `folio/quantum-observable-universe/lean/QOU/Nuclear/BondGraphUndetermined.lean`, no measured value. No paper text and no scored value was changed.

## 1. Data that treat like nucleons alike

The shape, a trace and an energy of a nucleus do not change when two like nucleons are exchanged. Suppose a bond weight `w(i, j)` is computed from such data only. Then it has the same symmetry, and:

- All pairs of the same two kinds have one weight (`weight_const_two_kinds`). With protons and neutrons there are three weights: pp, nn and pn.
- If all nucleons are treated alike, the graph joins **all pairs or none** (`graph_all_or_none`).
- If a nucleon is bonded to one neutron, it is bonded to every other neutron (`degree_of_invariant`). So a limit on the bonds of each nucleon cannot hold in a large nucleus.
- The sum of the weights is one number times the number of pairs (`sum_of_invariant`).

This is in line with the two failures of July. The confinement program uses symmetric data, so it cannot select pairs. The chain does select pairs, but by the order in which the nucleons are written, and that order has no meaning for identical nucleons.

It also says how to read the count of bean `qou-h7mh`. There all pairs have the same operator. Its `3A/2` on closed shells is a sum over all pairs. It is **not** a graph with three bonds at each nucleon.

A graph can therefore only belong to an arrangement of the nucleons in space, not to the nucleus. For each arrangement, the pairs that touch are well defined. A nucleus is a state over arrangements, and the number of touching pairs has a mean value in it.

## 2. Two selection rules, and why they are not enough

| Rule | First tie | Bonds | Triangles |
|---|---|---|---|
| At most three bonds for each nucleon (one for each quark strand), and as many as possible | `A = 6`: prism and `K₃,₃` | 9 and 9 | 2 and 0 |
| Touching places in the packed network, as many contacts as possible | `A = 5`: pyramid on a square, and tetrahedron with a fifth nucleon at an edge | 8 and 8 | 4 and 5 |

- The first line is `valence_tie`. Nine is the greatest number for six nucleons, by `NucleusBondValence`.
- The second line is `contact_tie`. Eight is the greatest number for five places: nine contacts would need two different places that both touch the same three touching places, and in this network there is only one (`no_nine_contacts`).
- That there is no tie for fewer nucleons is by hand, not in Lean.

So the audit's rule, take the most contacts, fixes the number of bonds. It does not fix the graph. Two consequences:

- An energy that counts equal bonds is well defined under either rule.
- An energy with a separate term for triples of nucleons is not. The two graphs differ in the number of triangles, so a further rule is needed. If the energy of a triangle is included in the maximum, it breaks these two ties, but then its value matters, and it is not derived.

The two rules also disagree with each other. A place in the packed network touches twelve others, and the first rule allows three bonds.

## 3. What is still open

- **The state over arrangements.** It needs the energy of motion and the plain pressure between touching nucleons. The energy thread has both as open quantities. With them, the mean number of contacts could be computed without choosing a graph.
- **Which rule is right,** three bonds or all touching places.

The bean asked for the graph, or a proof that it is left open. Under the rules above it is left open. A new postulate about places could change this.

## 4. Literature

For hard balls with a short attraction, Arkus, Manoharan and Brenner (Phys. Rev. Lett. 103, 118303, 2009) list the clusters with the most contacts. They report that the number of tied clusters grows exponentially up to nine balls. There the places are free, and five balls reach nine contacts. Here the places are in the packed network and five reach eight. I read only the abstract page.
