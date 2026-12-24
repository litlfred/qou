# Results: quantum pressure on every level of the Hecke tower

Issue #10959. Preregistration: `PREREGISTRATION.md` in this directory (commit 420d82b2b,
committed before any computation). Content block: `prop:tower-quantum-pressure`
(`folio/quantum-observable-universe/fluid-dynamics/tower-quantum-pressure.md`).

## Verification

- Lean: `QOU/FluidDynamics/DiscreteQuantumPressure.lean`, section `Tower`:
  `qp_levelGauge`, `qp_force_eq_deg_sub`, `qp_up_sub_down`, `plancherel_mass_conserved`.
  Generic field `K`, no `ℝ`. `scripts/verify-lean-direct.sh` exit 0; `#print axioms` gives
  `propext, Classical.choice, Quot.sound` for all four.
- Probe: `computations/substrate/tower_quantum_pressure_probe.py`, exact `Fraction`
  arithmetic at a generic rational test value `q = 11/10` (the claims are identities in q),
  levels n = 0..8 for sl_2, sl_3, sl_4; corner counts to n = 15. 14/14 checks pass.

## Against the expectations

| | expectation | outcome |
|---|---|---|
| E1 | Q↑[dim_q] = deg↑ − [N]_q | holds (Lean: `qp_fusion` per level; probe: all λ, N = 2,3,4) |
| E2 | level rescaling shifts Q by a level constant; intra-level force invariant | holds (`qp_levelGauge`, `qp_force_eq_deg_sub`) |
| E3 | Q↑[ω] − Q↓[f] constant, expected 1 | holds on the untruncated lattice. **Refinement:** on the ≤N-row truncation it is 1 except on diagrams with N rows, where it is 0 |
| E4 | truncated: bounded force range; sl_2: the wall step at every level | bounded (range ≤ N − 1 at every level, probe). **Deviation:** for sl_2 the wall (equal rows) exists only at even n; at odd n the force is zero |
| E5 | Plancherel mass constant; mean corner count grows untruncated | mass = 1 at every level (Lean + probe); max corner count 1,1,2,2,2,3,3,3,3,4,4,4,4,4,5 for n = 1..15 |

## What it says

1. The level offset of the pressure (for example the bulk value −(q^½ − q^−½)² of the sl_2
   fusion graph) is a normalisation choice in the tower: with Markov weights the same tower
   has bulk pressure 1. It is not an invariant.
2. The invariant is the intra-level quantum force, a difference of corner counts. It is
   independent of q, of the Markov parameter, and of the amplitude.
3. Induction (Markov weights) and restriction (standard dimensions) carry the same force.
4. Conserved vs flow: on any truncated tower the force takes boundedly many values at every
   level (conserved in range; for sl_2, the same wall step at every even level). On the
   untruncated tower its range grows with n (flow).

## Scope

Volume-free and categorical: graphs and weights only. No measured value, no fit, nothing
wired. Whether convention D (which kills three-row Markov weights) makes the physical tower
the N = 2 case is not claimed here; that would need the identification of the convention-D
two-row weights with sl_2 quantum dimensions up to level normalisation, which is not
proved in this PR.
