# Do ground states fill all six ports, and how is each nucleon's total split?

2026-12-27. Bean qou-6ldx (open items P2 saturation and the split among bonds). Probe
`computations/probes/port_saturation_split/` (preregistered, commit 205c516412). Lean
`QOU/Nuclear/PortSaturation.lean`.

## Literature

A subgraph with exactly `f(v)` edges at every vertex is an `f`-factor (Tutte, *The factors
of graphs*, Canad. J. Math. 4 (1952) 314–328). Maximum `b`-matchings are treated in
Schrijver, *Combinatorial Optimization* (2003), ch. 31–33, and Lovász–Plummer, *Matching
Theory* (1986), ch. 10. Neither is in the library. The argument used here, that a
`b`-matching of size `bA/2` is a `b`-factor, is the standard counting step.

## Reading

Each nucleon occupies at most three bonds (`NeutralBondBudget.lean`). Every occupied bond
lowers the energy by the same amount. So the ground states are the largest bond sets with
at most three bonds per nucleon.

## Result

- Lean (`saturated_of_ge_full`, sorry-free): if one placement has three bonds at every
  nucleon, every largest placement does too.
- Every cluster from ⁴He to ⁴⁰Ca has such a placement (exact counts up to ¹⁶O: 1, 6, 1818,
  409591). So the equal-energy ground states saturate every nucleon: P2 holds in this
  reading.
- The split over a uniform mixture of ground states is not even. Surface bonds are used
  more and interior bonds less; in ¹⁶O, 0.73 on bonds between degree-5 nucleons against
  0.20 between degree-9 nucleons, where the even split gives 0.60 and 0.33.

## Scope

Scope (a). Saturation is derived under the equal-energy reading. The even split is not
what that reading gives, so it stays a separate premise (register row F38). Unequal pp, nn and pn bond
energies, and a weighting of ground states other than uniform, are not tested. Nothing is
wired; `conj:three-strand-port-cap` is not changed.
