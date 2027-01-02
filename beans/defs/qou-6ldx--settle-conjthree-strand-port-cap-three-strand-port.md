---
# qou-6ldx
$schema: bean/1.0.0
title: 'Settle conj:three-strand-port-cap: Three-strand port cap of the production binding'
status: in-progress
type: task
priority: normal
tags:
    - needs-worker
    - result-completeness
    - observations
created_at: 2026-12-07T23:45:35Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-dtg1
targets:
    - 'conj:three-strand-port-cap'
---

Tracking bean for the conjecture block `folio/quantum-observable-universe/observations/three-strand-port-cap.ts` (conj:three-strand-port-cap, "Three-strand port cap of the production binding"). Lean carrier: `QOU.Nuclear.ProductionBindingHypotheses.ThreeStrandPortCap`.

## Done when
Either (a) the carrier is proved from the QOU axioms with no measured input and the block is promoted to a proved result (narrative statement, explanatory narrative proof, agreeing Lean), or (b) it is refuted or superseded and, with the owner's consent, retired to fsh-guts. Owner decides any change of statement.

Created by the observations result-completeness drain (epic qou-dtrs).


2026-12-13 (PR 14202, issue 14201): premise P3 (equal energy on every bond) fails on mixed-isospin graphs: edge channel weights w0 != w1 for every letter (V(2)^3: 0.003468 vs 0.007958). P2 saturation survives; uniform 3/d share is a bond average, not derived. Scope (a). Next: channel-weighted occupancy.


2026-12-13 (vacuum-ring rework, PR 14202, commits d6081cd1b/986e3e722). CORRECTION: the ruled bond word is the TL cup-cap e = q - sigma (owner 2026-12-07), channel ratio w1/w0 = 0.81807/0.40383 = about 2.0; the 2.3 figure earlier in this bean is the superseded V(2)^3 word. Results, exact in Z[q,q^-1]: star L(k) = k ln[2]_q for k=1..4 (no saturation at the 4th bond); strand tree 3 ln d; repeated bond 0; strand cycle tr = -q^{-+3} d^-2. Reading (unproved): trace counts a spanning forest of the strand graph; saturation only from strand cycles, not a cap of 3 per nucleon. Classical LP/ILP arms on nuclides not run. Nothing wired.


2026-12-13 later: Lean QOU/Nuclear/VacuumRingStrandCycle.lean (n=3 tree T=d, cycle T=-q^{-+3} d; sorry-free). Forest reading corrected: fails for repeated bonds (e^2 = d e gives 0). Forest-count model F B=eps(3A-1) scale-free vs AME: deuteron x6.6, heavy +12-17%; scope (a) negative, not wired. Open: cycle phases and arrangement sum.

2026-12-13 23:15Z (thread Derive weak-mixing running period). Later results, all scope (a), not wired:
- All-bond deuteron and 4He (tr(4He) = q^54 tr(2H)^2, ratio 2.0 vs AME 12.7).
- Isospin-weight bound: ratio stays 2.2.
- Classical LP occupancy: correction, the first comparison used the RETIRED capped rule. Against live production it helps A<=16 and is about 20 points worse for A>=40.
- Hybrid low-coordination cap (Addendum F, owner go 22:56Z): F1 reaches only 4He; F2 overbinds A>=16; both fail the prereg.
PR 14202 head 74d695651. Audit section 2c.

