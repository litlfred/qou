# The aether network of the field-sum pressure, and its shunt (2026-12-07)

Issue #13070. Gap: `prop:field-sum-quantum-pressure` (PR #12980) leaves the network `(V, κ)` and the shunt `m²` free.

## Literature and corpus first

- **Corpus.** `def:aether-parameter` makes the aether a categorical object with parameter q; no block identifies it with a graph. The only network with a q-derived weight that the corpus attaches to it is a fusion graph, with the quantum dimensions as amplitude: `prop:discrete-quantum-pressure` (e)–(f), and `prop:colour-ladder-massive-kenyon-chain` item 1, which reads `m² = [2] − 2` off the ladder's diagonal. The nucleon FCC lattice is the other network in the corpus. #13004 §8 shows that it carries no q-derived shunt and no length.
- **Owner ruling 2026-11-30:** one computational step is one q level. So a hop of the colour ladder is one step of the causal cone of #12980 (c)–(d).
- **Literature.** The quantum-dimension vector is the Perron–Frobenius eigenvector of the fusion matrix. Dividing the walk by it is Doob's h-transform, and the electrical-network reading is that of Lyons–Peres (2016). Kenyon (2002) gives the critical strip of the colour-ladder block's item 5.

## Results

| | Statement | Lean (`QOU/FluidDynamics/AetherNetworkShunt.lean`) | Ring |
|---|---|---|---|
| (a) | `((L+m²)d)_A = (deg A + m² − d_X) d_A` | `fieldSum_fusion_defect` | CommRing |
| (b) | source-free at A ⇔ `m² = d_X − deg A`; one shunt per degree | `shunt_unique`, `shunt_not_uniform` | CommRing |
| (c) | sl₂: `m² = [2] − 2 = t(q−1)²`; `(L+m²)d = −δ_{V₀}` | `sl2_shunt`, `sl2_quantumDim_source` | CommRing, `qt = 1` |
| (d) | `g_n = c tⁿ`, `c(q−1) = 1`, solves `(L+m²)g = δ_{V₀}` | `sl2_vacuum_green`, `sl2_vacuum_green_step` | CommRing |

sl₃, checked symbolically (`computations/probes/aether_network_shunt/sl3_sources.py`, output alongside): bulk degree 3, `m² = [3] − 3 = (q − q⁻¹)²`. Every wall vertex carries the charge `−d_A`, and the vacuum carries `−2`.

## Verdict

- **Network:** the fusion graph of the generating object, with κ the fusion multiplicities. A hop is one colour level.
- **Shunt:** forced, `m² = d_X − (bulk degree)`. For sl₂ it is `[2]_q − 2`.
- **Not determined:** a spatial network or length. The planar-strip realisation is a one-parameter choice (colour-ladder item 8), as #13004 §8 found.
- **Open:** what the particle sources J are on this network. The natural candidate is the colour content of a Hecke charge, paired with d by the Markov trace. That is not worked out here. Green's identity has a non-vanishing far-field term, because d grows like qⁿ and G decays like q⁻ⁿ.

No measured value enters any statement.

## Follow-up: every generator, the trace pairing, and the cited facts proved (owner 20:29Z, 20:30Z)

Preregistrations `PREREGISTRATION_SOURCES.md` and `PREREGISTRATION_ALL_REPS.md` were each committed alone before their probe ran. Outputs: `sources_pairing.out.txt` (0 failures, symbolic difference 0) and `all_reps.out.txt` (ALL PASS).

| | Statement | Lean |
|---|---|---|
| (e) | `Σ_{n≤N} [n+1] J_n = q C − P₀` (trace read from the far field) | `halfLine_green_identity`, `quantumDim_casoratian_step`, `source_pairing_far_field` |
| (f) | X = V_k: `m² = [k+1] − (k+1) = dim_q − dim`; sources `−(k−n)[n+1]` for n < k; `0` at q = 1 | `qd_clebschGordan`, `vk_defect`, `vk_shunt_unique`, `vk_wall_sources`, `vk_shunt_classical` |
| sl₃ fundamental | fusion rule of `[a+1][b+1][a+b+2]`; shunt `(q−t)²`; walls `−d`, vacuum `−2` | `sl3_fund_fusion`, `sl3_fund_defect`, `sl3_fund_wall_sources` |
| Jones at x = 1 | `Σ_j paths(M,j)[j+1] = [2]^M` | `markov_paths`, `pairing_step` |

All are over a commutative ring with only `qt = 1`, sorry-free, with the standard axioms.

Probe only, not in Lean:
- The sl₃ adjoint (dimension 8): its shunt is `dim_q − 8`, and its sources lie in the first two layers next to the walls.
- Unitary characters (z on the unit circle): `m² = χ_X(z) − dim X ≤ 0`, so they give no screening.
- Jones's formula: `AetherJonesTrace` proves the Bratteli form for every x. Given cell characters that branch as Res W_j = W_{j−1} ⊕ W_{j+1}, the weighted sum Σ c_j χ_j is compatible with inclusion iff c_j = c_0 [j+1]. The corpus also has the character decomposition over a field (`trM_eq_sum_spinTrace`, `twoRow_weight_eq_y`). TL cell modules on `TLFin` are now built (`AetherTLCell*.lean`, link-state basis): `cellChar_incl` proves the branching rule, `tlTower` makes `TLFin` a `CellBranchingTower`, and `tl_trace_incl` gives Jones's formula in inclusion form for the real tower. Also proved: the Markov property on `TLFin` (`tl_markov`), and uniqueness of the weights given [1]…[j] units (`tlTower_indicator`, `tl_weights_unique'`). The corpus `MarkovTower` is built from this trace (`aetherMarkovTower`, ε = u with u[2] = 1). The Jones–Wenzl value agrees between the corpus route and the cell characters (`tau_jw_two_routes`). Nondegeneracy holds when [1]…[n+2] are units (`aether_nondegenerate`), and fails at the first vanishing [r+1] (`aether_not_nondegenerate`; ZMod 3 example).
- No result here assumes that vertex operators commute. K holds only scalars (q, t, quantum dimensions, multiplicities, character values). Particles enter only through characters, which are linear. The commutativity used is that of the fusion ring, which holds because the category is braided. A product charge x·y has J(xy), which is not J(x) + J(y). Hecke-valued conductances are out of scope.
- In the block, "vacuum" is replaced by "the unit object V₀", following `2026-12-07-vacuum-quantum-pressure-language.md`.
