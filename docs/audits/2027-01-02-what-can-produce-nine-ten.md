# Can the axioms produce the numerator, 9, 10 and the division?

2027-01-02, work item `qou-vwl3`. Owner: "We need a rule from the axioms that produces the numerator, 9, 10 and the division together.
The natural place to look is the Koszul bicomplex of two strands, where a coupling could appear as a ratio of traces. That is open, and no
number should be picked to fit."

## 1. The rule, written before any number is computed

Axioms used: N0-N2, W2, W3, S0-S2 as they stand. Nothing is added to them.

- **R1 (division).** A division is allowed only where the axioms force one. For a strand V and a degree t, let `o_t` be the ideal of those
  scalars r for which r times the identity of S^t V factors through the product S^(t-1)V ⊗ V -> S^t V by a map of comodules.
  The step t splits exactly when `o_t` is the unit ideal. The inverse of a generator of `o_t` is the division that the step needs.
- **R2 (two strands).** In the bicomplex a bidegree (s, t) needs the division by `o_s · o_t`.
- **R3 (selection).** A bidegree counts as selected only if a condition that is stated for all bidegrees, without a number, holds at that one and not at the others.
- **R4 (numerator).** The numerator must come from the same construction. An ideal is fixed only up to a unit; if the construction gives
  an ideal, the numerator counts as not determined.
- **R5.** If R1-R4 give a value, it is reported whatever it is. If they give none, no other rule is tried because of the measured value.

To be proved or refuted first, as a limit on all rules: with divisions by [1], ..., [9] only, 1/([9][10]) times a unit cannot occur.
