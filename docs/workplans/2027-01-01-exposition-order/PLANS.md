# Three plans, from light to deep

**Proposal only.** The [map and the knots](README.md) come first. Numbers are for `main` at `12e700358a` and come from a simulation on the list of references.

## Decided by the owner, by card, 2027-01-01

- **Plan A: yes.** Plan B later, each step on a card first.
- The chapter on observation goes to Volume 0, with [new opening texts](OBSERVATION.md) that the owner sees first. #21687 carries the move, with its two other moves.
- `def:fixed-strand-q-ilp` and its pages move next to the decays they describe.
- Comparison with experiment: a list first, then the move. This is a job of its own after plan A.

Order: the opening texts, then #21687, then the moves of plan A that touch the same chapters. Corrections of citations do not wait.

## What changed in plan A when the work began

1. **The 17 references to the glossary stay** and are no longer counted. The owner ruled on 2026-12-03 that a glossary term linked to an outside knowledge graph gives no "used before defined" warning.
2. **Six references that I had called "only a pointer" or "not used" are real,** found by reading each one: `prop:colour-ladder-massive-kenyon-chain` (on `prop:kron-reduction` and `def:electrical-network`), `prop:reeb-derivation-weights`, `prop:formal-group-law-comultiplication`, `def:covariant-q-laplacian` and `thm:lattice-weight-cut`. They stay, and each needs a small move: [the list](MORE-MOVES.md).
3. **In Volume 2 some pointers carry a condition.** Example: the words for the W and Z bosons are "conditional on" an identification. Removing such a reference would hide the condition, so it stays. 17 references in Volume 2 can go; the others are in [the list of moves](MORE-MOVES.md).
4. **Main gained five new forward references** on the day of the count. They are added to the list: two from `prf:rosso-jones-hecke-canonical-bilinear-form`, and one each from `prop:braid-jones-ratio-writhe-and-gram-invariance`, `prop:charged-shells-shape-factor` and `prop:pachner-pentagon-borromean`.
5. First requests: #22602 (two results on Hecke algebras to *Braids and Knots*) and #22615 (26 citations, 141 → 118 forward references between chapters).
6. [The two lemmas are written out](LEMMAS.md).

## Proposal: a warning when a new forward reference appears

Without it, the order decays again: main gained five in one day.

- **What:** one new script, `scripts/forward-reference-diff.py`. It compares a request with main and lists only the forward references between chapters that the request adds.
- **Which references:** those of definitions, statements, proofs and algorithms. References to the glossary are left out.
- **Result:** a warning only. It never stops a merge. One line, for example: `forward references between chapters: 118 -> 119, new: prop:a -> prop:b`.
- **Where:** in `scripts/paper-preflight.sh`, which runs before every merge.

Nothing is built. The owner decides.

## Recommendation

**Do plan A now. Then take plan B in small steps. Do not do plan C.**

- A removes every logical forward reference and the loop, and changes almost no addresses.
- B makes the three largest chapters readable and puts the small Standard Model guides together. It also gives the new strand theorems a place of their own in Volume 0.
- C gives no better order than B by this measure. It needs more moves, changes the identifier of 2647 blocks, and would undo the volume numbers the owner fixed on 2026-12-29. Its two good ideas, *general theory first* and *the Standard Model is an instance*, fit inside B.

## Side by side

