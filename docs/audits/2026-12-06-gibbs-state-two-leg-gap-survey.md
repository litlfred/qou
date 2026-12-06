# Gibbs vertex state and the two-leg premise: survey of the open gaps

**Date:** 2026-12-06 · Scope (a). Nothing wired, nothing Derived, no scorecard change, no Lean added (no new Conditional row). No measured value enters any check.
Preregistration (committed before the run): `computations/probes/gibbs_two_leg_gap_survey/PREREGISTRATION.md`. Probe and exact output: same directory (sympy, symbolic q).
Builds on PR 12543 (Gibbs state as vertex state), 12534, 12536, 12539, 12505, 12524 and the named-choice audits of 2026-12-05.

## Literature first
Quantum trace and Markov trace: Reshetikhin–Turaev, Turaev, Kassel, Ocneanu, Jones, Wenzl (as in `2026-12-05-states-and-electroweak-attack-N13-N12-N15.md`). Haar state of SU_q(2) equals the Gibbs weights on spin 1/2: Carey–Rennie–Tong 0802.0317 (held, used in 12543). KMS uniqueness on the full C*-algebra: Woronowicz, Klimyk–Schmüdgen, Neshveyev–Tuset (not held; listed as uploads needed in 12543). I found no source treating the weak vertex as an element of End(V), the two-leg reading below is the corpus's own; `End(V) = V ⊗ V*` and `E` as the top weight vector of the adjoint is textbook representation theory, not a new result.

## The new premise, stated exactly
P2L (owner, 2026-12-06): the weak vertex sits on two legs because the weak rep is two-dimensional. Exact form tested: a charged-current vertex is an operator in End(V) = V ⊗ V*, so it has two legs (in, out) for **any** V, and W± = E, F is the extremal (top-weight) vector of the adjoint triplet. This turns decoration D1/D2 of PR 12543 (extremal vector, N = 2) into one identification: "W± is E or F". D3 (the scored value is the uniform-state value) is untouched.

## Results of the new tests (exact)
| Test | Prediction | Result |
|---|---|---|
| T1 charged current E in End(V), uniform/Gibbs | (1+o)^-2 | **confirmed**, `(q²+1)²/(4q⁴)`. Decoys behave: neutral (zero-weight) H gives `1/(1-o²) = (q²+1)²/(4q²)`, different; spin-1 (d=3) E gives `([3]/(3q²))² = (q⁴+q²+1)²/(9q⁸)`, a square of its per-leg ratio, different base; K² state differs. So the exponent 2 comes from legs (End = V⊗V*), the base from d. |
| T2 edge-share jump 1/2 → z_D | negative | **confirmed negative**: `2 z_D = q (1+o)` exactly. Gibbs per-leg ratio supplies `(1+o)`; the leftover **q is the crossing eigenvalue**, not a state ratio. No integer k in {1,2,3} gives `(1+o)^k = 2 z_D`. |
| T3 Markov property at rank r | scalar only for pivotal D | **confirmed** r = 2, 3, 4: scalar `q^r`, so `z_r = q^r/[r]` (r=2 is z_D). Uniform, D⁻¹ and D² give no scalar. Each rep carries its own Gibbs/pivotal state, so one Gibbs state per rep gives every rank. The rank itself (N34) stays an axiom. |
| T4 N33: pivotal flips with the braid sign | predicted flip | **prediction failed**: with Ř⁻¹ the scalar is `q⁻²` for D = K and D = K⁻¹ gives no scalar. The pivotal element is fixed by which weight carries Ř's eigenvalue q, not by braid sign. N33 (K versus K⁻¹) stays a labelling ruling. |
| T5 N15: Gibbs on V1 vs tracial ½ | not tracial | confirmed: `p+ − 1/2 = (q²−1)/(2(q²+1))`, zero only at q = 1. Consistent with the N13/N15 audit (Tr_q/[2] replaces ½). |

