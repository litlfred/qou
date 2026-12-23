# The saturated bond network: exact sum, derived cell terms, and a ceiling on its binding

**Date:** 2026-12-23. **Beans:** `qou-h1e0`, `qou-brng`. **Scope (a)** for the numbers; the statements
marked Lean are proved. Nothing is wired and no paper block changes. Preregistration, committed before
any code ran: `computations/probes/bond_network_loop_gas/PREREGISTRATION.md`.

**Continued in** `2026-12-23-bond-network-limit-and-weight.md`: general cells, `q₀`, and the bond weight.

## Question
Can the bond weight and the cell terms (triangle, tetrahedron) of the strong part be derived from the
ruled bond `e = q − σ`, and is that enough for heavy nuclei?

## Answer
1. **At `q = 1` the cell terms are derived, not chosen.** Under port rule P1 (at most one bond on each
   strand) the network trace is an exact finite sum over the six octahedron points `±e₁, ±e₂, ±e₃`, one
   for each nucleon, with weight `1 − ⟨x, y⟩` on each bond. The triangle and tetrahedron terms are the
   cluster (Möbius) terms of its logarithm.
2. **They are not the production cell weights.** The derived triangle term is `log₂(9/8) = +0.170` bond.
   The derived tetrahedron term is `−0.095` bond, so it costs binding. Production gives every triangle
   `b·ρ` and every tetrahedron `b·ρ²`, both positive and larger than the pair scale `b`.
3. **The classical network has a ceiling for every nucleus.** `L ≤ E + ⌊E/3⌋ log₂(3/2)` bonds, and
   `E ≤ 3A/2`, so `L/A ≤ 1.793`.
4. **So this network cannot be the whole strong part, at `q = 1`.** With the unit `E₀ ln[2] = 2.953 MeV`
   the ceiling is 5.29 MeV per nucleon. ²⁰⁸Pb needs about 12.0 (2504/208, bean `qou-h1e0`; comparison
   only, not used in any proof).

**What is not proved.** At the physical `q₀` there is no such ceiling theorem. The averaged proton and
neutron cells there have a negative weight on the spin-½ block (`−0.140` and `−0.186`), so the positivity
that the proof uses fails. The computed values at `q₀` stay well short too (table below). The energy
reading `B = L·E₀ ln[2]` is the corpus reading and is not derived here. The bond weight of the production
model, the factor of its pair scale, is not derived either.

## Lean
| Statement | Name |
|---|---|
| `2^A Z = 2^(E+F) N` over any commutative ring (`F` free strands, `N` the point sum) | `BondNetwork.trace_eq` |
| any odd permutation of the three strands, averaged over conjugation, is the symmetriser cell | `cell_of_odd` |
| `N ≥ (2/3)^⌊E/3⌋ 6^A` | `point_sum_lower` |
| `Z ≥ 2^(−E) (2/3)^⌊E/3⌋ 24^A` | `trace_lower` |
| `N = 192, 1344, 864` for the triangle, square, tetrahedron | `N_triangle`, `N_square`, `N_tetrahedron` |
| the tetrahedron's own factor is above one | `tetrahedron_term` |
| the ceiling on `L` (real logarithm) | `readout_le` |

Files: `QOU/Nuclear/BondNetworkFeedbackBound.lean`, `QOU/Nuclear/BondNetworkTrace.lean`,
`QOU/Transcendental/Nuclear/BondNetworkBindingBound.lean`. No `sorry`; axioms propext, Classical.choice,
Quot.sound. The first two are integer and ring statements; only the logarithm uses the reals.

**Why the ceiling holds.** Remove nucleons one at a time. Summing out a nucleon with one bond changes
nothing. A nucleon with two or three bonds costs at most the factor `2/3`, because among six points at
least four units of weight survive whatever its partners do. When every nucleon left has two bonds, one
costly removal frees the next, so each costly step uses up at least three bonds.

## Numbers
Preregistered predictions: **P1 fails**, P2, P3, P4 and P5 hold.

* **P1 (state sum at `q₀`) fails.** The loop formula gives `7.512` and `9.575` for ⁴He and ⁶Li against
  the recorded `8.504` and `10.199`. At `q₀` bonds that pass over a strand add framing and three-leg
  terms that the loop formula leaves out. At `q = 1` it is exact, so every `q = 1` statement above stands
  on its own check and on the Lean. The verdict rule written beforehand said to report nothing else if P1
  failed; the `q = 1` results are reported because they do not use the failed formula.
* **P2, P3.** At `q = 1` both cells are the symmetriser, the three-leg term vanishes, and `w = −1/3`:
  odd cycles bind, even cycles cost.
* **P4.** `L/A` over all connected simple cubic graphs, `q = 1`, exact rationals:

| A | graphs | largest `L/A` | smallest |
|---|---|---|---|
| 4 | 1 | 1.6462 | 1.6462 |
| 6 | 2 | 1.5421 | 1.4264 |
| 8 | 5 | 1.5719 | 1.4534 |
| 10 | 19 | 1.5649 | 1.4626 |
| 12 | 85 | 1.5739 | 1.4567 |

* **P5, and the added run at `q₀`** (exploratory, added after the fact, full trace): ⁴He `L/A = 2.1259`,
  which is 6.28 MeV per nucleon. The five graphs with A = 8, five labellings each, on the "over" route,
  give 1.272 to 1.753. The best value is 48 % short of 12.0.

## Literature
* The `q = 1` network is the norm of the valence-bond-solid state of Affleck, Kennedy, Lieb and Tasaki on
  the bond graph (spin 3/2, three bonds at a site). Its product form `∏(1 − Ω·Ω′)` over the sphere is due
  to Arovas, Auerbach and Haldane. Cited from memory, not re-read. The octahedron replaces the sphere
  because it is a spherical 3-design and each point enters with degree at most three.
* Extremal cubic graphs for a related model: Davies, Jenssen, Perkins, Roberts, *Extremes of the internal
  energy of the Potts model on cubic graphs* (arXiv:1610.08496). Found by search, not read in full; it does
  not state the bound used here.
* Corpus: `2026-12-11-cupcap-cycle-term.md`, `2026-12-13-strong-deficit-cluster-term-and-first-cycles.md`,
  `computations/probes/route_average_center/RESULTS.md`, `PortRuleBondCountBound.lean`.

## Still open
1. A ceiling at `q₀`, where the cell is not positive.
2. Whether the tetrahedron is the best network for every A (true for all graphs with A ≤ 12 at `q = 1`).
3. The missing part itself: it has to come from something other than one bond on each strand.
