# Route 2 bridge: from nucleon classes to edge labels of an octahedral cell (2026-12-05)

Beans `qou-h1e0`, `qou-brng`; follows `2026-12-05-octahedral-turaev-viro-weight.md`, which left "which edge
labels a nucleon pair carries" as the open bridge. Owner card 2026-12-05 (option A). Blind: no AME2020 or
other measured value anywhere; nothing wired. Preregistration (commit `955e77fea`, before the run):
`computations/probes/octahedral_coset_labels/PREREGISTRATION.md`.

**Result: structure Derived; the rule from class pair to label stays Open.**

## Derived (Lean, `QOU/Nuclear/OctahedronCosetClasses.lean`; lean-direct exit 0)
- `cls_opposite`: opposite corners of an octahedron lie in the same sublattice class (`p mod 2`).
- `cls_ne_of_ne_axis`: corners on different axes lie in different classes.
- So an octahedron has three classes, two corners each, 12 edges joining different classes, and every
  face carries one edge of each class pair. Any labelling rule by end classes gives at most three
  labels x (AB), y (AC), z (BC), four edges each.
- `three_classes_have_one_pair_of_each_kind`: reading the four classes as the four spin-isospin states of
  a quartet, any three distinct states contain exactly one pair differing in spin only, one in isospin
  only, one in both. Every octahedron therefore sees one pair of each kind.

## Computed (probe, 60 dps, proton pin; all preregistered predictions held)
All 11 admissible label triples with doubled labels in {0,1,2}: Q1 modulus equal on the three diagonals
(0 violations; signs agree too), Q2 `Z_same = (d_x d_y)^-2` exact (0 violations), Q3 symmetric under
permuting (x,y,z) (0 violations). Examples: Z_oct(0,y,y) = d_y^-2; Z_oct(2,2,2) = 0.0175508 (the uniform
spin-1 cell already on file). Full table in `octahedral-coset-labels.witness.json`.

## Open
Which triple is the nuclear one. A spin-1/2 pair couples to spin 0 or 1, but two distinct class states
are generally not an eigenstate of pair spin, so mapping a class pair to a single SU_q(2) label needs a
rule (symmetrise, antisymmetrise, or a different group than SU_q(2) for the spin-isospin quartet). The
corpus has none, and picking the triple that gives the larger weight would be selection against the
target. Route 2 therefore still supplies no weight. The next derivable step is to state the rule from the
quartet's own group (SU(4) supermultiplet) and ask whether an SU_q(2) label can carry it.
