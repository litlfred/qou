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
