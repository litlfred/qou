# Mapping InChI to QOU objects: what an InChIKey fixes and what it cannot (2026-12-12)

Scope (a), Conditional ansatz. Preregistration `computations/probes/inchi_braid_map/PREREGISTRATION.md` was committed before the run; probe `inchi_braid_probe.py`, output `probe.out.txt`. Exact arithmetic (sympy), no float64, no measured value used. Nothing wired. Owner steer 2026-12-12: the map need not give a unique word per InChIKey; a class is acceptable.

## Literature
- InChI Trust, "About the InChI standard" (fetched 2026-12-12): InChI is an IUPAC/InChI Trust open standard; layers cover connectivity, tautomerism, isotopes, stereo, charge; InChIKey is a fixed 27-character condensed form (Pletnev, 2008); versions 1.06 (2020), 1.07 approved 2024, code on GitHub. The page gives no hash details.
- Heller et al., J. Cheminformatics 7:23 (2015), "InChI, the IUPAC International Chemical Identifier": InChIKey is SHA-256 of the InChI string, truncated and base-26 encoded; block 1 (14 characters) hashes the connectivity/formula layers, block 2 (8 characters) the stereo and isotopic layers, then one flag character (standard S), one version character, one protonation character. Quoted from memory of the paper, not re-fetched here; check before citing.
- Thistlethwaite 1988 / Kauffman: the Kauffman bracket of the alternating link of a plane graph is a Tutte polynomial evaluation (used below for the Tait-graph key; planar graphs only).
- Corpus: the valence rule "a bond uses one strand at each end, a nucleon has 3 strands" (`2026-12-05-port-cap-is-the-valence-budget.md`); edge = crossing in the Tait dictionary (`2026-12-05-tait-word-triangle-crossing.md`); the corpus builds no per-molecule word.

## Plain answers
- Is the InChIKey computable? Yes: a deterministic function of the structure (canonical numbering, then InChI string, then SHA-256, truncated). Same molecule in any atom order gives the same key (P1, 50 random orders on 14 molecules, all true).
- Can it give a braid word? Not directly: the key is a hash and cannot be inverted. The InChI string can be parsed back to the structure, with two losses below. So the route is key (lookup label) and InChI string (parse) to bond graph to word.
- What class does each layer fix? The map used (ansatz, not derived): atom = one strand of weight 3A (nucleon strands) and Z; a bond of order b = b band-generator crossings between the two atom strands.

| InChI layer | QOU counterpart | Status |
|---|---|---|
| formula | strand multiset (element, count) | clean |
| /i isotopic (incl. D, T) | mass number A, strand weight 3A | clean; verified H2, HD, D2, H2O, HDO, D2O (strand totals 6, 9, 12, 54, 57, 60) |
| /c connectivity | bond graph, hence a Tait graph / link class | clean up to graph isomorphism |
| /h hydrogens | leaf strands (explicit H) | clean |
| bond order | b crossings per bond | GAP: InChI has no bond order (N2 and CO both give /c1-2); inferred from standard valence |
| /q /p charge | charge weight | not tested, no counterpart built |
| /b /t /m /s stereo | crossing sign (q versus q^-1 mirror) | not tested; plausible but nothing in the corpus fixes the sign convention |

Class fixed: the InChI connectivity+formula block fixes the labelled bond graph up to isomorphism. The braid word is only fixed after choosing an edge order; different orders give words related by the band-generator moves, and the preregistered conjugacy-type invariants (exponent sum, permutation cycle type) are stable for all tested trees (50 orders each). The coarser, order-free class is the Tait-graph (Tutte) invariant, a quotient that loses information.

## Results (probe.out.txt)
| Test | Outcome |
|---|---|
| P1 InChI/InChIKey relabelling invariance | held for all 14 molecules |
| P2 InChI-only route equals structure route | held for 11 of 14; failed for CO (valence rule gives order 2, structure carries triple bond with charges; InChI has neither) and for benzene (arbitrary Kekule alternation versus aromatic order 1.5). D2O was a parser miss, fixed before the table, still reported |
| P3 word invariants over edge orders | held for trees and the diatomics; failed for cyclopropane (cycle type (3,6) not stable), as predicted; benzene held by accident of symmetry, not evidence |
| P4 key collisions | the (weights + Tutte) key collides on ethanol vs dimethyl ether (both trees, Tutte x^8, same weights). So the link-class alone is too coarse; the labelled graph is needed. InChIKey block 1 is shared by isotopologues (H2, HD, D2; H2O, HDO, D2O) by design |
| P5 | gaps listed above |

N2 maps to a bond of order 3: Tutte x + y + y^2, the Tait graph of the trefoil closure. This is the ansatz, a reading, not a result about nitrogen. A tree (water, ethanol) gives only an unknot with nugatory crossings; the information is in the weights and the graph, not the link.

## Proposed QOU-native key (Conditional, untested at scale)
K = (sorted strand weights (Z, A), canonical form of the bond multigraph with orders). Tutte polynomial is a derived invariant of K, not a replacement. InChIKey is a hash of the same data, so tabulating both is cheap; the hash adds nothing the string does not, and the 1-in-collision-rate question is irrelevant to QOU because K is not hashed.

