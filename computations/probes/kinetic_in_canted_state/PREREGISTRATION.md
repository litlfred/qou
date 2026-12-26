# Kinetic energy and bonds from one state: preregistration (2026-12-24)

Bean `qou-o16c`; issue #18350. Diagnostic only: nothing wired, no parameter chosen, no measured nuclear energy used. It follows
`2026-12-24-isospin-symmetric-symmetry-term-and-pairing.md`, where the bond energy came from a tilted isospin state and the kinetic
`a_kin D²/A` from separate proton and neutron levels.

## Derived on paper before any run

If each site has one isospin direction, a hop between two sites carries the overlap of their directions. In the tilted state
that is 1 inside a layer and `x = (N − Z)/A` between layers. The kinetic energy is then the least value of `e₀ + x e₁` over states, and
flipping the sign on every other layer sends `e₁` to `−e₁`. So it is even in `x` and never above its value at `x = 0`: in this state
motion lowers the energy with asymmetry, while `a_kin D²` raises it.

## Calculation

Sites of the infinite face-centred cubic lattice, one nucleon per site on average, two spin states, hop `t = ħ²/(4 m d²)`
(`2026-12-23-hop-size-and-on-site-cost.md`), `d = 3λ̄_π/2`. Levels are filled in a uniform isospin field along the proton-neutron axis and
an alternating field across it. For every `x` the alternating field is varied and the least total energy is taken. Bonds:
`2[c₁ P + 3 c₂ Π₀]` per nucleon, bulk weights `c₁ = (b_pair − b_like)/(2[2]) + w_face/4`, `c₂ = w_tet/4`, with `P` and `Π₀` the pair sum and the isospin-0
weight of a tetrahedron for sites with isospin vectors of length at most 1. The cost of two nucleons on one site is left out, and so
is every correlation beyond this mean field.

Report the coefficient of `x²`, from `x = 0` and `x = 0.2`, for: (U) no alternating field; (S) full alternation, one direction per site;
(M) the least-energy state. Report also the energy of each at `x = 0`.

## Predictions

- **K1** In S the kinetic coefficient is negative.
- **K2** At `x = 0` the least-energy state is only partly alternating: length of the alternating part below 0.9.
- **K3** The total coefficient in M is below 23.1 MeV, the bulk value of the mixed recipe `a_kin` + tilted bonds.

No arm is adopted whatever the outcome.

## Amendment 1 (after the first run)

The first run scanned the alternating field over 61 values. The least-energy state has to reproduce its own field, so the probe now solves
that equation from no, full, half and a tenth of the alternation, and takes the lowest solution. The states, energies and predictions are defined as
before.
