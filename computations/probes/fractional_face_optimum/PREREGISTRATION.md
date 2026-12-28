# Preregistration: the exact fractional face optimum against production's face mass

2026-12-27, written before any code. Bean qou-6ldx. Follows
`computations/probes/fractional_face_capacity/` (PR 20703), which left one item open: the bound
`U` there is an upper bound, not the fractional optimum, so `P ≤ U` does not show that a
fractional placement carries production's face mass `P`.

## The linear programme (same reading as PR 20703)

On production's cluster, with its contact graph and its triangular faces:

    maximise   Σ_f y_f
    subject to y_f ≤ x_e        for each face f and each of its three bonds e,
               Σ_{e ∋ v} x_e ≤ 3 for each nucleon v,
               0 ≤ x_e ≤ 1,  0 ≤ y_f ≤ 1.

Call its optimum `LP*`. It is solved exactly over the rationals with the repository's exact
two-phase simplex (`computations/exact_lp.py`, `bounded_lp_min`), which checks its own primal
and dual certificate in ℚ. The probe records the primal, the dual and the gap. `P` is the exact
sum of cube roots from PR 20703, compared with `LP*` in exact arithmetic.

Nuclei: ²H, ⁴He, ⁸Be, ¹²C, ¹⁶O, ²⁰Ne, ⁴⁰Ca. ⁴⁰Ca has 306 variables, and the dense rational
tableau may not finish within the time budget. If it does not, it is reported as not computed,
not guessed.

## Predictions

- **E1 (the test).** `LP* ≥ P` at every nucleus computed: some fractional placement carries at
  least production's face mass.
- **E2.** `LP* < U` at ⁸Be and every heavier nucleus computed: the bound of PR 20703 is not
  tight.
- **E3.** `LP* > M_min` at ⁸Be and every heavier nucleus computed: the uniform corner share is
  not the best fractional placement.

A failed prediction is reported as failed. Every result is scope (a): this reading, these
nuclei, production's cluster.
