# Preregistration: the saturated bond network as a loop gas (beans qou-h1e0, qou-brng)

Written 2026-12-23 before any code in this directory ran. Scope (a). Nothing will be wired, and no
constant is chosen by its match to a measurement. AME values appear only in the last comparison (T5).

## Setting
Ruled bond `e = q − σ` (cup–cap, `e² = [2]e`), port rule P1 (each strand carries at most one bond, so the
bond graph `G` is simple of degree ≤ 3), nucleon cells replaced by their centre expectation `E_Z(c)`
(derived in `../route_average_center/`). Readout `L(G) = −log_[2] (τ(bonded)/τ(free))`, in bonds.

## Claim to test
Cutting each rank-one bond turns the trace into a state sum on `G` with edge labels in
`End(V) = V_0 ⊕ V_1`. Hence `L(G) = |E| − log_[2] S(G)`, with `S(G)` a sum over the subgraphs `H ⊆ G`
with no vertex of degree 1. At q = 1 a central cell has no invariant on `V_1⊗V_1⊗V_1` (the only one is
antisymmetric), so only disjoint cycles survive:
`S(G) = Σ_H Π_{cycles C of H} 3·Π_{v∈C} w_v`, the O(3) loop gas.
If this holds, the face and cell terms are not free: they are the Möbius (cluster) terms of `log S`,
functions of one number per nucleon species.

## Tests
* T1: compute the vertex tensors of the p and n cells at q = 1 and q₀; report `w_p`, `w_n` and the size of
  the trivalent weight.
* T2: the state sum reproduces the recorded centre-arm values at q₀: ⁴He K₄ `8.50357`, ⁶Li prism `10.19894`.
* T3: `L/A` over every connected simple cubic graph with A ≤ 12 at q = 1 (exact rationals), every
  isospin labelling with Z = N, plus prism/ladder limits by transfer matrix.
* T4: the implied cell terms for K₃, K₄ and longer cycles, and their signs, compared with the production
  assignment (face `b·ρ`, tetrahedron `b·ρ²`, both positive for every cell).
* T5 (comparison only): largest `L/A` found × `E₀ ln[2]` against the strong part per nucleon the
  heavy nuclei need (about 12 MeV: 2504/208 from bean qou-h1e0).

## Predictions fixed now
* P1: T2 holds to the recorded digits.
* P2: the trivalent weight is exactly 0 at q = 1.
* P3: `w` is such that odd cycles bind and even cycles cost binding (one sign of `w`), at least for the
  species average.
* P4: K₄ has the largest `L/A` of all graphs in T3.
* P5: the network stays short of the heavy-nucleus need by at least 30 %.

## Verdict rules
If P1 fails the state sum is wrong and nothing else is reported. If P4 and P5 hold, the reading is that
bonds plus derived cells cannot carry the strong part, and the missing part is not a cell term of this
network. Not allowed afterwards: a different cell, a different unit, or dropping graphs.

## Added 2026-12-23 after stages T1–T3 (not preregistered: exploratory)
T6: the full network trace at q₀ (not the loop gas) on the cubic graphs with A = 8, on the production lift,
to see whether the readout exists (positive ratio) and how `L/A` compares with K₄. The loop gas fails at q₀
(T2, P1 failed there), so this uses `../strong_deficit_cluster_cycles/route_average.trace`.
