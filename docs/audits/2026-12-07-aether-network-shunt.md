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
