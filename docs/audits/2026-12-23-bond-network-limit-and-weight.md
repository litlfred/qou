# The bond network: which cells have a limit, and what fixes the bond weight

**Date:** 2026-12-23. **Beans:** `qou-h1e0`, `qou-brng`. **Issue:** #18348. **Scope (a)** for the
numbers; the statements marked Lean are proved. Nothing is wired and no paper block changes. Follows
`2026-12-23-bond-network-point-sum.md`. Preregistration, committed before any code ran:
`computations/probes/bond_network_q0_limit/PREREGISTRATION.md`.

## Questions
1. The ceiling on the binding was proved at `q = 1` for the symmetriser cell only. Which cells have one?
2. The proton and neutron cells at `q₀` are negative on spin 1/2. Is there still a limit?
3. Can the bond weight, the energy of one bond, be derived from the network trace?

## Answers
1. **At `q = 1`, every cell that is nonnegative on both spins has the same ceiling** (Lean). A central
   cell acts by `α` on spin 3/2 and `β` on spin 1/2 and enters only through `t = (α − β)/(α + β)`. For
   `α, β ≥ 0`, not both zero, `L ≤ E + ⌊E/3⌋ log₂(3/2)`, so `L/A ≤ 1.793` bonds.
2. **For some cells there is no limit at all** (Lean). The tetrahedron's point sum is
   `144 (9 − 4t³ + t⁴)`. It is negative at `t = 39/25`, that is `β/α = −7/32`. Then the logarithm of the
   trace does not exist. The change of sign is at `β/α = −0.21294`.
3. **The physical cells lie between the two proved ranges, so the limit at `q₀` stays open.** Their ratios
   are `−0.1015` (proton) and `−0.1657` (neutron). Every case computed at `q₀` has a positive trace.
4. **The trace fixes every ratio between binding terms, but not the energy unit** (Lean). A readout that
   adds over separate networks and does not decrease when the trace ratio gets smaller is a multiple of
   `−log`. The multiple is one free constant, and every nonnegative value of it is allowed. So the bond
   weight cannot come from the trace alone. It needs one input that carries energy; the corpus value
   `E₀ ln[2]` is such an input and is a reading, not a derivation.
5. **No choice of unit turns this network into the production model, at `q = 1`.** In units of the pair
   bond the derived triangle and tetrahedron terms are `+0.170` and `−0.095`. The production ratios are
   `ρ` and `ρ²` with `ρ = √([2][3]/[4])`, that is `1.225` and `1.5`. A unit rescales all terms together,
   so it changes neither the ratios nor the sign of the tetrahedron term.

## Lean
| Statement | Name |
|---|---|
| every central cell is a multiple of `t P + 3 (1 − t)` | `central_eq_cellT` |
| `2^A Z = 2^(E+F) N` for every cell, over any commutative ring | `traceT_eq` |
| the point sum is at least `(2/3)^⌊E/3⌋ 6^A` for `−1 ≤ t ≤ 1`, over any ordered commutative ring | `point_sum_lower` |
| the same for the trace | `traceT_lower` |
| the ceiling on `L`, for `−1 ≤ t ≤ 1` (real logarithm) | `readout_le` |
| the tetrahedron for every `t`, over any commutative ring | `N_tetra` |
| a cell for which the tetrahedron has a negative trace | `tetra_trace_neg` |
| separate networks multiply | `N_sum` |
| comparing powers of the ratio compares multiples of the readout, no logarithm | `readout_compare` |
| two readouts of the kind in answer 4 are proportional | `readout_proportional` |
| every nonnegative multiple of a readout is a readout | `readout_rescale` |

Files: `QOU/Nuclear/BondNetworkFeedbackBound.lean`, `BondNetworkCellTrace.lean` (new),
`BondNetworkTrace.lean`, `BondNetworkReadout.lean` (new), `QOU/Transcendental/Nuclear/BondNetworkBindingBound.lean`,
`BondNetworkReadoutUnique.lean` (new). The symmetriser results of the previous note are now the case
`t = 1`, and their separate proof is gone. No `sorry`; axioms propext, Classical.choice, Quot.sound. Only
the two files under `Transcendental` use the reals, for the logarithm.

**Why the general trace formula holds.** A cell is a sum of six product operators `1 + s Ω·σ` over the
octahedron, with `s² = t`. That needs `i` and a square root of `t`. Both sides are polynomials in `s²`
with integer coefficients, so the identity comes back down to `ℤ[t]` and then to every ring.

## Numbers
Preregistered predictions P1, P2 and P3 all hold. That is evidence for a limit at `q₀`, not a proof. The
trace at `q₀` is the full Markov trace, contracted in ball arithmetic, so each printed digit is certified
(`network_arb.py`). `S` is the trace ratio times `[2]^E`; `L = E − log_[2] S`.

* **T1, `q₀`, A = 10.** All 19 connected simple cubic graphs, three labellings each, 57 cases. Every trace
  is positive (P2). None beats the tetrahedron (P1):

| Network | Cells | `S` | `L/A` |
|---|---|---|---|
| tetrahedron | two protons, two neutrons | 0.17396 | 2.1259 |
| tetrahedron | all neutrons | 0.05229 | 2.5561 |
| best with A = 10 | all neutrons | 0.01900 | 2.0674 |
| second graph with A = 10 | all neutrons | 0.06833 | 1.8841 |
| worst with A = 10 | all neutrons | 5.43826 | 1.2576 |

* **T2, routing.** At `q₀` the value depends on the order in which the nucleons are laid out. For the two
  best graphs with neutron cells, 119 random orders were drawn; 110 could be computed and 9 were too
  large. All 110 are positive. `S` runs from 0.0249 to 0.2574 for the first graph and from 0.0310 to
  0.3057 for the second, so by a factor of about ten. The search is in double precision; the four extreme
  values are repeated in balls. The preregistration did not fix the number of orders. The tetrahedron with
  equal cells does not depend on the order (all 24 orders agree). No order was dropped.
* **T3, `q = 1`, general cell.** `S` is an integer polynomial in `w = −t/3` for each graph. For all 112
  connected simple cubic graphs with A ≤ 12, the roots are isolated exactly (`cell_ratio.py`). The
  tetrahedron loses its positive trace first, at `β/α = −0.21294` (P3); the next is a graph with A = 12,
  at `−0.25735`. So at `q = 1` every such network with A ≤ 12 has a positive trace at the neutron ratio.

## Literature
* Uniqueness of an additive monotone readout up to scale is the classical argument for the entropy of
  Lieb and Yngvason (cited from memory, not re-read), and is treated for ordered commutative monoids by
  Fritz, *Resource convertibility and ordered commutative monoids* (arXiv:1504.03661; abstract read). The
  Lean proof here is self-contained.
* Zero-free regions for a polynomial that mixes matchings and cycles on bounded-degree graphs: Coutinho
  and Fialho (arXiv:2602.08919; abstract read). Not used here. It may be a route to the open range at
  `q = 1`.
* Corpus: `QOU.Mass.ArchimedeanTraceBridge` proves that the logarithm turns products into sums. The
  converse, that nothing else does, was not found in the corpus.

## Still open
1. A limit for cells with `−0.2129 < β/α < 0`, already at `q = 1`. It holds for every connected
   simple cubic network with A ≤ 12 (exact computation), not proved for all A.
2. A limit at `q₀`, where the value also depends on the routing of the bonds.
3. A derivation of the energy unit.
4. The missing part of the strong binding. It is not in the network of single bonds.
