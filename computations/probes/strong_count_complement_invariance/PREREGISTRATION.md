# Preregistration: complement invariance of the strong cell counts

Date: 2026-12-15. Written and pushed before the probe first runs.
Conjecture in scope: `conj:strong-charge-symmetric`. Bean context: charge-symmetry
thread (PR #14961, issue #14960).

## Question

The production strong part (`strong_contact_budget_mev`, `evaluate` in
`computations/tetrahedral_3d_simplicial_binding.py`) is a sum over cells of the
FCC shell complex: unlike edges, faces with 1 or 2 protons, tetrahedra with
exactly 2 protons, hinges whose two tetrahedra each hold exactly 2 protons.
Each cell predicate reads only the like/unlike pattern, so it should be
invariant under swapping every proton label with a neutron label. If so, the
only source of mirror asymmetry is the placement (which sites get protons),
not the counting.

The probe uses integer cell counts keyed by radical id only. No physical
constant, mass or measured value enters.

## Inputs

`build_fcc_shell_ordering` and `precompute_complex_for_a` from the producer,
for A = 2..40. Labelings: the production placement P_Z (first Z sites of
p_pref + n_pref), for every Z = 0..A, and its complement.

## Expectations (fixed before the run)

- **H1 (complement invariance, expected TRUE):** for every A in 2..40 and
  every Z, the four count multisets (edge unlike, face, tet, hinge) of P_Z
  equal those of its complement, exactly.
- **H2 (placement asymmetry, expected TRUE for some pair):** there is at least
  one (A, Z) with counts(P_Z) != counts(P_{A-Z}). The probe reports every
  such pair and which cell types differ. No prediction about which types.
- **N (negative control, expected to FAIL):** a predicate that is not
  label-symmetric (faces with exactly 1 proton) is NOT complement invariant
  for some (A, Z).

## Reading

H1 true and H2 true: the counting functional is charge symmetric, and the
conjecture is exactly a statement about the placement. H1 false: the counting
itself breaks charge symmetry; report the cell and stop.
