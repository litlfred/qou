# Preregistration: InChI layers to a QOU object (2026-12-12)

Scope (a), Conditional ansatz. Written before `inchi_braid_probe.py` was run. Nothing wired. No measured value enters any proof.

Object: for a standard InChI string, an atom-level bond multigraph with strand weights, and a candidate braid word in B_n (n = number of atoms, heavy and explicit hydrogen).
Ansatz (not derived): atom = one strand carrying (Z, A, 3A nucleon strands); bond of order b between atoms i, j = b crossings; word = product over a deterministic edge order.

Tests (molecules H2, HD, D2, H2O, N2, CO, HCl, plus CH4 and C2H4 and ethanol as non-diatomic checks):
- P1 Relabelling invariance: for 50 random atom permutations of the SMILES, the standard InChI and InChIKey are identical (InChI canonicalisation works).
- P2 Parsing: the object built from the InChI string alone equals the one built from the structure, up to graph isomorphism (networkx, labelled by element and isotope).
- P3 Word invariance: for every random relabelling the words are conjugate-invariant under the chosen invariants (permutation cycle type, exponent sum, reduced Burau trace at q = 2 in exact rationals). Expected: holds for paths and trees; may fail for graphs with cycles because the edge order is not canonical. A failure is reported, not repaired.
- P4 Key sufficiency: the InChIKey cannot recover the object (one-way hash). Count InChI-distinct molecules in the set that share the same graph invariant (collisions of the QOU key); expected 0 on this set except isotopologues which share a graph and differ in weights.
- P5 Layer gaps: bond order is absent from /c (N2 and CO both give /c1-2); stereo /t /b /m /s have no braid counterpart in the ansatz (listed as gap, not tested).

## Addendum 2026-12-12 (written before `inchi_braid_probe2.py` was run)
- Q1 Table: standard InChI and InChIKey plus strand weights for H2, HD, D2, H2O, HDO, D2O, N2, CO, HCl, written to `molecule_table.json`.
- Q2 Fix gaps. (a) Bond order and charge taken from the structure, not from valence: P2' = structure-route equals the InChI-string-plus-structure-orders route for all molecules including CO and benzene (benzene via Kekule orders; expected to need a convention, reported). (b) Edge order for cyclic graphs: use the InChI canonical numbering from AuxInfo. P3' = the word is byte-identical over 50 random relabellings of the input, for every molecule including cyclopropane and benzene. Expected to hold, since InChI canonicalisation is deterministic.
- Q3 Stereo: for (R)- and (S)-2-butanol and L/D-alanine, /t and /m differ and the connectivity block is equal. Ansatz: crossing sign at a stereocentre = sign from /t parity, flipped by /m. Prediction: enantiomer words are related by inverting those signs, and the unsigned graph word cannot tell them apart. Expected to be definitional (circular: the sign is read from the label it is meant to explain); the result is reported as such, not as a derivation.
- Q4 Link check: compute the Kauffman bracket of the alternating link with Tait graph = bond multigraph (state sum, exact sympy). Prediction: bond order 1 gives a kink (one term), 2 gives the Hopf link (-A^4 - A^-4), 3 gives the trefoil (A^-7 - A^-3 - A^5 or its mirror), all up to the framing factor +-A^(3k). This checks the graph-to-link dictionary only, not any statement about N2.

## Addendum 2 (before `inchi_braid_probe3.py` is run): aromatic convention
Candidate: weight w = 2b for Kekule bonds, w = 3 for aromatic bonds (RDKit aromatic flag, no Kekulisation), so benzene has a Kekule-independent integer word. P-A1: benzene word identical over 50 relabellings (expected yes: no alternation left). P-A2: all other test molecules still identical (expected yes). P-A3: the convention doubles every non-aromatic crossing count (N2 becomes 6 crossings, no longer the trefoil Tait graph); expected, reported as the cost. Stated as a convention choice, not a derivation; the alternative (weight b with an unordered pair of Kekule words) is not tested.
