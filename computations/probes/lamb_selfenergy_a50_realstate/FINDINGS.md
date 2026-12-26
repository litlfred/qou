# Findings so far: real-state route to the α(Zα)⁵ self-energy term

Status 2026-12-26: **in progress.** Stage 1 is done at 40 digits. Stage 2 is
partly done: the real-state discontinuities are verified, and the subtraction data
are still open. The target `139/32 − 2 ln 2` is **not yet reached** by real states.

## Stage 1 (committed, mpmath, 40 digits): P1 held

`stage1_selfenergy_realstate.py`: the one-loop self-energy, with its discontinuity
taken only from the real on-shell e+γ two-body state, matches the textbook form to
6·10⁻⁴² at p² = 0.9, 0, −3, −100 (photon mass 10⁻³ m). Witness:
`stage1_selfenergy_realstate.witness.json`.

## Stage 2 harness (scratch, float64, limited by that arithmetic; not committed)

The scripts for this section run in float64 and stay out of `computations/` under
the no-float64 rule. The figures below are therefore good to about 3 to 6 digits and
are evidence about the setup, not results.

1. **The normalisation in the preregistration addendum holds.** Conventional loop
   integrals for the four radiative insertions (self-energy, two vertices, spanning
   photon; Feynman gauge; on-shell mass and charge renormalisation; photon mass λ)
   give R(k)/α against k² L(k)/π (L from hep-ph/9610443 eq. 3):

   | k | λ | R/α | k²L/π |
   |---|---|---|---|
   | 0.2 | 10⁻³ | −0.03435 | −0.03483 |
   | 0.5 | 10⁻³ | −0.12755 | −0.12805 |
   | 0.5 | 10⁻⁴ | −0.12826 | −0.12805 |
   | 2.0 | 10⁻³ | −0.46810 | −0.46859 |

   The four parts are each about ±1 to ±2 and depend on ln λ; their sum is stable to
   about 0.2 % as λ goes from 10⁻³ to 10⁻⁴. The gaps are consistent with O(λ) and
   quadrature error. So P3 is the right target, with no constant fitted.

2. **The real-state discontinuities are correct.** For the vertex insertion and the
   spanning-photon insertion, the discontinuity in s = p² (fixed q² = −k²) was taken
   only from the on-shell e+γ state (Cutkosky, two-body phase space, the leftover
   electron propagators off shell). A twice-subtracted dispersion over it reproduces
   the conventional value at s = 1 − k², k = 0.5:

   | insertion | conventional | real-state dispersion + subtraction | relative gap |
   |---|---|---|---|
   | vertex | −23.682997 | −23.682974 | 1·10⁻⁶ |
   | spanning photon | 262.0252 | 261.9836 | 1.6·10⁻⁴ (cut-off tail) |

3. **Each of these insertions needs two subtractions, and that is the open point.**
   The real-state discontinuities grow like s ln s (vertex) and s (spanning) at large
   s, so a dispersion in s needs two subtraction constants per insertion at each q².
   In the check above those constants came from conventional loop integrals, which is
   **not** a real-state input. This is the per-insertion form of the gap noted at the
   whole-amplitude level (the subtraction function, as for T₁(0,Q²) in the a_e and
   proton-polarisability sum rules).

## Where this leaves the falsifiers

- F1 (a contribution not fixed by real states) is **not yet triggered and not yet
  cleared.** The subtraction constants are analytic functions of q² at fixed s below
  threshold. Their own discontinuities in q² come from real e⁺e⁻ pair states at
  timelike q² ≥ 4m². If a q²-dispersion over those pair states fixes them with only
  on-shell conditions as further input, the route closes (stage 2b). If it needs its
  own unfixed constants, F1 holds and this becomes a scope-(a) negative: real states
  alone, in this form, do not give the term.
- F2, F3: not yet tested.

## Next step (stage 2b)

Compute the two subtraction constants of the vertex and spanning insertions from
their e⁺e⁻ pair discontinuities in q², with exact or 40-digit arithmetic, and test
whether that needs anything beyond on-shell conditions.
