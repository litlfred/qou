# Four selected choices about the nuclear bond: what follows, what is left (2027-01-01)

Lean: [`QOU/Nuclear/BondShareClosedStrands.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/BondShareClosedStrands.lean)
and [`BraidKnotOctonion/CupCapTrace.lean`](../../folio/quantum-observable-universe/lean/BraidKnotOctonion/CupCapTrace.lean)
(no `sorry`; axioms `propext`, `Classical.choice`, `Quot.sound`). The bond-share page
states the smaller choice (owner card tap 20:43:24Z, "Also rewrite the bond-share page"), and the formula is
`prop:bond-share-closed-strands`. No table label or number changes. No measured value enters a proof, and no alternative is chosen by its miss.

| Choice | Result | What is left to choose |
|---|---|---|
| Bond share 1/2 at every contact | Cut down. The number and its independence of q and of the degree follow once the group of strands is fixed | The group: a closed tetrahedron, read by the plain trace. A bond in no tetrahedron stays open |
| One-cell edge share | Does not follow; on an edge in exactly one tetrahedron it is excluded for q ≠ 1 by that same reading | The whole rule |
| Turnback share | Does not follow; excluded for q ≠ 1 by that same reading. Its open-edge half also needs a bond word that the owner ruling of 2026-12-07 does not supply | The whole rule |
| Electron unit | Independent of the resistance ratios, by two models that differ only there | The unit |

## 1. The share of one bond on closed strands

Let 2(m + 1) two-state strands close to the vacuum. Their module M has rank Cat(m + 1), the number of planar pairings.
A bond on two strands is a cup after a cap, e = ∪ ∘ ∩, through the module M′ of the other 2m strands, of rank Cat(m),
and ∩ ∘ ∪ = d. The trace is cyclic, so tr_M(∪ ∘ ∩) = tr_M′(∩ ∘ ∪) = d · Cat(m). A full bond d · 1 has trace
d · Cat(m + 1). So the share s satisfies s · Cat(m + 1) = Cat(m) (`trace_cup_cap`, `share_eq_rank_ratio`), which is

  2(2m + 1) s = m + 2   (`share_closed`).

* Two strands give 1, four give 1/2, six give 2/5. The share falls towards 1/4 and never reaches it (`share_gt_quarter`).
* It is 1/2 exactly for four strands (`share_half_iff`). The parameter q has dropped out.
* A bond between strands that are not neighbours is carried there by a braid, which does not change the trace
  (`trace_conj`). So every bond of the group has the same share, whatever other bonds its two nucleons have. This
  gives the degree independence of `bond-share-is-contact-count`, also for bonds that close a cycle. It does not
  conflict with `bond-factor-tree-vs-cycle`: that is about the trace of a product of bonds, and this is about one
  bond at a time.

Main had the four-strand case, for the sum of the six bonds (`QuartetCellShareInvariant.share_half`). New are the
general formula, the statement that four is the only size that gives 1/2, and the single-bond version. The ranks
Cat(m + 1) and Cat(m) are hypotheses in the Lean; for four strands they are checked (`four_strands`).

## 2. Why this is a cut and not a derivation

In the face-centred cubic lattice every nearest-neighbour edge lies in exactly two tetrahedra
(`fcc_edge_in_two_tetrahedra`). Both give 1/2, so a bulk bond that is read on a tetrahedron has share 1/2 with no rule
for combining the two. The choice that is left is the group:

* The same edge also lies in two octahedra, and six strands would give 2/5. Reading a large nucleus as one closed
  group would give a share close to 1/4. These readings use the same trace and differ only in the group, so the trace
  does not pick the tetrahedron.
* One strand per corner is part of the choice. `BondPortNeutrality` proves that a bond of one *oriented* strand is not
  colour-neutral, and that the tetrahedron has no neutral orientation with one strand per bond. The strands here carry
  no orientation, and the two readings are not reconciled.
* A bond in no tetrahedron is not covered. Alone, it gives 1 (two strands), not 1/2. The row puts 1/2 there too, and
  that part stays a separate choice.

The port premises P1 and P2 force 1/4 in the bulk (`PortBudgetClash`), which is also the limit for a large closed group.
That is an observation, not a link that is proved.

## 3. The other two shares

For q > 0 and q ≠ 1, neither 1/[2] (`turnback_excluded`) nor q³/(q² + 1) (`oneCell_excluded`) is the four-strand
share. So the three rules are three different answers to one question: on which strands, and by which trace, is a bond
read? They are pairwise different
rules for q ≠ 1, though two of them can agree on some edges: the one-cell rule also gives 1/2 on an edge in two or more
tetrahedra, and the one-cell and turnback rules agree on an edge in at most one. The exclusions concern the edges
where a rule uses the excluded value.

* *Turnback.* 1/[2] is the Markov trace of the cup–cap on an open pair of strands. By `RuledBondShareTrace`, with the
  ruled bond word (the cup–cap on every bond) that reading gives 1/[2] on **every** edge. The turnback row has
  q³/(q² + 1), the trace of a crossing, on edges in at most one tetrahedron. That half is an extra premise.
* *One cell.* It uses the same crossing on open edges and 1/2 on the others, so it mixes two readings.

Making either row follow one reading throughout would change numbers and needs the owner.

## 4. The electron unit

`unit_independent`: if a pair current unit I₀² meets the choice with m_e ≠ 0, then for every c ≠ 1 the unit c · I₀²
gives the same resistance ratios (item 4 of `prop:spectral-loop-current-scale-bridge`) and fails the choice. So the
ratios do not imply it. This does not show that no later result can fix I₀². Main has nothing else that does.

## 5. Literature

The cup–cap factorisation and the Catalan rank are standard: Temperley and Lieb, Proc. R. Soc. A 322 (1971) 251;
Jones, Invent. Math. 72 (1983) 1; Kauffman, Topology 26 (1987) 395. The share s is the fraction of planar pairings of
2(m + 1) points that join two given neighbours, an elementary count. One web search on 2027-01-01 found no earlier use
as a nuclear bond share. Nothing is claimed as new mathematics.
