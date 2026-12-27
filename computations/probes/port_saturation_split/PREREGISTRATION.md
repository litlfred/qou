# Preregistration: do ground states fill all six ports, and how is each total split?

Written 2026-12-27 before any code for this probe exists. Bean qou-6ldx, open items
"saturation for degree above three" (P2) and "split among bonds".

## Literature

A subgraph in which every vertex `v` has exactly `f(v)` edges is an `f`-factor. Tutte's
`f`-factor theorem (W. T. Tutte, *The factors of graphs*, Canad. J. Math. 4 (1952)
314–328) decides when one exists. Maximum `b`-matchings and their polytope are treated in
Schrijver, *Combinatorial Optimization* (2003), ch. 31–33, and in Lovász–Plummer,
*Matching Theory* (1986), ch. 10. Nothing in the library covers this, and nothing here is
new graph theory: the question is what these standard facts say about production's
cluster.

## Setting

By `NeutralBondBudget.lean` each nucleon occupies at most three bonds. Take the simplest
ground-state reading: every occupied bond lowers the energy by the same amount, so the
ground states are the bond sets of largest size with at most three bonds per nucleon
(maximum 3-matchings of production's FCC cluster). This ignores the difference between
pp, nn and pn bonds; that is a stated simplification.

## Claim to prove in Lean

If every nucleon has at most three occupied bonds, at most `3A/2` bonds are occupied, and
a placement reaches `3A/2` exactly when every nucleon has three. So if the cluster has a
3-factor, every ground state saturates every nucleon.

## What is computed (exact integers and rationals)

For ⁴He, ⁸Be, ¹²C, ¹⁶O, ²⁰Ne (and ⁴⁰Ca if the search finishes):

1. whether the cluster has a 3-factor (saturation, P2);
2. where enumeration is feasible, the number of 3-factors and, for each nucleon, the
   fraction of 3-factors that use each of its bonds (the split under a uniform mixture of
   ground states);
3. whether that split equals the even split `3/d` at every nucleon, and how it compares
   with production's corner share `3/eff`.

## Predictions

- **S1.** Every one of these clusters has a 3-factor, so the equal-energy ground states
  fill all six ports of every nucleon (⁴He trivially: `K₄` is itself the only 3-factor).
- **S2.** The split is not even: at some nucleon the bond fractions differ, and they
  differ from `3/d`. Surface bonds between low-degree nucleons are used more often than
  bonds into the dense interior.
- No prediction is made for the size of the deviation.

## What would count against

A cluster with no 3-factor (S1 fails: some nucleon of degree three or more is unsaturated
in every ground state). An exactly even split at every nucleon (S2 fails). Either way the
result is scope (a), for the equal-energy reading only. Nothing is wired.