| | A. Repair | B. Repair, split, merge | C. New spine |
|---|---|---|---|
| Volumes | as today | as today | five, renumbered I to V |
| Chapters in Volumes 0 to 2 (today 33) | 33 | 28, and 2 new ones on strands | 29, and 2 new ones on strands |
| Statements to move | 67 | at least 72 | at least 83 |
| Logical forward references left | 0 | 0 | 0 |
| Blocks that change volume | 13 | about 29 | about 2647 |
| References whose volume prefix changes | about 51 | about 350 | about 4300 |
| Open requests in the way | 5 | 37 touch a chapter that is split or merged | 48 touch a chapter that is split, merged or renumbered |
| Conflict with a ruling | one page group, [see 2e](README.md#2e-found-on-the-way-for-the-owner) | the chapter lists of Volumes 0, 1 and 2 | volume numbers, titles and chapter lists |

The open requests were counted on 2027-01-01: 274 open, 76 of them touching the pages of the five volumes. The moves for B and C are minimums from the same calculation as for A; a hand check like the one for A has not been made.

## What happens to names and addresses

| | Move inside a volume | Move to another volume |
|---|---|---|
| Label (`def:...`) | same | same |
| Permanent identifier, `papers/<volume>/blocks/<label>` | same | **changes** |
| Links inside the volume, `#label` | same | must gain or lose the volume name |
| Links from other volumes, `<volume>:label` | same | **must be rewritten** |
| Files and the data page, `<volume>/kg/<chapter>/<block>.jsonld` | changes with the folder | changes |
| PDF of a chapter | the block moves to the other PDF | the same |
| Lean declaration | same | same |

No redirect for old block addresses was found on the built site. The "page not found" page only tries other languages. So a small list of old and new identifiers should come with every move between volumes. [The move ledger](../../reorganization-map.md) already records moves and can hold it.

## Plan A. Repair

Contents: volumes, chapters and sections as today. The 67 moves are listed in [the knots, 2c](README.md#2c-statements-to-move-67). Each chapter gets an opening line: *Needs ... Gives ...*.

Order of work. Each line is one small request, in this order, each after the owner's tap where pages move.

| Step | What | Size |
|---|---|---|
| A1 | Correct citations, Volume 0 | 29 references |
| A2 | Correct citations, Volume 1 | 18 references |
| A3 | Correct citations, Volume 2 | 41 references |
| A4 | The two small lemmas that the moves rely on | 2 lemmas |
| A5 | Volume 0: Hecke basics before Schur–Weyl, and the rest | 12 statements |
| A6 | Volume 1 | 8 statements |
| A7 | Opening of Volume 2: Particles, and Knots, Particles, Confinement | 31 statements |
| A8 | Mass and nuclear chapters | 9 statements |
| A9 | Chemistry, cell expansion, initial conditions | 7 statements |
| A10 | Declare the 20 uses the text makes and `uses` does not list | 20 references |
| A11 | Opening lines, one volume per request | 33 chapters |

A1 to A3 change no wording of a statement. A4 changes proofs, so it needs the owner's approval as a math request.

**Requests to land first:** #22488, #22561, #22487, and the drafts #21682 and #21687. Draft #21682 would move the observation chapter to Volume 0, and #21674 would move general results on gravity and chance to the aether chapter. Both change the map, so the owner's wish on them should be known before A9.

## Plan B. Repair, split, merge

Everything in A, and:

| Change | Why |
|---|---|
| Split **Quantum Observable Universes** (664 blocks) in two: the axioms, strands, Schur–Weyl and trace (391); calculus and action (273) | The cut is clean: the first part never uses the second |
| Split **Post-Wall Archimedean Period** (546): the passage to real numbers (239); lepton tower and binding (307) | Only 3 references cross the wrong way |
| Split **Nuclear Interactions** (516): operator selection and binding (257); beta decay, shells and stability (259) | 7 references cross the wrong way |
| Merge **Forces and Charges, One Generation, QED, QCD, The Weak Force** into one chapter, *The Standard Model* (64) | Five short guides with one idea. The sections on what the axioms leave out and on going beyond them come last; the five reading guides become one opening, [as in the sample](SAMPLE.md) |
| Merge **Organic Chemistry** into *Molecules*; **Gravity** with *Stochastic Mechanics*; **Stokes Data** into *q-Geometry*; **Valuations** into *Models* | Small chapters that lean on their neighbour |
| Put **Models** after *Braids and Knots* and *Networks* | It uses both |
| New chapters in Volume 0: **One Strand of Degree k**, and **Several Strands and Lines** | The results now proved in Lean for every degree. They are filled by the open requests, not by this plan |

**What the chapter *Several Strands and Lines* would hold.** The session that writes the Lean files proposes four results, for strands of any degrees: the universe built from a list of strands and lines; each strand keeps its degree in it; the exterior states of a sum of two strands; and when the odd part is the dual of the even part. By its own account they use only definitions of Volume 0, and no mass, length or geometry. So the chapter can stand in Volume 0, and the Standard Model axioms then cite it backward. They are Lean drafts today (#22551, #22564, #22565). No page exists, and each page needs the owner's card first. One clause of the Standard Model definition, that every object with a dual lies in the sector of the three strands, is not yet proved for the built universe.

Volume 2 still opens with its definitions, as ruled. Full list: [contents under plan B](CONTENTS-B.md).

Order of work after A: the merge of the Standard Model guides; the clean split of Quantum Observable Universes; the other two splits; the small merges; the strand chapters when their requests have landed.

## Plan C. The general strand first, five volumes

This is the spine suggested by the swarm manager, tested. I General theory; II the Standard Model as the instance; III geometry and mass; IV nuclei, molecules, chemistry; V empirics. Full list: [contents under plan C](CONTENTS-C.md).

What the test shows:

- **The Standard Model chapters can stand before geometry**: axioms, charges and one generation use none of it, and the eightfold way uses 5 references.
- **Knots, Particles, and Confinement cannot.** It uses geometry 30 times. Kept in volume II it would raise the moves from 83 to 99, so the list puts it in volume III, just before the mass chapters.
- **The Mass Endomorphism splits.** Its algebra (294 blocks) belongs to the general theory; the complex volume (58 blocks) to geometry.
- **Measured values only in Empirics.** Today about 100 blocks outside Empirics and the annexes compare with a measurement (found by searching for σ comparisons and data sources, so the count is rough). Most are remarks and connecting text. Moving those comparisons is worth doing under any plan, as its own job.

Order of work, if chosen: plan A first, then B, then the change of volumes in one request per chapter, with a freeze on other page work.

## Three short paths for readers

These are lists of today's sections. They can be added to the introduction without moving anything. "Steps out" counts the logical references that leave the path.

**A topologist** (12 sections, about 47 000 words without proofs, 41 steps out)

1. Quantum Universes: *rigid monoidal categories*; *closed diagrams, traces and observers*
2. Dynamics of the Vacuum: *braid relations and the Hecke relation*
3. Quantum Observable Universes: *vectors, Schur–Weyl duality*; *braiding, the Jones–Markov trace and the vertex operator*
4. Braids and Knots: *the braid action*; *Markov trace axioms and the bar involution*; *Hecke normal form, braid closure*; *trefoil representations* (the closed-braid section)
5. q-Geometry: *ideal tetrahedra and hyperbolic volume*; *gluing equations, shape fields and knot volumes*
6. Stokes Data: *the tetrahedron index and the Stokes constants of 4_1 and 5_2*

**A physicist who wants the Standard Model** (31 sections, about 73 000 words without proofs, 85 steps out)

1. Introduction: *for physicists*
2. Quantum Universes: *the quantum universe*
3. Dynamics of the Vacuum: *forces, sectors and exterior states*
4. Forces and Charges: the first five sections
5. Particles: *how to read this chapter*; *notation*; *the photon*; *leptons*; *quarks and gluons*; *the weak bosons and the Higgs*; *hadrons*
6. QED, QCD and The Weak Force: all but *in this paper* and *further reading*
7. One Generation: the first four sections
8. The Eightfold Way: *flavour from braiding*; *the meson octet*

**A reader who wants only the comparison with experiment** (8 sections, about 23 000 words, 6 steps out)

1. Introduction: *key results*
2. Predicted Particle Spectra: *reading the model over the real numbers*
3. Physical Observations: *the aether consistency window*; *mass predictions: methodology and validation*; *precision tests*
4. Pre-Registered Predictions and Falsifiers: *protocol*; *epistemic boundary and falsification summary*
5. Annex, Standard Model Interface: *the 26 parameters*

The second path is long because the Particles chapter is long. After plan B it gets shorter: the five guides become one chapter.
