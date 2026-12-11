# Collisions between confined states: local minima and gaps with tunnelling

Owner guidance 2026-11-28 (ledger row in `docs/coordination/owner-rulings.md`):
only endpoints of a calculation need be confined; confined states are local
minima; a collision may or may not cover the gap between two of them.

## Formal layer (Lean, sorry-free, standard axioms)

`folio/quantum-observable-universe/lean/ToricConicOpt/CollisionBarrier.lean`,
namespace `QOU.Optimization.CollisionBarrier`. Abstract: states, symmetric
moves, height `h : S → ℕ`, predicate `Confined`, collision energy `E : ℕ`.
`Allowed E a b`: both ends confined, and some path from `a` to `b` stays at
height `≤ h a + E` (interior unconstrained). Proved:

| theorem | content |
|---|---|
| `allowed_iff_gap_le` | the transition is allowed iff `E ≥ gap a b` (least sufficient energy) |
| `allowed_threshold`, `height_diff_le_gap` | `h b ≤ h a + E`: an allowed jump never ends higher than the energy brought |
| `allowed_mono` | more energy never forbids a transition |
| `allowedConf_imp_allowed` | tunnelling only lowers barriers (stepwise-confined paths are a special case) |
| `allowed_reverse` | detailed balance: `gap(a→b) − gap(b→a) = h b − h a` |
| `reach_ultrametric` | the shared ceiling is an ultrametric: minima form a disconnectivity tree |
| `allowed_iff_of_bottom`, `metastable_iff_global_min` | if unconfined states cost nothing beyond crossings (every state descends to a common bottom), all barriers vanish and the only metastable confined state is the global minimum |

