# The reading-3 ILP as the crystal limit of a q-partition function

Date 2026-12-04. Probe: `computations/probes/q_ilp/q_ilp_partition_probe.py`, preregistration
`computations/probes/q_ilp/PREREGISTRATION.md` (committed before the run, a1e08f0ef).
Owner: "should ILP be q-ILPs somehow? using correct metrics".

## Literature

- Maslov dequantisation / tropical limit: the minimum of a linear cost over lattice points is the
  leading exponent of the generating function sum q^(-c.x) (Barvinok, *Integer points in polyhedra*, EMS 2008).
- Crystal limit: at q = 0 canonical bases become lattice points of string / MV polytopes and
  q-transition maps become piecewise-linear (Kashiwara; Kamnitzer, Annals 2010); for the 3D R /
  tetrahedron equation as a PBW transition matrix see Kuniba–Okado–Yamada, SIGMA 9 (2013) 049.
- q-weighted lattice-point counts: Chapoton, *q-analogues of Ehrhart polynomials*, arXiv:1301.1844.
- Reading list: project file `ilp-polytope-qtet-2026-12-04/reading-list.md`.

## Object

Same 1944 states, reading-3 constraints and cost as `photon_pair_chain_hadic_probe.py`.
Z(q) = sum over feasible s of q^(-cost(s)), weight 1, exact in Z[q, q^-1].

Feasible states: 40 (same set at q0 and under the (q-1)-adic germ). By cost c:

| c | 30 | 34 | 36 | 38 | 40 | 42 | 44 | 46 | 48 | 50 | 52 | 56 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| N(c) | 2 | 1 | 6 | 2 | 3 | 6 | 6 | 3 | 2 | 6 | 1 | 2 |
| share of Z(q0) | 0.157 | 0.052 | **0.252** | 0.068 | 0.083 | 0.135 | 0.109 | 0.044 | 0.024 | 0.058 | 0.008 | 0.010 |

## Checks (all as preregistered)

- P1 pass: the leading term of Z as q -> infinity is 2 q^-30, the ILP optimum (cost 30, states (3,3,3,1,2), (3,3,3,2,1)).
- P2 pass (prediction held): the ILP optimum carries 15.7 % of Z(q0), not a majority.
- P3 pass (prediction held): the modal level at q0 is cost 36 (6 states, 25.2 %), above the ILP optimum.
- P4: the ILP optimum reaches half of Z only for q >= q_dom = 1.34323759061080847..., above q0 = 1.10998.
- P5 pass: the feasible set is the same at q0 and under the germ reading.

## P6: Markov-trace weight (addendum, preregistered 4de9b75fa)

Weight w_s = tr_D(word_s) (convention D, SU(2) hook-content y_λ, Σ y_λ f^λ = 1), exact at q0.
All 40 weights are positive (0.183 to 1.062). The ILP optimum's share falls to 10.3 % (prediction < 1/2 held);
the largest level is now cost 40 (22.7 %), then 36 (16.5 %) and 34 (14.2 %).

## Owner ruling and probe B (P7, preregistered)

Owner (16:26Z): *"A , explore B as probe to see what happens"*: the ILP pick is the ground
state and Z(q0) gives its spread (A); averaging over Z(q0) is a labelled probe only (B).

| Observable | ILP pick | Z-average, weight 1 | Z-average, trace weight |
|---|---|---|---|
| Markov trace tr_D | 0.2543 | 0.386 ± 0.323 | 0.656 ± 0.411 |
| cost (crossings) | 30 | 39.0 ± 6.0 | 39.2 ± 5.6 |

(± is the Z-spread.) Prediction held: the mean cost exceeds the ILP cost by more than one
spread. Under ruling A the spread of tr_D is larger than the ILP value itself, so the
ground-state pick is far from the Z-average; under B the trace moves by +52 % (weight 1) or
+158 % (trace weight). Production unchanged.

## P8: Ehrhart reading (preregistered Addendum 3) — fails as stated, sharper structure found

Seen at k ≤ 6, m ≤ 3: the 40 feasible states are {3,6}³ × {(1,2),(2,1),(2,2),(2,3),(3,2)}.
Extended run k ≤ 12, m ≤ 4 (`q_ilp_ehrhart_extend.py`, witness `..._k12_m4.witness.json`): 770 feasible states.

- **k part holds through k = 12 (see the Correction below: only through k = 22).** The single-strand condition (cheb₂(k) ≥ 0 at q0) is k ≡ 0 (mod 3) in this range. The old cap k ≤ 6 was the only upper bound.
- **m part fails as predicted (diamond).** For 62 of 64 k-triples the allowed (m0, m1) are exactly the pairs
  that are **not both odd** (a parity condition, i.e. a union of cosets of 2ℤ², not a polytope); in m ≤ 3 this
  coincides with the diamond. For the two triples (12,12,9) and (12,12,12) the pair (1,1) is also allowed,
  so the product structure has a small exception at large k.

