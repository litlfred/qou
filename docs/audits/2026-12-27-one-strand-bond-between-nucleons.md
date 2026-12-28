# The one-strand bond between two nucleons, and an unpaired proton and neutron (2026-12-27)

Conditional result; only the bond values have a Lean proof, by another thread. No measured value is used. Issue #18350, beans `qou-o16c`, `qou-r6r0`, `qou-8d6i`. Write `d = q + q⁻¹`.

Files named here that are not in the repository are marked *project file*; their results are quoted as reported by the threads that hold them.

**Verdict.** Once the nucleon's inner state is fixed, the ruled bond `e = q − σ` between one strand of each of two nucleons is larger for the
isospin 0 pair than for the isospin 1 pair. If that bond is an attraction that acts between orbits, and nucleons exclude each other, an unpaired proton
and neutron get an extra pull `g b K/2`. Its size is not derived: `g` and `K` are open.

## Inputs, not derived here
1. The two-state second leg of each strand is available and enters the nucleon (`independent-spin-2026-12-27/RESULT.md`, *project file*). Reading it
   as ordinary spin is not needed for the bond values, only for calling `M = 2` the spin of a level.
2. The nucleon is the state fixed by exchanging strands with inverse exchanges on the two legs. In orthonormal bases of the two inner channels it weighs both equally.
3. The bond joins the last strand of one nucleon to the first of the next, at first order: the expectation of `e` in that state.
4. Each nucleon has its own aether factor. This is an added statement, not derived. In one shared aether the second label always equals isospin
   (`coeff_channel_ne`, `second-index-gaps-2026-12-27/`, *project file*), so the pairs (isospin, label) = (0, 1) and (1, 0) used in the last section would not exist.
5. For the last section only: `q = 1`; exclusion between nucleons; a bond energy `−g V(distance)·e` with `g > 0`. The chain does not supply this energy (first-principles chain, *project file*).

## Bond values
| Pair | Value of `e` | At `q = 1` |
|---|---|---|
| Isospin 0 | `d³ / (4(d² − 1))` | 2/3 |
| Isospin 1 | `d(3d² − 4) / (4(d² − 1)²)` | 4/9 |
| Difference | `d(d² − 2)² / (4(d² − 1)²)` | 2/9 |

How checked: exact rational computation at `q = 1, 2, 3, 4, 5, 6` on six isospin strands (`one_strand_bond.py`, *project file*). The closed forms are the interpolation through these six points.
Another thread reports a Lean proof for every `q` from equal channel weights (`BondIsospinOrder.lean`, *project file*); I did not compile it. The equal weight stays an input.
At `q = 1` they also follow by hand from `e = 1/2 − 2 t·t'`, each strand carrying a third of the nucleon's isospin.
These are the values 2/3 and 4/9 withdrawn on 26 December. They were withdrawn because the inner state was free. They return only under inputs 1 to 3.

On two nucleons the bond therefore acts as `a + b E`, with `E` the same cup-cap on nucleon doublets, `a` the isospin 1 value and `b` the difference over `d` (1/9 at `q = 1`).
It does not act on the second leg.

## Unpaired proton and neutron, at `q = 1` (by hand)
Let the last proton be in orbit `i` and the last neutron in orbit `j ≠ i`. Let `D` and `K` be the direct and exchange integrals of `V`. By exclusion, the pair's binding is
`g((a + b) D + b K)` with total second leg 1 and `g((a + b) D − b K)` with 0. Filled pairs average the `K` part to `b K/2` for each proton-neutron pair.

| Nucleus | Joint gain of the last proton and neutron |
|---|---|
| odd-odd (lowest state, `K > 0`) | `g((a + b) D + b K)` |
| even-even | `g((a + b) D + b K)` |
| odd mass number | `g(a + b) D` |

So odd-odd and even-even still have the same gain, as the merged note found for the main term. What is new is that both lie above odd mass number. Against the smooth
mean, the unpaired pair is bound by an extra `g b K/2`, and it holds for `N ≠ Z` too. It comes from the exchange of orbits, which a term seeing total isospin alone cannot have.

## Open
* `g`: the energy of one bond. `K`: orbits and the dependence on distance.
* Exclusion between nucleons, at any `q`. Another thread reports that, with one aether factor each and a change of sign under exchange (both assumed), two nucleon
  doublets in one level have (isospin, label) = (0, 1) or (1, 0) at every `q` with `1 + q²` a unit (`two-nucleons-2026-12-27/RESULT.md`, *project file*, not checked here). So the pair used above is allowed.
* The orbit argument at `q ≠ 1`.
* Literature was not searched for this note.
