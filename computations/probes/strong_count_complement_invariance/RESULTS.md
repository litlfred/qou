# Results: complement invariance of the strong cell counts

Run 2026-12-15 after the preregistration (commit ba76eb090). Script
`strong_count_complement_probe.py`, witness `strong-count-complement.witness.json`.
Runtime under a second. No deviation from the preregistration.

| Expectation | Outcome |
|---|---|
| H1: counts of P_Z equal counts of its complement, A = 2..40, every Z | **Holds**, 0 failures |
| H2: some (A, Z) with counts(P_Z) != counts(P_{A-Z}) | **Holds**, 376 of the pairs with Z < A/2 |
| N: the face predicate "exactly 1 proton" is complement invariant | **Fails as expected**, 770 labelings |

The asymmetric pairs start at A = 5 and cover almost every Z < A/2 above
that. Every cell type carries it (edge 376, face 375, tet 338, hinge 331).

## Reading

The counting functional is charge symmetric: swapping every label leaves each
cell count unchanged. The production strong part fails mirror symmetry only
because the placement fills the {(0,0,0), (1,1,0)} mod 2 sublattice first, and
no linear symmetry of the origin-centred cluster exchanges that sublattice
with its complement (every linear map fixes the class of the origin). So the
conjecture `conj:strong-charge-symmetric` is a statement about the placement,
not about the counting. The plain weight-space trace of any element of the
Hecke algebra is mirror symmetric for every unit q
(`QOU.Nuclear.HeckeWeightTraceMirror.jimbo_weight_trace_mirror_q`); the open
step is whether the strong part is such a trace rather than a placement count
or a pivotal trace.