**Consequence (Ehrhart / Brion reading).** Ignoring the two exceptions, the uncapped feasible set is a lattice
cone in k times a parity class in m, and its q-partition function is a rational function in q (Stanley/Brion
cone generating function), convergent because q0 > 1:

  Z_∞(q) = (y/(1−y))³ · [ (x/(1−x))² − (x/(1−x²))² ],  y = q^-6, x = q^-4.

The cap on the box plays the role of Ehrhart's dilation n; capped sums over k/3 ≤ n are polynomials in the
q-integer [n]_{q^-6} (Chapoton, arXiv:1301.1844; Beck–Kunze, arXiv:2505.22900). The ILP optimum (cost 30) does
not change with the cap, but its share falls as the box grows: 15.7 % (k ≤ 6, m ≤ 3) → 4.8 % (k ≤ 12, m ≤ 4)
→ 2.4 % (uncapped, Z_∞). So under ruling A the spread grows with the dilation, and the uncapped object is exact.

Crystal reading: Kuniba–Okado (arXiv:1208.1586) show the 3D R / K matrix elements are polynomials in q whose
q = 0 limit equals the tropicalisation of birational maps. That is the same "combinatorial = q → 0 / tropical
limit of a q-polynomial object" structure as ILP = leading term of Z here.

## Polytope check (Chapoton Thm 2.1 / Beck–Kunze) and the exact closed form

Question (coordinator, for the owner's "dispatch siblings on all"): are the feasible states the lattice points
of a polytope with a cost that differs at the two ends of every edge?

- **Not a polytope.** In k the feasible set is the cone 3ℤ_{>0}; in m it is the parity class "not both odd",
  a union of cosets of 2ℤ² inside ℤ²_{>0}. Only the old box made it look like cube × diamond.
- **Genericity fails where it matters.** On the would-be diamond the cost 4(m0+m1) is constant on the edge
  (1,2)–(2,1). That tie is exactly why the ILP has two optima, (3,3,3,1,2) and (3,3,3,2,1).
- **Chapoton applies to the k factor.** With k = 3k', k' ∈ [1, n] (dilation n = tower cap), the k factor is
  (q^-6 [n]_{q^-6})³ with [n]_x = (1 − x^n)/(1 − x): a polynomial in the q-integer, Chapoton's form.
  The m factor is a Brion cone sum over a parity class.
- **Exact closed form (verified).** For caps k ≤ 3n, m ≤ M:

  Z_{n,M}(q) = (q^-6 [n]_{q^-6})³ · Σ_{1≤m0,m1≤M, m0·m1 even} q^{-4(m0+m1)} + E(q),

  where E collects the exceptional states. At n = 4, M = 4 this equals the enumerated Z exactly (rational
  arithmetic at q0), with E = q0^-74 + q0^-80 from the two states (12,12,9,1,1) and (12,12,12,1,1).
  So the 4096-box enumeration is replaced by a product formula plus a short exception list.

## Correction (same day): the k condition is quasi-periodic, not a cone

The single-strand reading-3 polynomial has a closed form. With s(q) = q² − 1 + q⁻², the recursion in the
probe is a Chebyshev recursion, cheb₂(k) = λ^k + λ^-k = 2 T_k(−s/2), where λ + λ⁻¹ = −s. Writing
cos θ(q) = −s/2, the condition is cos(k θ(q₀)) ≥ 0.

- At q = 1, s = 1 and θ = 2π/3 exactly, so the condition is exactly 3 | k (period three).
- At q₀, θ − 2π/3 = 0.02542, so the period drifts. Exact rational check (Fractions, k ≤ 259):
  3 | k holds only through k = 22. k = 23 (≡ 2 mod 3) is the first non-multiple that passes, and
  k = 63 is the first multiple of 3 that fails. The allowed set is a Sturmian (Beatty-type) set
  {k : cos(k θ(q₀)) ≥ 0}, not a cone.
- So the "k is a cone" statement of P8 holds only for k ≤ 22, and the Z_∞ product formula above is a
  truncation of the true uncapped Z. The ILP optimum (k = 3) is unaffected because the cost increases with k.
- The exactly periodic object is the q = 1 limit, not q₀. A Lean theorem "passes iff 3 | k for all k"
  at q₀ would be false; the true statements are the closed form cheb₂(k) = 2 T_k(−s/2) and period three at s = 1.

## Reading

The ILP is exactly the crystal (q -> infinity) leading term of the q-partition function, so it
is not wrong; but at q0 it is not the dominant term. Any claim that the ILP state is "the" state
at q0 therefore rests on the crystal limit, not on q0. With the production Markov-trace weight the ILP optimum is even less dominant (10.3 %).
No production number changes. No empirical value enters.