## Gap-by-gap table
| Gap | Gibbs-state / two-leg premise | Verdict |
|---|---|---|
| **z_D as Markov parameter** | Markov property (scalar partial trace) forces D = K and gives `q³/(q²+1)`; KMS forces the Gibbs weight on End(V). Independent third route next to Ocneanu weights and strand removal (T3). | **Applies, supports; not new content** (N34 audit already had `z_r = q^r/[r]`). |
| **z_D at the edge-share jump 1/2 → z_D (PR 12425/12539)** | Gives a cap at depth 2 and the level-average reading; does not give the jump (T2: extra factor q). | **Silent on the jump.** Still underived. |
| **One-sided vertex factor, exponent 2 (12419, 12524)** | P2L plus W± = E/F gives exponent = legs = 2 (T1). Reduces D1/D2 to one identification. Not separable from the d² reading on scored rows (both give 2 at d = 2). | **Applies; narrows the Conditional class.** D3 and the identification W± = E/F stay hypotheses. |
| **Neutral current / Z** | Zero-weight vector gets `1/(1-o²)` instead of `(1+o)^-2`; a new, definite prediction. No scored neutral-current row exists. | **New attack option**, untestable on scored rows today. |
| **tau_n, V_ud, g_A (scored weak rows)** | N fixed at 2 for every charged-current vertex, so no per-row freedom. 12534: `(1+o)^-2` on Q moves tau_n about +2.1 % worse; rows cannot separate legs from d². | **Applies, no row closes** (known negative stands). |
| **N13 trace layer** | KMS/Markov route to the quantum trace, agreeing with the strand-removal route (A1, A2). | **Applies, redundant**: a second route to the same conclusion, no new input. |
| **N15 (1/dim V1)** | Gibbs state on V1 is `q/[2]`, `1/(q[2])`, not tracial. | **Applies, consistent** with the 12-05 audit. Owning thread decides. |
| **N32 antiparticle at q⁻¹** | `gibbs_swap` (12543): q ↔ 1/q exchanges p+ and p−. Antiparticle weights = Gibbs at 1/q. | **Applies as a Reading** of N32 (supports "reversed-braiding category"). |
| **N33 K versus K⁻¹** | Pivotal is fixed by Ř's eigenvalue convention, not braid sign (T4). | **Silent; prediction failed.** |
| **N34 rank two for weak** | P2L "2-dimensional rep" is N34's rank-2 axiom restated for V. | **Silent as a derivation.** |
| **Eightfold way / N30, N35, N36** | Each rep's own pivotal state gives z_r (T3); nothing selects rank 3 or the Fermi channel. | **Silent** (rank and channel stay axioms). |
| **Standard model rows N12, N42, hypercharge** | Gibbs weights do not enter anomaly or torus-link choices. | **Silent.** |
| **Mass compute (E₀, W_e, U-1, CAL-1)** | The Gibbs weight sets a ratio, not a scale. Electron-mass origin untouched. | **Silent.** |
| **Binding (n–p unit, shell, Coulomb, pairing)** | 12534 consumer scan vs decoys: null (0.37 per target). q-ILP weight is the Gibbs ratio p−/p+ exactly (identity, no number). | **Silent; no new lever.** |
| **Beta decay beyond the weak rows** | Vertex counts N = 1..4 on strong/EM vertices: writhe 0 gives factor 1; a handed photon factor is excluded by alpha_EM (12534). | **Silent beyond the weak vertex.** |

## What would change the verdicts
1. A scored process with a different number of doublet legs (2νββ with four vertices) or a non-doublet charged current: only that separates legs from d².
2. A derivation of the q in `2 z_D = q(1+o)`, or of why the level count equals the cell count: the only way the Gibbs reading reaches the edge-share jump.
3. A scored neutral-current quantity: tests the `1/(1-o²)` prediction.

## Routing
Concrete leads go by message to: the Gibbs-model thread (T1 identification; T4 failure), the edge-share thread (T2), the named-choices thread (N15, N32 readings), the neutron/weak-vertex thread (neutral-current option).
