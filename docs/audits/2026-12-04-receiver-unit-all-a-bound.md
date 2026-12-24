# Receiver-unit all-A bound for the sequential-capture defect (2026-12-04)

Thread: "Bound states for every A, one receiver unit". Sibling of the sequential-capture thread
(rounds 1–9, `/mnt/project-files/sequential-capture/findings.md`); that thread keeps the Lean
bond-word identity and the A = 5 size-4 run. Preregistration (written before any computation):
`/mnt/project-files/receiver-unit-bound/preregistration.md`, items U1–U6.

## Question

Rounds 5 and 9 bound the product-rule defect by a Kotecký–Preiss (KP) sum on the complete bond
graph. That sum grows with A because a bond lies in C(A−2, m−1) same-receiver m-sets, so the bound
holds only up to A ≈ 452 (sizes ≤ 3). Can grouping all bonds into one receiver into a single unit
give a bound for every A, and if not, why not?

## Literature first

- Kotecký–Preiss and Fernández–Procacci, abstract polymer models
  (`library/arxiv-math-ph-0605041v2`); necessary and sufficient conditions
  (`library/s10955-022-02992-6`); Penrose tree-graph identity (`library/arxiv-1508.07379v2`);
  Lebowitz–Penrose virial bounds (`library/arxiv-1303.6444v3`). All need a per-polymer size bound
  for every size, and a bounded count of polymers through a site. On a graph of maximum degree Δ
  the connected sets of size m through a vertex number at most (eΔ)^(m−1) (lattice-animal bound).
- Mean field (`library/arxiv-1409.2849v1` §3.3, Curie–Weiss): on the complete graph a cluster
  expansion is uniform in N only when couplings are scaled by 1/N (Kac scaling). Unscaled couplings
  give a superextensive log partition function. Our bonds are not scaled with A.
- Corpus: `QOU.Mass.CoordinationSaturation` (`complete_graph_no_saturation`,
  `bounded_degree_saturates`) already proves that complete-graph coordination cannot saturate and
  bounded degree does, for a single per-bond energy. The result below is the same dichotomy one level
  up, for the cumulant clusters rather than the bonds.
- Corpus Ursell/Mayer Lean (`UrsellPartitionFunctionB3`, `MayerThreeBodySign`) concerns the
  interface-letter bond weights, a different object; not used.

## Results

### Lean (sorry-free, no measured input): `QOU/MassTheory/ReceiverUnitCount.lean`

lean-direct (`-DautoImplicit=false -s 65536`) exit 0 against the restored cache; `#print axioms`
on all six declarations: propext, Classical.choice, Quot.sound only.

| theorem | statement |
|---|---|
| `sum_choose_two_range` | complete capture: same-receiver pairs ∑_{j<A} C(j,2) = C(A,3) |
| `sum_choose_two_le` | every in-degree ≤ d ⇒ same-receiver pairs ≤ A·C(d,2) |
| `bounded_lt_complete` | for every d and A ≥ 2d+3, A·C(d,2) < C(A,3) |
| `card_triangles_le` | on any capture relation, closed triangles ≤ same-receiver pairs |

### Measured (exact rational at the proton-pin q0, z_D, A = 4 ppnn; `receiver_unit_bound_probe.py`)

| cluster | K − 1 |
|---|---|
| same-receiver pair (all four) | +5.42421904452e-5 |
| triangle (both) | −1.91303893466e-5 |
| same-receiver triple | −7.98731047637e-7 |

- U1 MISSED: I predicted pairs and triangles of one sign. Triangles are negative. Signs alternate.
- U2 held: the k = 3 receiver unit, log u₃ / C(3,2), is 0.99509 × log K_pair.
- U4 held: d_max = 471 (below).
- U5 withdrawn: it assumed coherent signs.
- U6 (size-4 sign and size) waits on the sequential-capture thread's A = 5 run.

### B1. A bound for every A at bounded degree (Conditional)

The multiplicative cumulants give the defect exactly, as a finite sum:
log(atom · free^(|S|−1) / ∏ single) = ∑_{T ⊆ S, |T| ≥ 2} log K(T). So no convergence theorem is
needed at fixed A; an A-uniform statement only needs a per-bond sum that does not grow with A:

  |log D| ≤ ∑_{b ∈ S} s(b),   s(b) = ∑_{T ∋ b connected} |log K(T)|.

Hypotheses:
- (H1) Locality: K(T) = 1 unless T is connected (shared receiver or closed triangle), and K(T)
  depends only on T's local configuration. Lean: Markov move for over and under transports (PRs
  11164, 11168) and the bond-word identity (`insHom_overBond`, `insHom_underBond`,
  `towerTr_overBond_block`, `towerTr_underBond_block`, PR 11182). What remains is reading
  `hecke_flint.bond` as having that shape.
  Measured exactly at A ≤ 5 (PRs 11151, 11163).
- (H2) Size bounds for every size: |log K(T)| ≤ κ_|T|. Measured: κ₂, κ_tri, κ₃ above. Sizes ≥ 4: open.
- (H3) Bounded degree: every nucleon is an endpoint of at most d bonds.