2026-12-15 (PR #14951, merged; issue #14950; owner ruling 2026-12-15). Restated as the budget cap: block states the placement (P1 one pair per bond, P2 min(3,d) pairs); proved for any budget b and nonnegative weights: shares in [0,1], total <= min(b,d), equal iff saturated, full weight when d <= b (PortCapBudget.lean, PortCapRestated.lean). Open: the budget b (3 vs W6's 6, bond-share thread), saturation from the trace, the split of min(3,d) among bonds, the edge rule (min vs product) and attainment of min for arbitrary marginals.

2026-12-22 09:25Z CLAIM (thread "Restate the three-strand port cap", session_01Qmmkt85ToaaBtxQ34JPSN2): Lean proof that min(c_u, c_v) is attained by a joint placement for any two marginal placements (comonotone coupling), ring-first, branch claude/port-cap-edge-min-7rv0kw. ETA 2026-12-22 12:00Z; if this note is not updated by 2026-12-22 16:00Z the claim has failed, take it over. Math PR waits for the owner's card.

2026-12-22 DONE (claim above): PortCapEdgeMin.lean on branch claude/port-cap-edge-min-7rv0kw: frechet_upper_sharp / exists_joint_eq_min prove min(c_u,c_v) is attained by a nonnegative joint placement for any two marginals (comonotone coupling, scale D kept, ring-first). lean-verify sorry-free, standard axioms, strangler diff clean. No PR yet: math PR waits for the owner's card. Still open: budget b, saturation from the trace, the split, which coupling the dynamics selects.

2026-12-22 11:40Z CLAIM (thread "Restate the three-strand port cap", session_01Qmmkt85ToaaBtxQ34JPSN2). Split gap: NOT rerun. The channel-weighted ground-state split is already probed on main both ways: b = 3 LP (port_cap_channel_weighted classical arms + live comparison: light better, heavy about 20 points worse) and b = 6 LP (light_nuclei_saturation_budget rule S6: overbinds everything, FAIL). Saturation-from-trace gap: Lean proof that a bond bringing a fresh strand is a Markov stabilisation (d·τ(x·g e g⁻¹) = τ(x)), so a strand forest of k bonds has d^k τ = τ(1) for EVERY k: the trace gives no cap at 3 (generalises the k ≤ 4 star probe). Branch claude/port-cap-trace-forest-7rv0kw, ETA 13:00Z, failure deadline 16:00Z.

Also tracks GitHub issue https://github.com/litlfred/qou/issues/12963 (#12963: Cell caps: production's geometric mean exceeds every port placement at the surface), linked 2026-12-22 when the owner chose "File all of them".

Also tracks GitHub issue https://github.com/litlfred/qou/issues/17112 (#17112: Port cap edge rule: prove min(c_u, c_v) is attained), linked 2026-12-22 when the owner chose "File all of them".

2026-12-22 DONE (claim 11:40Z): VacuumRingFreshStrand.lean on branch claude/port-cap-trace-forest-7rv0kw. fresh_bond: d·τ(x·g e u) = τ(x); forest_trace: d^k τ(x P_k) = τ(x) for every k; star_trace, fourth_bond: no saturation at the 4th bond. Proves for all k what the star probe found for k <= 4. Saturation of the vacuum-ring trace can only come from strand cycles. Sorry-free, strangler diff clean. PR waits for the owner's card.

2026-12-24, reread against main 6dec31ca1a8 (thread "Clear the stabilization platform chores"): the work recorded above is on main, so nothing here waits for a pull request. Next: conj:three-strand-port-cap is still a conjecture; what is missing is why the budget is b = 3 (class SaturatedBudgetPlacement). Proving or retiring it changes the binding input, so it needs an owner card.

2026-12-27 11:45Z CLAIM (thread "Derive the unbonded-contact binding weight", session https://claude.ai/code/session_0151ZZJxyNLrCSArV8tPUxWQ): why the budget is b = 3 (class SaturatedBudget...). Corpus and literature first, then a preregistered finite test. Will report DONE or a scope (a) negative here.

2026-12-27 RESULT (claim above): Lean QOU/Nuclear/NeutralBondBudget.lean. If each bond is colour-neutral on its own, using the corpus's 6 ports (3 out, 3 in), an occupied bond uses ≥ 2 ports, so b ≤ 3 with no ⁴He input (card_occupied_le_three). Three bonds force all ports used with one pair per bond (ports_eq_two_of_card_three), i.e. P1 and P2 at the maximum. W6 needs single-strand bonds, neutral only inside cycles (faces), so 3 is the edge budget. Open: saturation for d > 3, the split, and face/edge port sharing. Promoting the block needs an owner card. Audit docs/audits/2026-12-27-neutral-bond-budget.md.

## 2026-12-27 12:40Z — budget cited; face port sharing tested (PR 20695)
Owner card 12:05Z "Cite it and test face port sharing". conj:three-strand-port-cap now cites
NeutralBondBudget for P1 / b = 3 (still a conjecture). Preregistered probe
computations/probes/face_port_sharing/: separate face ports carry no face (contradicts
production's 4He face term); shared ports (face carried iff its 3 bonds occupied) match 4He
exactly (4 = 4); from 8Be up production's face mass exceeds the most three bonds per nucleon
can carry by 1.46-2.27x (8Be 8.83/5, 12C 14.17/8, 16O 20.44/9, 20Ne 26.02/14, 40Ca 58.29/40).
Lean FacePortSharing.card_triangles_le_card (max degree 3 => triangles <= vertices). Scope (a).
Still open: saturation for d > 3, split among bonds, edge rule, what carries production's
excess faces beyond 4He.

## 2026-12-27 13:10Z — extra faces are fractional placements (PR 20703, stacked on 20695)
Preregistered probe computations/probes/fractional_face_capacity/. Production's face mass P
lies between the uniform fractional share with least-corner faces (M_min) and a fractional
upper bound U at every nucleus (e.g. 12C: T_max 8, M_min 10.77, P 14.17, U 16.67; 40Ca: 40,
47.19, 58.29, 68). M_min > T_max from 8Be up. The M_min -> P gap is the geometric-mean face
weight, the face version of the open edge rule. U is an upper bound only and is not in Lean.
Still open: fractional optimum vs P, least-corner vs geometric-mean rule, saturation d > 3,
split among bonds.

## 2026-12-27 13:40Z — saturation derived (equal energy); split uneven (PR 20743)
Literature: Tutte f-factors (1952), Schrijver ch. 31-33, Lovasz-Plummer ch. 10. Preregistered
probe computations/probes/port_saturation_split/. Lean PortSaturation.saturated_of_ge_full: if
a 3-factor exists, every largest <=3-bond placement is one. 3-factors exist 4He..40Ca (counts
1, 6, 1818, 409591 to 16O). So equal-energy ground states give P2. Uniform mixture over ground
states splits unevenly: 16O 5-5 bonds 0.73, 5-9 0.40, 9-9 0.20 vs even 0.60/0.33. Even split
stays a separate premise. Untested: unequal pp/nn/pn energies, non-uniform ground-state weight.

## 2026-12-27 14:20Z — unequal pp/nn/pn bond strengths (probe unequal_bond_strengths)
Preregistered sweep r = w_pn/w_like in 1/4..4 plus Coulomb rows. Max-weight <=3-bond
placements: 4He, 16O saturate at all r; 12C for r < 2; 8Be only for 1/2 < r < 3/2 (exact
ties at the boundaries). U2 failed at 8Be. Post hoc: production's isospin bond energies
give d_pn/d_pp = 3.3139 (canonical_sign=True, proton q0); there 8Be (11 bonds) and 12C
(17) do not saturate. So P2 in the placement reading conflicts with production's
isospin energies at 8Be/12C. No Lean (no general condition found). Scope (a).

## 2026-12-27 14:15Z — owner restricted P2; thermal split negative
Owner card 14:02:21Z "Restrict P2 to equal strengths": block now says P2 derived for equal
bond energies only, fails at 8Be/12C at production isospin energies. Thermal probe
(thermal_bond_split, preregistered): no temperature x gives the even split; spread smallest
at x=1 (8Be .106, 12C .161, 16O .118), grows to 3-factor limit. Even split stays a separate
premise. Still open: fractional optimum; edge rule card (weakest end vs geomean).

## 2026-12-27 15:00Z — graph-weighted and q-counted split (owner asked 14:14Z)
Probe graph_weighted_split (preregistered): production edge weights lambda_e (cell share x
isospin d_kind) and q-strand counts ([2]_q per bond, [k]_q! per nucleon). No variant gives
the even split (spread 0.17-0.39). Additive W ground state saturates 16O only. As activities
lambda<1 gives ~1 bond/nucleon (scale-dependent). Even split remains a separate premise.

## 2026-12-27 18:30Z — q-ILP cost order (PR 20832); F38 cited and widened (PR 20860); fractional face optimum (PR 20918)
q-ILP cost order: crossings first places no bonds (20738 audit); action first or all pairs closed
then action gives 1-7 tied optima, gap 1.0 at some nucleon. F38 now cited in the port-cap block and
audits; owner card 16:13Z "Widen it" lists all four failed readings in F38 (PR 20860).
Exact fractional face optimum LP* (exact simplex over Q, certified duals, symmetry-reduced, checked
against full LP on 8Be/12C): 8Be 15/2, 12C 311/27, 16O 52/3, 20Ne 3005/144, 40Ca 50, below
production's face mass P by 17-25 %. Preregistered E1 (LP* >= P) failed. So P is not a fractional
placement in reading R2: either the geometric-mean face weight exceeds the 3-bond budget, or a face
is carried by fewer than 3 bonds. Still open: which of the two; edge rule; even split (F38).

## 2026-12-27 19:40Z — source of the face excess (PR 20939, stacked on 20918)
Exact LP*(b), certified: P needs a budget of 15/4 bonds per nucleon at 8Be, 12C and 16O, 7/2 at 40Ca,
and at most 4 at 20Ne (B1 pass, B2 fail). With faces carried by the mean of their bonds at budget 3,
P fits at 12C, 20Ne and 40Ca but not at 8Be (26/3) or 16O (20) (B3 fail). No nucleus-independent
reading tested reproduces P. Open: the edge rule, the even split (F38), and whether a budget of
about 15/4 bonds is a choice.

## 2027-01-02 neutral nucleons allow six bonds; the cap becomes a definition
PR 22893 (merged): neutral nucleons alone allow six bonds. PR 22895 (open): def:three-strand-port-cap, three choices counted. PR 22911 (open, after 22895): at a fixed even number of moved strands the fewest crossings make every bond neutral, so at most three bonds. What pays for a bond: thread "Find what pays for a nuclear bond".