Confined = `FrobeniusFeasible` (thread "Tie confinement to γγ production"),
not an idempotent or block. Conjugation by an invertible photon preserves every
χ_λ, so elastic collisions never cross a gap (thread "Prove coherent q-tower
structure survives collisions").

## Consequence

The last row is a negative: with crossing count as the height and free
passage through unconfined states there are no metastable confined states.
Unconfined interior states must cost height. The probe uses the one-parameter
family `h_μ = crossings + μ·viol`, `viol` the negative character mass (reading
3, convention D, proton pin), `μ ≥ 0` formal. `μ = ∞` is the old impassable
rule (`jostle_barrier_probe`).

## Probe results (model units, q at the proton pin)

One particle `V^k ∈ H_3`, k = 0..12, moves k ± 1. Confined exactly at k ≡ 0 mod 3
(viol = 1.044, 0.911, 0, 1.171, 0.772, 0, 1.291, 0.630, 0, …).
`V^{3j+3}` is metastable iff `μ > min(2/v_{3j+2}, 4/v_{3j+1})`: V³ from μ ≈ 2.20,
V⁶ from ≈ 2.59, V⁹ from ≈ 3.18. Gaps at μ = 3.25: vacuum → V³ 6.96, V³ → vacuum 0.96,
V³ → V⁶ 6.51, V⁶ → V³ 0.51. Up-gaps are ≈ 6 (one V³ quantum of crossings) plus the
down-gap, as `allowed_reverse` requires.

Three-particle open chain (k_i ∈ 1..6, m_b ∈ 1..3, 1944 states): μ = 0 leaves only
the mirror pair (3,3,3;1,2)/(3,3,3;2,1), cost 30, and they interconvert at zero
gap. μ ≥ 3.5 recovers all 16 metastable states of the μ = ∞ rule, with finite
gaps ≈ 6.2–7.2 per extra V³ and ≈ 12.2–12.7 for two. The mirror gap is
`max(0, 0.0895 μ − 4)` capped at 4: the isomers tunnel through (3,3,3;1,1)
(viol 0.0895, cost 26) unless μ > 44.7, and the old barrier 4 holds only above μ ≈ 89.

## Open

μ is a free formal parameter; nothing here derives it. Candidates: the LP
dual of the reading-3 constraint (`lagr_barrier_probe`), or the
exceptional-divisor kernel normalisation (`EDMultiplier.lean`, itself a
choice). No momentum (conserved grading) is used: every move here has exponent
sum 0, so writhe gives no selection rule. The exceptional-divisor "reflow"
(`approach-to-exceptional-divisor.md`, three moments) names the SDP as a
thimble flow of a potential that the corpus never defines; this file does not
define it either.

## Round 2: μ from the LP dual (owner card, 2026-11-28)

Probe `computations/probes/collision_lagrangian_height_probe.py`, witness
`collision-lagrangian-height-probe.witness.json`. The float LP only locates the
dual point; μ*, g* and the primal mixture are certified in mpmath (bound gap
< 1e-15). Dual g(μ) = min_s (c − μ·χ) is the negative Legendre–Fenchel transform of
the crossing cost on character space; integrality gap = ILP − g*.

| system | μ* | g* | ILP | penalty c + μ*·viol | Lagrangian L = c − μ*·χ |
|---|---|---|---|---|---|
| V^k in H_3 | χ_(2,1): 1.3167 | 3.374 | 6 | only the vacuum is metastable (V³ needs μ > 2.196) | local minima = confined set {0,3,6,9,12} exactly; gaps up 7.2–7.8, down 1.4–1.8 |
| 3-particle chain | group(8,1) 1.087, alone (2,1) 0.959 / 1.330 / 0.959 | 18.52 | 30 | mirror pair only | degenerate: 27 of 35 local minima unconfined; the cost-30 optimum is not metastable |

q-scan, one particle, k ≤ 12 (scratch, not a witness): for q = 1.02, 1.05,
1.11, 1.15 the confined powers are {0,3,6,9,12} and equal the Lagrangian minima,
μ* ≈ 1.31–1.33. By q = 1.3 the period-3 pattern breaks (confined {0,3,5,6,8,9,11};
L-minima {0,3,5,8,11}), and at q = 1.6 and 2 the structure is gone.

So the LP dual fixes the single-particle height without a choice; it does not
fix a many-body height. The q-Navier–Stokes viscosity ν_q = (q−1)/(2q) has no
relation to μ* that was found; the structural analogue of μ* in Navier–Stokes is
the pressure (the multiplier of incompressibility), not the viscosity.
Furey 2018 (§4.3, minimal left ideal Cl(6)v): colour singlets at occupation 0 and
3, coloured states between them, a structural parallel to the endpoint rule only.

KG blocks (knots-particles-confinement, §Confined particles and shells):
def:collision-transition, prop:collision-gap-threshold (+ proof),
prop:collision-no-metastability (+ proof), rem:collision-lagrangian-height.

## Round 3: two particles, one bond (owner card, 2026-11-28)

Probe `computations/probes/collision_two_particle_probe.py`, witness
`collision-two-particle-probe.witness.json`. H_6, k_i in 1..6, m in 1..3 (108
states), reading 3 on the bonded group and on each particle alone. Same certified
dual as round 2 (bound gap 2.1e-16).

- **Dual not degenerate.** μ*: group(5,1) 0.95227, alone (2,1) 1.00324 on each
  particle; the optimal-face range of each multiplier is below 4e-9. g* = 11.088,
  ILP = 16 at (3,3;1), integrality gap 4.912. Relaxation mixture: (1,1;1) 0.398,
  (1,3;1) and (3,1;1) 0.259 each, (3,3;2) 0.085.
- **Penalty at max μ\*:** only (3,3;1) is metastable.
- **Lagrangian:** 9 strict local minima. Confined and metastable: (3,3;1),
  (3,6;1), (6,3;1), (6,6;1). Gaps up 7.684 (= L difference 6.021 + 1.663), down
  1.663, as detailed balance requires. Bond powers m = 2, 3 are confined but not
  minima. Unconfined minima: (1,1;1), (1,3;1), (3,1;1) at L = g* (tied with
  (3,3;1)), and (6,1;1), (1,6;1) at the next level.
- **Why the ties:** complementary slackness. Every state with positive weight in
  the optimal primal mixture has L = g* = min L. So the unconfined minima at the
  bottom level are exactly the relaxation's support. This is a property of any LP
  dual height, not of this system; it predicts the A = 3 flatness too.

Reading: the two-particle dual is clean (unique μ*, ILP optimum metastable, a
period-3 ladder per particle), but the dual height alone cannot separate the
integer optimum from the relaxation's unconfined support. A separating height
needs a term beyond the LP dual, e.g. a cutting plane or the SDP (Lasserre) lift.

## Round 4: two particles under reading 2, solved in MPFR (owner card, 2026-11-28)

Owner card "Test reading 2 on 2 particles first", then the ruling *"NO FLOAT"*
(owner-rulings.md, 2026-11-28): the solver itself must run in MPFR, not only the
certification. Solver: the `litlfred/clarabel.rs` fork, MPFR scalar with native
LAPACK kernels (PR litlfred/Clarabel.rs#8 adds the `sdp-system` feature, fixes the
Jacobi SVD stopping test, and makes `MpfrFloat` own its value; the earlier arena
handle leaked ~300 MB/s and got this solve killed). 400 bits, tolerance 1e-45.
At 280 bits the solve stalls near sqrt(eps) and ends AlmostSolved.

Same 108-state H_6 system as round 3 but with k_i in 0..6 (147 states). Reading 2:
the symmetric part of ρ_λ(w) is PSD on every live block of the bonded group, and
on the (2,1) block of each particle alone. Blocks (6), (5,1), (4,2), (3,3), with
dimensions 1, 5, 9, 5.

- **The matrix test moves the bond.** Reading 3 confines 27 states, reading 2
  confines 9: every bond power m = 1 and m = 3 fails (min eigenvalue of the
  (5,1) symmetric part ≈ -1.24 at (3,3;1), ≈ -1.88 at (3,3;3)), m = 2 passes
  (≈ +0.65 at (3,3;2)). Under reading 2 the bonded pair is (k_0, k_1; 2).
- **Dual value.** Certified g* = 13.0959920295968576018011513061010555923, equal
  to the primal mixture value to 4.3e-45. The 4.3e-45 is the solver's internal primal-dual
  gap. The input matrices were built at 40 dps (`chain_reaction_cascade_probe.DPS`),
  so g* is a value of the model only to about 1e-38; the trailing digits are
  not meaningful until the data are rebuilt at higher precision. The single-particle multipliers vanish
  (≈ 1e-47): the matrix multipliers Y_λ carry everything, with traces 0, 3.983,
  3.049, 0.576 on (6), (5,1), (4,2), (3,3).
- **Integer optimum is on the dual value.** (3,3;2), cost 20, has H = g*. The
  mixture also carries unconfined states, (1,1;1) with weight 0.423 the largest,
  so the complementary-slackness tie of round 3 persists under the SDP.
- **Metastable confined states**, (state, cost, H): (0,0;2) 8, 1.0528;
  (0,3;2) 14, 7.0371; (3,0;2) 14, 7.1100; (0,6;2) 20, 13.0376; (3,3;2) 20,
  13.0960; (6,0;2) 20, 13.1834; (3,6;2) 26, 19.0983; (6,3;2) 26, 19.1713;
  (6,6;2) 32, 25.1753. All nine reading-2 confined states are metastable, and each
  added V^3 raises H by ≈ 6.0.
- **Unconfined minima drop from five to two**: (5,0;1) and (5,3;1). A minimum at
  (2,3;1) seen in a float solve of the same SDP was a float artifact and is gone
  in MPFR.

Reading: the SDP height separates better than the LP height (two unconfined
minima instead of five, the full period-3 ladder metastable), but the tie between
the integer optimum and unconfined mixture support remains at the bottom level.

**Not yet redone without float.** The LP values of rounds 2 and 3 were located by
scipy and then certified at 80 dps. They are certified, but the locator was float,
which the 2026-11-28 ruling excludes; re-running them through the MPFR solver is
pending. The three-particle reading-2 SDP (n 2501, m 4444, 4.7M nonzeros) did not
finish one interior-point iteration in the generic MPFR solver after 15 minutes at
5 GB; how to solve it without float is an open owner decision.

## Round 5 (2026-11-29): three particles under the matrix test, certified

**Superseded:** the open item above. The three-particle reading-2 SDP is solved without float by a Schur-complement MPFR interior-point solver (384 bits) and certified exactly over Q. The certificate is documented in the annex, [`alg:collision-height-sdp-certificate`](../../folio/quantum-observable-universe/appendix-mass-binding-algorithms/collision-height-sdp-certificate.md).

- **Pass set.** 27 states pass the per-state matrix test, all with k_i ∈ {0,3,6} and m = (2,2). This is confirmed exactly at q̂ over all 3087 states by the h-adic thread, using link-pattern blocks, a meander form that is positive definite at q̂, and charpoly sign counts. It found no zero eigenvalues. (3,3,3;2,2) is certified by the (q−1)-adic truncation at order K = 12 (report: /mnt/project-files/hadic-matrix-test-2026-11-29/report.md). With all three particles present, the cheapest is (3,3,3;2,2) at cost 34; its least eigenvalue is 0.4439 on (5,4).
- **Exact cut at the rational pin q̂ = 1.1099785827513808075916690956107688798744991218736.**
  - g_L = 23.4020922291049901850209430826378222866721598744150833063286…
  - g_R = 23.4020922291049901850209430826378222866721598850129910773673…
  - width 1.0598e-44, from the 1e-45 blend toward (3,3,3;2,2).
  - Lower end: rational Ŷ = D⁻¹YD⁻¹ is shown PSD by exact LDLᵀ (shift 1e-60).
  - Upper end: rational mixture, exact LDLᵀ on every block.
- **Seminormal congruence.** The orthogonal form is D⁻¹M_sD with G = D² diagonal positive, so the PSD test is sym(M_s G) ⪰ 0 and the certificate needs no square roots. Verified over Q on all 5 blocks. Proved generally in `QOU/Confinement/CollisionSDPStructure.lean` (`symmPart_posSemidef_iff`), with `weak_duality` and the outer-relaxation lemmas; sorry-free.
- **Chained (pairwise) bound.** It imposes the two-particle matrix test on each adjacent pair through the Markov conditional expectation H_9 → H_6 and its strand-flip image. Interval-certified lower bound: 18.9190591458107288520869214409886344497201. The chain optimum's mixture is far from full-feasible: least eigenvalues are −0.77 on (8,1) and (7,2).
- **Three-body gap.** g* − g_chain ≈ 4.4830. Pimsner–Popa (λ(TL_9, TL_6) = q⁶/(q²+1)⁶) repairs give only g* − g_chain ≤ 6.396 (PR #10278); any repair that keeps w_chain fixed stops above 4.48.
- **Solver.** The 1944 LP rows factor exactly with rank 250 (1 + 6 alone characters + 243 words V₀ᵃV₁ᵇV₂ᶜB₀^{m₀}B₁^{m₁}, from V³ = 1 + h²V − h²V²). The factored solve reproduces the dense objective to 8e-60, 1.7× faster.
- **Scope.** The cut is at the rational q̂, not at the irrational q₀; an interval in q is not yet done.

### Round 5b: the cut holds on a ball in q, and the certificate is committed

The rational certificate is committed as `computations/probes/collision_height/a3-matrix-test-certificate.json`. It contains μ, Ŷ_λ, the mixture weights and the costs, all as rationals. `collision_height_cut_probe.py` checks it in about 11 s without the solver, rebuilding the words and Gram forms in ball arithmetic (arb, 600 bits) for every q in q̂ ± r.

| radius r | blend ε | g_L | g_R | width |
|---|---|---|---|---|
| 1e-50 | 1e-44 | 23.40209222910499018502094308263782228667215987428922… | 23.40209222910499018502094308263782228667215998039416… | 1.06e-43 |
| 1e-30 | 1e-24 | 23.4020922291049901850209430700515… | 23.4020922291049901850209536805… | 1.06e-23 |
| 1e-12 | 1e-6 | 23.40209221651870711… | 23.40210282701276108… | 1.06e-5 |
| 1e-9 | 1e-3 | 23.40207964281881341… | 23.41269013687588519… | 1.06e-2 |

The width is set by ε. The lower end moves by about 1.3e4·r, which is a ball-arithmetic overestimate. So even over r = 1e-9, which is far wider than the CODATA uncertainty of the proton pin, g* is pinned to 23.4021 ± 0.011. The chained bound is now certified on the same balls (`collision_chain_cut_probe.py`, certificate `a3-chain-matrix-test-certificate.json`, 17 checks, about 5 s per radius):

| r | blend ε | L_chain ≤ g_chain ≤ U_chain | width |
|---|---|---|---|
| 1e-50 | 1e-40 | 18.91905914581072885208692144098863444972017… ≤ … ≤ 18.91905914581072885208692144098863444972237… | 2.2e-39 |
| 1e-9 | 1e-4 | 18.91903612815047774… ≤ … ≤ 18.92056723989614777… | 1.5e-3 |

The minimiser is (3,3,3;2,2) at both radii and the binding block is the right-hand (4,2). So for every q in q̂ ± 1e-9 the three-body gap g* − g_chain lies in [23.40207964 − 18.92056724, 23.41269 − 18.91903613] = [4.4815, 4.4937]; it is strictly positive uniformly on the ball, and below the Pimsner–Popa ceiling 6.396.

One technical point. The conditional expectation is formed in the orthogonal (Hoefsmit) frame, not by the seminormal congruence used for whole blocks: a diagonal sub-block of a seminormal ρ_λ is not the seminormal form of the sub-shape, because the placement of 1 versus 1+aa′ follows the SYT order in λ. Measured, the seminormal-frame version lost about 2e-5 in L and its primal (4,2) block failed. The whole-block probe is unaffected.

Lean: `QOU.Confinement.CollisionSDP` now also proves the certificate-construction steps, all sorry-free:
- `blend_posSemidef` and `blend_posSemidef_of_div_le` (blend toward a strict point);
- `shift_trace_dist_le`, `shifted_dual` and `weak_duality_shifted` (shifted dual matrix);
- `dual_height_lipschitz` (parameter extension);
- `inf'_height_dual` and `weak_duality_inf'` (the dual height as a finite minimum).