## Open
1. Bond order and charge: needs either the InChI /q layer plus a rule, or a different source (SMILES/mol file); CO shows the valence heuristic is wrong where charge separation matters.
2. Edge-order canonicalisation for cyclic graphs (a Hamiltonian-cycle or InChI-numbering rule): P3 fails without one.
3. Whether stereo corresponds to the sign of a crossing: no corpus statement; would need preregistration.
4. Molecular beans and forces milestone `qou-bukc`: the beans mount is not available in this session, so no bean was created; links to add: diatomic constants (PR 13794), hydrogen lines (PR 13795), molecular colours, `qou-bukc`.

## Addendum: owner options 1-4 (probe2, preregistered addendum committed first)
Files: `computations/probes/inchi_braid_map/inchi_braid_probe2.py`, `probe2.out.txt`, `molecule_table.json`.
1. Lookup table written for H2, HD, D2, H2O, HDO, D2O, N2, CO, HCl: InChI, InChIKey, atoms, nucleon strands 3A, bond orders from the structure, charges (`molecule_table.json`).
2. Gaps: with bond order and charge from the structure (CO keeps its triple bond and the C-/O+ charges), and the edge order taken from the InChI canonical numbering (AuxInfo /N, then H by neighbour rank), the word is byte-identical over 50 random input relabellings for 11 of 12 molecules, including cyclopropane (which failed before). Benzene fails (23/50): its two Kekule structures give different orders on the same ring, so aromatic bonds need a convention (order 3/2 has no integer crossing count). A first version of this test was vacuous for molecules where my code returned no order (None equals None); I caught it before reporting and fixed the order construction. The 50/50 results above are from the fixed run.
3. Stereo: (R)/(S)-2-butanol and L/D-alanine have equal connectivity and /h blocks, equal InChIKey block 1, different /m flag and block 2. The unsigned graph word is identical for both, so the graph cannot tell enantiomers. Sign rule (crossing sign at the stereocentre from /t, flipped by /m) separates them but is read from the label it is meant to explain: definitional, no independent content. No corpus rule fixes the sign convention. Scope (a), negative as a derivation.
4. Graph-to-link check (Kauffman bracket by exact state sum on the Tait graph): bond order 1 gives -A^3 (kink, one term); order 2 gives -A^4 - A^-4 (Hopf link); order 3 gives A^-7 - A^-3 - A^5 (trefoil). All three predictions held. This checks the dictionary only, not any statement about N2, H2 or the deuteron.

## Addendum 2: aromatic convention (probe3)
Preregistered first. Convention: weight 3 for aromatic bonds, 2b for other bonds (doubled scale). Benzene and toluene words identical over 50 relabellings (50/50 each), and all other tested molecules stay 50/50. Cost, as predicted: every non-aromatic crossing count doubles (N2 becomes 6), so the b-crossings reading and the trefoil dictionary of Q4 hold only on the undoubled scale. It is a convention choice, not a derivation; the alternative (unordered pair of Kekule words) was not tested.

## Addendum 3: is the labelled graph a complete key? (probe4)
Preregistered first. 34 molecules (isomers of C4H10O, C5H12, C4H8, C3H6O, plus isotopologues). InChIKey block 1 gives 28 classes, the labelled bond graph with orders and weights (K2) gives 32, the link-class key (weights + Tutte, K3) gives 18. P-K1 held: K2 never merges what block 1 separates, and splits only the two isotopologue families (H2/HD/D2, H2O/HDO/D2O), which block 1 merges by design. P-K2 held: K3 is strictly coarser; five collision groups, e.g. seven C4H10O isomers share one K3 key. cis/trans-2-butene collide under K2 and under block 1, as expected (stereo lives in block 2). So the labelled graph is as discriminating as the InChI connectivity block plus isotopes, on this set of 34; the link class is not a usable key.

## Addendum 4: derivation attempt (owner "try derive"; probe5)
D1, bond order. From the two corpus statements "a bond uses one strand at each end" (`BondPortNeutrality`) and "edge = crossing" (Tait dictionary), a bond of order b joins b strand pairs and so is b parallel edges, i.e. b crossings. This turns the "b crossings" ansatz into a consequence of those two rules, provided a double or triple bond is read as b separate strand-pair bonds, which is the ansatz's one remaining content (InChI itself has no bond order).
D2, stereo. A graph has no chirality (enantiomer words are equal, shown earlier). What a stereocentre adds is the cyclic order of its four neighbours, i.e. a rotation system; graph plus rotation system is a ribbon graph, which determines a link diagram, and reversing all cyclic orders is the mirror (the q to q^-1 bar involution on the diagram). Test (preregistered): the parity of the permutation taking the stored neighbour order to the InChI canonical neighbour order. Held for five single-centre molecules (2-butanol, alanine, 1-phenylethanol, lactic acid, CHFClBr): the parity is invariant over 50 relabellings, opposite for the two enantiomers, and parity times the /m sign is the same constant for all five, so the /m flag is a function of this parity with one molecule-independent convention.
Scope and limits: single stereocentres only; multi-centre molecules (where /t signs and /s interact) and double-bond stereo /b are untested. This says what datum the /t layer corresponds to (a rotation system, mirror = reversal). It does not derive the sign of any crossing from the label, and it assigns no braid-word sign to a stereocentre: that step still needs a rule fixing how a rotation system becomes a link diagram on molecular graphs, and the corpus has none.