Under H1–H3, s(b) ≤ s(d), independent of A, so |log D| ≤ |S|·s(d) ≤ (dA/2)·s(d): the defect is
extensive, a bound for every A. With sizes ≤ 3 only, s(d) ≈ c2(d−1) + c_tri(d−1) + c3·C(d−1,2), and
the KP form S(d) ≤ 1/(3e) holds for d ≤ 471. At fcc coordination d = 12 the per-nucleon size-2/3
log defect is at most 5.0e-3.

What H2 must supply for sizes ≥ 4, stated precisely: with the crude lattice-animal count
(connectivity degree ≤ 3d), a geometric decay κ_m ≤ c ρ^m needs 3edρ < 1. With ρ = c3/c2 = 0.0147
that is d ≤ 8, which does NOT cover d = 12. Covering d = 12 needs either a faster decay or the
actual shapes of connected size-m clusters (same-receiver sets number C(d−1, m−1), which carries a
factorial). This is the open input, not the counting.

### B2. Why not on the complete graph

1. Counting (Lean): C(A,3) same-receiver pairs and C(A,3) triangles. Any bound built from
   per-cluster sizes is cubic in A, quadratic per nucleon (`bounded_lt_complete`).
2. Signs alternate (measured). So the truncated series is not a bound either way: the signed
   size ≤ 3 sum C(A,3)(c2 − c_tri) − C(A,4)c3 is +2.5 at A = 100 and −8.6 at A = 208. Truncation
   at fixed size is not uniform in A.
3. One receiver unit (Reading, not Derived). If within a receiver the cumulants keep alternating
   geometrically, K_m − 1 ≈ c2(−ρ)^(m−2), the unit sums to
   log u_k ≈ (c2/ρ²)((1−ρ)^k − 1 + kρ), which grows LINEARLY in k beyond k ≈ 1/ρ ≈ 68
   (slope c2/ρ = 3.7e-3 per bond), not like C(k,2). This is how the receiver unit removes the
   C(A−2, m−1) blow-up. But on the complete graph the in-degrees are 0,…,A−1, so the summed units
   still give ≈ 1.8e-3·A per nucleon: superextensive, now linear rather than quadratic. Triangles
   (inter-unit) have the same count and are not resummed by this grouping.

So: an A-uniform per-nucleon bound cannot come from the complete capture graph by any resummation of
these clusters. It holds at bounded degree (B1) given H1–H2. This matches the corpus ruling that
complete-graph coordination is excluded by saturation.

## Not established

- H2 for sizes ≥ 4 (round 9 measures size 4; U6 predicts its sign and size).
- That the production `hecke_flint.bond` word has the Lean bond shape (PR 11182 covers the identity).
- Which capture graph production uses for A ≥ 5. If it is complete, B2 applies to it.

## Addendum (2026-12-04 ~03:40Z): U6 scored

Size-4 values from the sequential-capture thread (round 9; A = 5, pnpnp, T4 = {(0,4),(1,4),(2,4),(3,4)},
proton-pin q0, z_D, 80 digits; over and under identical to 75 digits; witnesses
`sequential-capture-quadruple-{over,under}.witness.json`, branch `claude/project-thread-qc2vig`):
pairs +4.750044675e-5 (all 6), triples −7.405748393e-7 (all 4), T4 +7.241964338e-9.

- U6a held: K(T4) − 1 > 0, so the sign alternates again (+, −, + at sizes 2, 3, 4 into one receiver).
- U6b held: 7.24e-9 is 0.61 × the predicted 1.18e-8, inside the factor-3 window.
- The decay ratio falls: c3/c2 = 0.0156, c4/c3 = 0.00978. Faster than geometric at size 4.

Consequence for B1, Conditional (an extrapolation, not a bound): if the ratio stays at or below
0.00978 for every size ≥ 4, the crude lattice-animal condition 3edρ < 1 holds for d ≤ 12.5. That
just covers fcc coordination d = 12. With ρ = 0.0156 it would cover only d ≤ 7. Whether the ratio
keeps falling at size 5 is not measured.

The geometric KP model on the complete graph gives A_max = 235 with these values (sequential-capture
thread). That remains a finite window, consistent with B2.

## Addendum 2 (2026-12-04): the decay hypothesis as a Lean conjecture class

`QOU/MassTheory/ReceiverUnitClusterBound.lean` (lean-direct exit 0, `-DautoImplicit=false`;
axioms `propext`, `Classical.choice`, `Quot.sound`; no `sorryAx`).

| Item | Status |
|---|---|
| `abs_cluster_sum_le`: if every bond's clusters through it sum (in absolute value) to at most `s`, the whole cluster sum is at most `|S| · s` | **Proved** (finite Möbius bookkeeping, any finite bond set) |
| `UniformClusterDecay F s`: that per-bond bound holds with one `s` for every `A` | **Open conjecture class, no instance** (measured support: sizes 2–4 only) |
| `defect_le_of_uniformClusterDecay`: under the class, `0 ≤ s` and at most `d · A` bonds, the defect is at most `d · s · A` | **Proved conditional on the class** |

No measured value enters the Lean. The class is the compiled conjecture a Conditional row
would cite; no ACCURACY.md row is added here (owner decision).
