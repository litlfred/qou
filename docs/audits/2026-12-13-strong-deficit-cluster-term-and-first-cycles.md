# Strong deficit as a cluster term, and the first light nuclei with cycles (attacks 1 and 2 of #14125)

**Date:** 2026-12-13. **Beans:** `qou-h1e0`, `qou-brng`. **Scope (a)** for the numerical
results; the two Lean lemmas are proved combinatorics. Nothing is wired; no Conditional row.
Preregistration (committed before any new number):
`computations/probes/strong_deficit_cluster_cycles/PREREGISTRATION.md`.

## Summary

1. **Attack 1 fails.** The connected cluster terms of the ruled cup-cap bond network (port rule
   P1) have the wrong sign once tetrahedra are counted, are at most a fifth of the needed size,
   and rise with A where the deficit falls. The strong deficit is not the first connected
   cluster term of this network.
2. **Attack 2 for ⁴He was already done** (PR #13472, −38 %). The audit #14125 missed it. New
   here: under P1 the bond graph has at most `⌊3A/2⌋` bonds and a K₄ α is saturated (proved in
   Lean), so bonds alone give at most 1.5 bonds per nucleon (4.43 MeV/A against about 8). ⁶Li
   reaches at most 9 bonds, 26.58 MeV against AME 31.99 (−16.9 %); α + d gives 7 bonds (−35.4 %).
3. **Cell numbers depend on the strand route, and the route average helps.** On single routes
   ⁴He ppnn gives −0.099 bond or a negative trace ratio. An exact average over all 6^A strand
   assignments (one contraction, new spin-network evaluator; the average itself is a Reading,
   not preregistered) gives ⁴He 25.4 MeV (−10 %) and ⁶Li 30.1 MeV (−6 %), above the P1 bond
   cap of 26.6 MeV for ⁶Li. Not a closure; see the route-average section.

## Literature first

Mayer–Ursell cluster expansion (Ursell 1927; Mayer 1937) in the clique (Möbius) form of the
cluster variation method (Kikuchi 1951): a lattice quantity is a sum over edges, triangles and
tetrahedra of connected coefficients found by Möbius inversion of finite-cluster values. Held:
Procacci–Yuhjtman `arxiv-1508.07379v2` (convergence), and the corpus assessment
`2026-08-31-cluster-route-literature-assessment.md` (the cluster route is a template, not a
plug-in theorem). ⁶Li as α + d with α–d separation 1.47 MeV: Wildermuth and Tang (1977). These
give the form of the test only; no coefficient comes from them.

## Attack 1: clique cluster coefficients

Probe `cluster_coefficients.py` (sparse two-row engine of #13807, 2^-300 fixed point; same words
as #13472, reproduces its ⁴He ppnn values −0.0995 / −0.0970). Units: bonds (`ln[2]_q`).

| | over | under |
|---|---|---|
| bare K₃, K₄ (A1-P0) | 3, 6 exactly, every strand choice | same |
| c₃ ppp / ppn / pnn / nnn | +0.026 / +0.018 / +0.010 / +0.005 | +0.036 / +0.031 / +0.027 / +0.022 |
| L(K₄) − 6, pppp … nnnn | +0.018, −0.038, −0.099, −0.163, −0.227 | +0.063, +0.024, −0.020, −0.066, −0.114 |
| binomial c̄₃, c̄₄ | +0.0144, −0.1586 | +0.0289, −0.1368 |

Band comparison (`band_comparison.py`, 2432 rows A ≥ 16, median `R − 1`; observed reproduces
#13745):

| band | observed | n_tet = 0 | n_tet = n_t/4 | actual tet count | composition-resolved |
|---|---|---|---|---|---|
| over 16–40 | +0.093 | +0.007 | −0.012 | −0.008 | −0.009 |
| over 151–250 | +0.026 | +0.008 | −0.014 | −0.012 | −0.013 |
| under 16–40 | +0.093 | +0.013 | −0.002 | +0.000 | +0.000 |
| under 151–250 | +0.026 | +0.016 | −0.003 | −0.001 | −0.002 |

(All four bands in `band_comparison.out.txt`.) Every column assumes each clique is fully
realised, so these are upper bounds on `|R − 1|`.

- **A1-P0 holds.** Bare cells give no connected term at all: on P1 the strand graph is a
  matching, so the h^k leading-symbol cycle terms of #14068 never arise.
- **A1-P1 (sign) fails** whenever tetrahedra are counted: c̄₄ is negative and outweighs c̄₃.
- **A1-P2 (size) fails**: the best column (+0.016) is under a fifth of band 1 and well under half
  of every band except the heaviest, where it has the other sign once tets enter.
- **A1-P3 (shape) fails**: the predicted term grows slightly with A; the observed one falls.

Reading: the cluster coefficients of this network are of order h²/3 per clique with a sign set by
isospin (protons raise, neutrons lower). The many-body deficit needs a positive, A-declining
term several times larger. It is not here. The forecast in the preregistration (fail on sign or
size) was right; it failed on all three.

## Attack 2: what P1 allows a light nucleus

**Lean** (`QOU/Nuclear/PortRuleBondCountBound.lean`, lean-direct exit 0, axioms
`propext, Classical.choice, Quot.sound`):

- `two_mul_card_edges_le`: all degrees ≤ 3 ⇒ `2|E| ≤ 3|V|`.
- `mem_of_adj_of_clique_four`: in such a graph a four-clique has no outside neighbour.

With bare-cell additivity (computed, not assumed in Lean), the bond readout is at most
`⌊3A/2⌋ E₀ ln[2]_q`, with `E₀ ln[2]_q = 2.9532 MeV`: at most 4.43 MeV per nucleon. Production's
faces, tetrahedra and hinges therefore carry the other half of the binding, and a derivation of
the deficit has to come from cells, not from bonds.

**⁶Li.** Since a K₄ α is saturated, α + d is K₄ plus one bond: 7 bonds, 20.67 MeV (−35.4 %
against AME 31.994, comparison only), with the α–d separation exactly zero from bonds. The P1
graphs with the most bonds are the two cubic graphs on six vertices (prism, K₃,₃): 9 bonds,
26.58 MeV (−16.9 %). No P1 graph reaches AME.

## Exact spin-network evaluator and the route average (added after the preregistered runs)

**Evaluator.** The two-row (Convention D) Markov trace factors through Temperley–Lieb with loop
value `[2]_q`, so it is the quantum trace on spin ½ strands: `τ(x) = Tr(x·μ^{⊗n})/[2]_q^n`,
`e = u uᵀ`, `u = q^{1/2}|01⟩ − q^{−1/2}|10⟩`, `μ = diag(q⁻¹, q)`, and every letter is `c − e`
(`S = q − e`, `I = q⁻¹ − e`, `A = [2]_q/2 − e`, `E = e`). A cup-cap `E` is rank one and cuts
two wires, so a P1 bond network is a tensor network whose cost is set by the bond graph, not by
the strand count. `spin_network_trace.py` (mpmath, 60 digits) agrees with the sparse engine of
#13807 to 4.4e-61 on five 9- and 12-strand words. The 18-strand prism bare trace drops from
1030 s to 0.6 s with the same ratio `0.00185990954521`. This is the treewidth route of
Maria (arXiv:1910.00477, quantum invariants FPT in the carving width) and, for the graph side,
Traldi (2005) and Makowsky (arXiv:2309.02933); the contraction order is chosen by `opt_einsum`.

**Route average.** Changing which strand of a nucleon carries which bond is the same as
conjugating that nucleon's cell `c` by a permutation braid on its three strands. Define the
route-averaged cell as `c̄ = (1/6) Σ_{w∈S₃} β_w c β_w⁻¹`, with two lifts: positive
(`β_w = T_w`) and negative (`β_w = T_w⁻¹`). This average is **a Reading, not derived**, and it
was **not preregistered**. The trace is linear in each cell, so one contraction with `c̄` in
every slot equals the average over all `6^A` assignments (1296 for ⁴He, 46656 for ⁶Li). The
free trace is unchanged. Bare cells still read exactly 6 (K₄) and 9 (prism). Script:
`route_average.py`, output `route_average.out.{txt,json}`.

| nucleus, graph | lift | L (bonds), uniform / primary | strong B (MeV) | vs AME |
|---|---|---|---|---|
| ⁴He, K₄ | fixed route (no average) | ratio < 0, no readout | — | — |
| ⁴He, K₄ | positive | 8.5912 / 8.5878 | 25.37 | −10.3 % |
| ⁴He, K₄ | negative | 8.3744 / 8.3777 | 24.73 | −12.6 % |
| ⁶Li, prism | fixed route (no average) | ratio < 0, no readout | — | — |
| ⁶Li, prism | positive | 10.1957 / 10.1946 | 30.11 | −5.9 % |
| ⁶Li, prism | negative | 10.1710 / 10.1767 | 30.04 | −6.1 % |

`B = L · E₀ ln[2]_q`, `E₀ ln[2]_q = 2.9532388 MeV`. AME is total binding (⁴He 28.296, ⁶Li
31.994 MeV); Coulomb is not subtracted, so the strong-only gap is a little larger.

What this shows, scope (a):

1. **The averaged cells add binding instead of removing it.** On the fixed routes the cells
   gave a negative trace ratio (no readout). After the route average both nuclei read well
   above the bare bond count: ⁴He +2.4 to +2.6 bonds over 6, ⁶Li +1.2 bonds over 9.
2. **⁶Li passes the P1 bond cap.** Bonds alone cap ⁶Li at 26.58 MeV (−16.9 %); with averaged
   cells the prism reads 30.1 MeV (−5.9 %). ⁴He moves from −38 % (#13472, one route) to
   −10 % to −13 %.
3. **The lift matters at the 2 % level** for ⁴He (8.59 against 8.37) and the labelling arm
   (uniform against primary) at the 0.1 % level. Neither lift is derived.
4. **This is not a closure.** Both nuclei stay under AME, the average is a chosen Reading,
   and these are two nuclei, not a table. It is the first route on which the cells help.

### Attack 1 redone on route-averaged cells (not preregistered)

A single bond reads exactly 1 with every cell and lift, so the clique subtraction `c₃ = L(K₃) − 3`
stands. With averaged cells (`route_average_coefficients.py`, uniform arm):

| lift | c₃ ppp / ppn / pnn / nnn | c̄₃ | c₄ pppp / pppn / ppnn / pnnn / nnnn | c̄₄ |
|---|---|---|---|---|
| positive | +0.501 / +0.586 / +0.689 / +0.815 | +0.642 | −0.204 / −0.125 / +0.042 / +0.419 / +1.576 | +0.175 |
| negative | +0.519 / +0.608 / +0.717 / +0.852 | +0.668 | −0.342 / −0.329 / −0.275 / −0.139 / +0.199 | −0.229 |

Band comparison (median R − 1, `band_comparison.py route_average_coefficients.out.json ...`):

| band | observed | positive, tet count | negative, tet count |
|---|---|---|---|
| 16–40 | +0.093 | +0.313 | +0.285 |
| 41–90 | +0.080 | +0.338 | +0.307 |
| 91–150 | +0.051 | +0.357 | +0.323 |
| 151–250 | +0.026 | +0.371 | +0.335 |

The sign is now right (P1 would pass) but the term is 3 to 14 times too large and it rises with
A where the deficit falls (P3 fails). So attack 1 is still negative on averaged cells, for the
opposite reason: single routes gave a term too small and of the wrong sign, the route average
gives one far too large. The same averaged cells put ⁴He and ⁶Li within 6–13 % of AME, so the
light nuclei and the bulk pull the average in opposite directions; the triangle term
(≈ +0.64 bond) is what overshoots in the bulk, where every nucleon sits in many triangles.

### q-weighted route average (owner ask, 2026-12-13: "q-strand weighted, like weak vertex averages")

Same average, but each permutation braid `β_w` is weighted by `q^{±2ℓ(w)}/[3]_{q^{±2}}!`. That is the
weak-vertex Gibbs weight per crossing (`qilp_weight_is_gibbs_up` in
`QOU/Nuclear/VertexAverageIdentities.lean`), the primary labelling weight, and the relabelling
weight of PR #11852. Script `route_average_qweighted.py` (a Reading, not preregistered).

| weight | lift | ⁴He (K₄), uniform | ⁶Li (prism), uniform |
|---|---|---|---|
| flat (above) | positive | 25.37 MeV, −10.3 % | 30.11 MeV, −5.9 % |
| `q^{+2ℓ}` | positive | 24.18 MeV, −14.6 % | 29.04 MeV, −9.2 % |
| `q^{+2ℓ}` | negative | 23.89 MeV, −15.6 % | 28.99 MeV, −9.4 % |
| `q^{−2ℓ}` | positive | 29.16 MeV, +3.1 % | 31.61 MeV, −1.2 % |
| `q^{−2ℓ}` | negative | 27.27 MeV, −3.6 % | 31.45 MeV, −1.7 % |

**The `q^{−2ℓ}` rows are not a result.** Under that weight the neutron-rich K₄ clusters lose
their readout: the averaged trace ratio of nnnn is negative on both lifts (−0.00158, −0.00061)
and pnnn is negative on the positive lift. The ⁴He ppnn ratio is falling toward that sign change
(0.00101 against 0.00247 flat), and `L = −ln(ratio)/ln[2]` grows without bound as a ratio nears
zero. So the closeness to AME comes from sitting near a sign change, and choosing this arm because
it lands near AME would be selection against the target. The `q^{+2ℓ}` weight, which matches the
primary labelling and the weak-vertex Gibbs convention, moves both nuclei away from AME (−15 %,
−9 %) and keeps every cluster ratio positive.

Attack 1 does not change: `c̄₃` is +0.63 / +0.65 (`q^{+2ℓ}`) and +0.62 / +0.65 (`q^{−2ℓ}`). For
`q^{+2ℓ}` the band `R − 1` is +0.24 … +0.35 against observed +0.093 … +0.026, still rising with
A. For `q^{−2ℓ}` `c̄₄` has no real value (negative nnnn ratio), so only the `n_tet = 0` arm exists,
and with the same `c̄₃` it overshoots the same way.

### How far P1 can go with averaged cells (the bulk cap)

Under P1 a nucleon has at most three bonds, so it lies in at most three triangles and the bond
graph has `t ≤ A` triangles, with equality only for disjoint K₄ clusters. On averaged cells the
reading is additive over cycles to the size measured here: a bond reads 1, a triangle about +0.64,
and longer cycles about 0. Checked exactly on the prism (2 triangles, 3 squares: 10.20 against
9 + 2·0.64) and on the truncated tetrahedron, a connected cubic ¹²C graph with 4 triangles and 4
hexagons (bare 18.0; with cells 20.54 to 20.58 on three labellings, against 18 + 4·0.64). So the
most a P1 nucleus reads is its best split into disjoint K₄ clusters. `p1_bulk_cap.py` finds that
best split (it may put the nucleons in pppp + nnnn clusters when that reads more, which is
generous):

| nucleus | B/A cap, positive lift | B/A cap, negative lift | AME B/A | gap (positive / negative) |
|---|---|---|---|---|
| ¹²C | 6.70 | 6.33 | 7.68 | −12.8 % / −17.6 % |
| ¹⁶O | 6.88 | 6.40 | 7.98 | −13.7 % / −19.8 % |
| ⁴⁰Ca | 6.88 | 6.40 | 8.55 | −19.5 % / −25.2 % |
| ⁵⁶Fe | 6.92 | 6.43 | 8.79 | −21.3 % / −26.8 % |
| ¹²⁰Sn | 7.05 | 6.51 | 8.50 | −17.1 % / −23.5 % |
| ²⁰⁸Pb | 7.11 | 6.54 | 7.87 | −9.7 % / −16.8 % |

MeV per nucleon, `E₀ ln[2]_q = 2.9532388 MeV` per bond, Coulomb not subtracted (so the strong-only
gap is larger). Scope (a), on the route-average Reading.

So with averaged cells, port rule P1 caps binding near 7 MeV per nucleon. The bulk needs about
8.5. Past ⁶Li the network has no room left to grow: every port is used, alpha clusters cannot
bond to each other, and the only gain left is +0.64 per triangle, at most one triangle per
nucleon. The bands overshoot (above) because the production complex has far more triangles per
nucleon than P1 allows. Both results point the same way: **P1 itself, one bond per quark strand,
is what limits heavier nuclei**, not the cluster coefficients. Two side facts: the neutron-rich
clusters read the most binding (nnnn 10.84 against ppnn 8.59), the same inverted isospin order
the corpus already records (`qou-kj4v`); and the cap would need a Lean count of triangles
(`t ≤ A` for maximum degree 3), which is elementary but not written here.

**K₃,₃ (the other cubic 6-vertex graph).** Bare cells read exactly 9.0 on the new evaluator (160 s; it is not planar, about 3e8 operations in 60-digit mpmath). The route-averaged cell run needs 40 such traces with heavier cells, so it was not run here. The prism is the P1 graph with the α + d shape (two triangles joined), so it is the one reported.

## Other bond types and the q-ILP choice (added after the preregistered runs)

Probe: [`bond_types_qilp.py`](../../computations/probes/strong_deficit_cluster_cycles/bond_types_qilp.py),
output `bond_types_qilp.out.{txt,json}` (35 s). Unit E0 ln[2]_q = 2.9532388 MeV.

**Which bonds the geometry allows.** In the two-row quotient every two-strand bond operator is
alpha + beta e. So the bond types (cup-cap E = e, crossings S = q - e and I = q^-1 - e, S^2, the
symmetric projector F = [2] - e) are one family, fixed up to scale by beta/alpha. The scale is not
fixed by the quotient, so a readout from a non-projector type depends on a normalisation choice.
That is why only E and the crossings are read here as candidates; S^2 and F are shown for contrast.

| bond, all six K4 edges | bare L | ppnn cells | pnpn cells | one bond |
|---|---|---|---|---|
| E (cup-cap, ruled) | 6.0 | 8.627 | 8.576 | 1.0 |
| S (positive crossing) | 4.208 | 3.196 | 3.195 | 0.701 |
| I (negative crossing) | 7.792 | 5.472 | 5.469 | 1.299 |
| S^2 | -1.035 | -1.037 | -1.037 | -0.173 |
| F = [2] - e | -3.560 | -3.641 | -3.641 | -0.593 |

Only E gains from the cells. The crossings lose about a third of their bare value, and S^2 and F
anti-bind.

**q-ILP choice.** The corpus rule ([q-ILP audit](2026-12-04-q-ilp-partition-function.md)) weights a
state by q^(-cost), cost = crossings. Under ruling A the minimum-cost state is the ground state,
which is E (cost 0), the bond already ruled. Nothing changes.

The Z-average over {E 0, S 1, I 1} (probe B, labelled comparison only) is the bond
0.6466 - 0.2862 e. One such bond reads 0.980. On K4 it reads 5.880 bare and 5.829 with uniformly
averaged cells (17.22 MeV for 4He, against 25.37 MeV for E). On the prism it reads 8.820 bare and
8.793 with cells (25.97 MeV for 6Li, against 30.11 MeV for E). So the averaged bond loses the whole
cell gain; it is further from AME than E, not closer.

**Port rule P1 relaxed (E bonds).**

- A strand carrying two bonds to different neighbours reads 2.0 bare, the same as two bonds on
  separate strands. Bare binding stays additive.
- Two bonds on the same strand pair read 0 (e^2 = [2] e, so the second bond adds nothing and the
  first is cancelled by the normalisation). A double bond is not a stronger bond.
- K4 with the i mod 3 port layout reads 6.0 bare and 7.414 with pnpn cells, against 8.576 for the
  P1 layout. The cell term depends on the layout, as noted in the caution below.
- K5 (two bonds per strand allowed) reads 10.0 bare, but with pnpnp cells the trace ratio is
  negative (-0.00154), so there is no readout. K6 and K7 bare did not finish in 20 minutes.
- With at most two bonds per strand the bare ceiling is 3 bonds per nucleon, 8.86 MeV/A, about the
  bulk value. Whether cells keep a positive ratio there is open; K5 says not on this layout.

Scope (a): these are readouts of single constructions; none excludes a bond type from a closure.

## Strands with two bonds: K5 layouts and two alpha clusters (added after the preregistered runs)

Probe: [`two_bond_strands.py`](../../computations/probes/strong_deficit_cluster_cycles/two_bond_strands.py),
output `two_bond_strands.out.{txt,json}` (142 s). Cup-cap bonds, route-averaged positive-lift cells.

**K5, 40 random port layouts** (each nucleon's four neighbours on three strands, at most two per
strand). With pnpnp cells, 20 of 40 layouts give a negative
trace ratio (no readout). The other 20 spread from 5.16 to 14.32 bonds. So on two-bond strands the
cell term is set by the layout, not by the graph, and no layout rule is in sight.

Trap, for the record: opt_einsum's RandomGreedy draws from Python's global `random`. A layout loop
seeded through the global generator repeats one layout over and over, which once looked like 119
of 120 layouts agreeing. The probe uses its own `random.Random`.

**8Be as two K4 alpha clusters plus k bonds between them** (each inter-cluster bond on a strand
that already carries one bond):

| k | no cells | ppnn ppnn | pnpn pnpn |
|---|---|---|---|
| 0 | 12.0 | 17.254 (50.95 MeV) | 17.151 |
| 1 | 13.0 | 18.254 (53.91 MeV) | 18.151 |
| 2 | 14.0 | negative ratio | negative ratio |
| 3 | 15.0 | 19.939 (58.89 MeV) | 20.011 |
| 4 | 16.0 | 17.283 | 17.227 |

- k = 0 is exactly twice the alpha readout.
- One bridge adds exactly 1.000 bond with any cells, as a single bond does.
- Beyond one bridge the cell term again depends on the layout and changes sign.

Comparison point: observed 8Be sits 0.092 MeV *above* two alphas (AME2020). In this model a
bridge binds the two alphas by 2.95 MeV, so it goes the wrong way for the 8Be − 2α difference. The
closer total for k = 1 (53.9 MeV vs AME 56.5) only reflects each alpha being 2.8 MeV short.
Scope (a).

## Layout average for two-bond strands (added after the preregistered runs)

Probe: [`layout_average.py`](../../computations/probes/strong_deficit_cluster_cycles/layout_average.py),
output `layout_average.out.{txt,json}` (27 min). By analogy with the route average, average the
bonded trace over port layouts; the free trace is layout-independent, so the readout uses the mean
ratio. It is a Reading. It is exact where the layout set is small, otherwise a seeded sample of 120,
with the standard error given.

**Correction.** The previous section said K5 reads 10.0 bonds without cells for every layout. That
was not measured (only the P1-like and i mod 3 layouts had been read bare). Measured over 120 sampled
layouts, 11 give a negative ratio even without cells.

| K5, 120 sampled layouts | mean ratio ± s.e. | readout of the mean | negative layouts |
|---|---|---|---|
| no cells | 8.78e-4 ± 1.49e-4 | 10.07 | 11 |
| pnpnp cells | 7.05e-4 ± 4.23e-4 | 10.39 | 55 |
| ppnnp cells | 6.94e-4 ± 4.25e-4 | 10.41 | 53 |

The standard error is about 60 % of the mean with cells, so the sign of the averaged ratio is
settled only at about 1.7 σ and the readout is not determined. Averaging does not stabilise K5.

| 8Be, ppnn ppnn cells, k bonds between the alphas | layouts | readout |
|---|---|---|
| 1 | 9, exact | 18.254 (53.91 MeV) |
| 2 | 81, exact | 18.815 (55.56 MeV) |
| 3 | 120 sampled | 20.30 (s.e. larger than the mean) |
| 4 | 120 sampled | mean ratio negative |

The exact k = 2 average reads 55.56 MeV against AME 56.50 (−1.7 %). That is again because the two
alphas are short: relative to two same-model alphas the inter-alpha term is +4.61 MeV, against
−0.092 MeV observed. The layout average makes the inter-alpha term larger, not smaller.

## Strand-route dependence of cell terms (new caution)

With a different P1 strand assignment for K₄ (bonds to earlier partners on a nucleon's lowest
strands, so the 0–2 and 1–2 transports cross), the bare value is still exactly 6, but ppnn with
cells gives `τ(bonded)/τ(free) = −0.0765`: a negative ratio, so no real binding readout. The
#13472 Tait route gives a positive ratio (L = 5.90). So the cell coupling is not a property of the
graph alone; any cell number needs a principled average over strand routes (as #13472 did for
K₃ with the Haar average over four choices), and the K₄ and attack-1 coefficients above are on
one route each.

## What remains open

The positive, A-declining many-body term (`qou-h1e0`, `qou-brng`) is not a bond-network cluster
term under P1. The candidates left are cell terms (production's faces/tetrahedra/hinges, which
#13472 Addendum 5 could not produce inside the TL network either) and the C2 count exponent of
#13745, which is still a Reading. The route average answers the earlier question: the −0.1 bond at
ppnn does not survive; averaged cells add +2.4 to +2.6 bonds on ⁴He. Open: (i) derive the lift
and the average (they are Readings now); (ii) the bulk overshoot of the averaged triangle term (+0.64 bond per triangle
against the few hundredths the bands allow), which says the averaged cell coupling is too strong
once a nucleon sits in many triangles; (iii) the bulk cap: with averaged cells P1 stops near 7 MeV per nucleon, so the next
question is how a nucleon carries more than three bonds (relaxing P1, e.g. a quark strand with
two bonds, or bonds between whole alpha clusters), which the new evaluator makes cheap to test. Tested since (section on other bond types): no other bond type and no q-ILP average helps; a strand with two bonds stays additive bare, but K5 with cells has no readout. Then (two-bond strands section): K5 cells are layout-dominated (half the layouts negative); a bond between alpha clusters adds exactly one bond, which overbinds 8Be relative to two alphas. Open: a derived layout rule for two-bond strands, and why the inter-alpha term should be near zero. The layout average (next section) does not close either: K5 stays undetermined, and the inter-alpha term grows to +4.6 MeV at two bonds.

## 2026-12-19: the route average is derived; the lift is removed

Preregistered, `computations/probes/route_average_center/`; Lean `QOU/Nuclear/RouteAverageCentre.lean`
(TL₃ Jones–Wenzl idempotent, killed by both generators, any algebra, sorry-free, axioms propext and
Quot.sound only). At q = 1 the flat route average equals the centre expectation
E_Z(c) = Σ_λ (χ_λ(c)/d_λ) p_λ of the cell algebra ℂ ⊕ M₂(ℂ) to 4e-62 on both lifts (Serre §2.6; the
expectation preserving every block character is unique, Goodman–de la Harpe–Jones ch. 2). At q₀ neither lift
is centre-valued, so both are non-canonical deformations; E_Z is the lift-free q-version. With E_Z cells:
⁴He 8.5036 bonds, 25.11 MeV (−11.2 %), labelling-independent; ⁶Li 10.1989 bonds, 30.12 MeV (−5.9 %).
Preregistered P2 ("between the lifts") holds for ⁴He and misses for ⁶Li by 0.003 bonds. The average is no
longer a Reading; the remaining gaps (light −11 %/−6 %, triangle overshoot in the bulk) are unchanged.
