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

## Chip-away round (owner, 2026-12-06: "Chip away. Narrow surface area unknown. Find attack vectors")
Preregistration 2: `computations/probes/gibbs_two_leg_gap_survey/PREREGISTRATION_2.md`; probe `probe2.py`, output `probe2_out.json`. All Conditional, scope (a), nothing wired.

| Open gap | One concrete test | Result | Unknown surface now |
|---|---|---|---|
| Edge-share jump 1/2 → z_D | T6: evaluate the braiding eigenvalue on V⊗V in the uniform and in the Gibbs product state | `z_D` equals the Gibbs product-state mean of Ř **exactly**; the uniform mean is `(3q²−1)/(4q)`, and `z_D − uniform = (q²−1)²/(4q(q²+1))`. At q₀: 0.61269 vs 0.60725, neither is 1/2. | The jump is **not** uniform→Gibbs at q₀ (1/2 is only the q = 1 limit of both). What is unknown: why a lone edge is evaluated in the Gibbs state and a shared edge is held at the classical 1/2. |
| Handedness D1 | T7: F = e2⊗e1* | F gets `(1−o)^-2`; F/E = `q⁴` exactly (1.518 at q₀). The factor is handed (q ↔ 1/q). | D1 is a real discriminator: whether β⁺ and β⁻ one-sided factors differ by q⁴. Needs scored β⁺ rows. |
| Uniform in place of Gibbs (D3) | T8: the density-matrix ratio; the state family q^(βH) | Per-leg ratio is `(Tr K/2)K⁻¹` (e1: `1/(1+o)`, e2: `1/(1−o)`). Markov scalar only at β = 1. | D3 becomes one statement: the scored amplitude is normalised by the classical state (dω_uniform/dω_Gibbs). Why is open. Same question as the edge-share row. |
| Rank | T9 (T3 earlier) | Colour singlet on W³: uniform/Gibbs = `([3]/3)³`, exact. Per-rep pivotal state gives every `z_r`. | Rank 2 and 3 stay axioms; no scored colour row. |
| Second scored process | Search of scored rows and audits for a different leg count | None found (no muon-decay, 2νββ or β⁺ row scored). | Unchanged: needs a new scored row. |

Ranked attack vectors **not yet tried** (judgement, not a finding; ranked by cost against the surface each would shrink):
| # | Vector | Shrinks | Cost |
|---|---|---|---|
| 1 | Score a β⁺ or electron-capture row with the E/F factors and compare to β⁻ (tests D1 and the q⁴ prediction) | D1, handedness | one scored row, no new theory |
| 2 | Derive the lone/shared edge difference as "which state evaluates Ř": uniform when two cells share the edge, Gibbs when one cell does | edge-share jump, D3 | one Lean statement over the Conditional classes |
| 3 | Muon decay as N = 4 legs (two charged-current vertices): score `(1+o)^-4` against `(1+o)^-2` | exponent, leg count vs d² | needs a muon-lifetime row |
| 4 | Neutral-current row: `1/(1−o²)` factor | the zero-weight prediction | needs a scored neutral-current quantity |
| 5 | Modular theory: dω_uniform/dω_Gibbs as a Connes cocycle, check whether it is a coboundary | D3 | literature (Connes, Takesaki) not held |
| 6 | Colour vertex: apply `([3]/3)^k` to the N30 colour factor | rank, N30 | no scored colour row |

## Ranked vectors run (owner, 2026-12-06: run them in order, others as backups)
Preregistration 3: `PREREGISTRATION_3.md`; probe `probe3.py`, output `probe3_out.json`; Lean `QOU/Core/EdgeEvaluationState.lean` (lean-direct exit 0, sorry-free). Scope (a), Conditional, nothing wired.

| # | Vector | Result | Verdict |
|---|---|---|---|
| 1 | β⁺ and electron capture with the E/F factors | Reversal gives `Q(p→n) = −Q(n→p)`, so one m_n − m_p needs one factor on both directions. The handed pair has `F/E = q⁴ = 1.51795` at q₀. A handed factor **on a Q-value** is therefore inconsistent (a 52 % contradiction between forward and reverse). It can only sit on a vertex amplitude or rate, or be symmetric in q ↔ 1/q. | **Negative (a).** D1 survives as an amplitude statement, not an energy statement. Scored nuclear β⁺/EC rows were **not run** (the production pipeline is not in this container); the q⁴ contradiction is algebraic and does not need them. |
| 2 | Lone vs shared edge as "which state evaluates Ř" | Lean, over a generic ring: `gibbsMean_eq_zD` (the Gibbs product-state mean of Ř is `z_D`), `uniform_gap` (`4(z_D − u)q(q²+1) = (q²−1)²`), and the class `EdgeEvaluatedInState` (lone → Gibbs, shared → bulk value), **no instance**. | **Statement made precise, not derived.** The class says what is assumed; it still gives no reason for the lone/shared split. |
| 3 | Muon decay as four legs | Predictions, no scored row: same-handed `(1+o)^-4` amplitude 0.6733 (rate 0.4533); handed product `(1−o²)^-2` amplitude 1.0220 (rate 1.0444). **Neutron decay also has two doublet vertices** (quark and lepton). Against `F_req = 0.824947`: `(1+o)^-4` is −18.39 %, the product is +23.88 %, `(1+o)^-3` −9.90 %. Only a single `(1+o)^-2` (−0.54 %) or `1/(1+2o)` (+0.35 %) is near. | **Tension, not support.** If the two-leg premise counts both vertices, the neutron row fails; a rule saying which vertex carries the factor is missing. The 0.54 % near-match was already selection-flagged (null hits 0.41). |

Backups tried (the other vectors from the ranked table): #4 neutral current and #6 colour vertex need a scored row that does not exist (untestable); #5 the Connes-cocycle reading of dω_uniform/dω_Gibbs needs literature not held (Connes, Takesaki). Not tried further.

New open question this produced (for the owner): **which vertex of a decay carries the factor, and is it on the amplitude or on the Q-value?** Vector 1 excludes the Q-value for a handed factor, vector 3 excludes counting both vertices; the only surviving form is one handed vertex amplitude.

## One-handed vertex amplitude (scope a, Conditional)

Probe `computations/probes/one_handed_vertex_amplitude/` (prereg first; `probe_out.txt`). Lean `QOU/Core/OneHandedVertexRate.lean` (lean-direct exit 0, class `OneHandedVertexRate`, no instance; `kms_ratio : 1+o = q^2 (1-o)` proved over a generic CommRing).

- P1 holds algebraically: KMS gives the handed ratio `q^2` per vertex, so the favoured leg carries `(1+o)` and the suppressed leg `(1-o)`. This fixes the ratio, not an overall `(1+o)^-1`.
- P2 (predicted FAIL) confirmed: a rate factor `(1+o)^-2 = 0.8205` stacked on the baseline tau_n (shared-G, Seng/CMS, 878.29 s, -0.01 %) gives 1070 s, +21.9 %. Decoys: `1/(1+2o)` +20.8 %, `(1-o)^2` +24.5 %, `q^-2` per vertex +23.2 %, `q^-4` +51.8 %; only the uniform (no factor) case passes tau_n.
- P3 confirmed: through the Q^5 phase space, rate factor 0.8205 equals a Q factor 0.9612. So the amplitude/rate reading and the Q reading are ONE correction, not two. The m_n offset favours it; tau_n disfavours it when it is stacked on a baseline that already matches. A consistent use must pick one level; tau_n then constrains the Q reading as well (about +2 % as already recorded).
- Verdict: no gap closed. Nothing wired as a Conditional row beyond the existing `OneSidedVertexNormalised` one; the new class is the statement a future derivation of the exponent would have to discharge.
- Literature: Wenzl 1988, Woronowicz 1987 and Habbestad-Neshveyev 2021 are held but NOT read in depth; Ocneanu, Carey-Rennie-Tong 0802.0317, Kaad-Senior, Klimyk-Schmuedgen, Connes-Takesaki are not held (upload list sent). Web pass not done.

### Literature read (2026-12-06, from qou-private uploads)
- READ (relevant parts): Carey-Rennie-Tong, arXiv 0802.0317, Prop. 10: the Haar state on SU_q(2) is KMS (beta = 1) for sigma_t(T_k) = q^{it2k} T_k, so the boundary relation carries a factor q^{-2k}; for k = 1 this is q^{-2}, the inverse orientation of our KMS ratio q^2 per generator (they work at 0 <= q < 1, we use q > 1). Consistent with our claim, not a derivation of it; our Lean statement is only the algebraic identity.
- READ (relevant parts): de Boer-Goeree, Markov traces and II_1 factors in CFT (markov.pdf), eqs (3.6)-(3.9): the Markov trace has TWO parameters, z for sigma_n and zbar for sigma_n^{-1}, and the link invariant uses (z zbar)^{-n/2} (zbar/z)^{w/2}. A handed vertex is natural in that setting (z != zbar), which is where our one-handed factor lives; it does not fix the exponent. Ocneanu's own paper is still not held (cited there as [9]).
- NOT read: Kaad-Senior, Connes-Takesaki, Van Daele, Maes-Van Daele, Neshveyev-Tuset 2014, Soltan.

### Literature read, second batch, and what it gives (scope a)
- READ (relevant parts): Kaad-Senior 2011 (arXiv 1109.2326), sec. 2: the left modular operator on the Haar GNS space is Delta_L = K^2, with sigma_L = partial_{k^2} (the modular identity sigma_L(x) = Delta_L x Delta_L^{-1}). So in that convention the modular twist is K^2, not K. It acts on the matrix-coefficient algebra, not on V, so it is not our Ad K on End(V); but the square is suggestive: the handed pair ratio q^4 = (q^2)^2 is the K^2-twist of the per-vertex q^2. Observation only, not a derivation.
- READ (relevant parts): Neshveyev-Tuset, CQG and their representation categories (preliminary 2014), sec. 1.7 and Prop. 2.4.10 / Ex. 2.6.11: the Woronowicz character f_1 = rho is the positive invertible element implementing S^2 with Tr pi(f_1) = Tr pi(f_1^{-1}); for G_q it equals K^{-2 rho}, and dim_q V = Tr pi(K^{-2rho}). Haar state h(ab) = h(b sigma_{-i}(a)) is KMS_{-1}, faithful on the reduced algebra (Cor. 1.7.4). For V the fundamental, rho_V is our K (up to inversion), so our Gibbs weights p+- = q^{+-1}/[2] are exactly rho_V / dim_q V. A statement of KMS UNIQUENESS was not found in the text, so no uniqueness claim is made.
- NOT read: Connes-Takesaki (held as upload "Download (4)", identified only), Connes 1973, Van Daele, Maes-Van Daele, Soltan; Ocneanu not held.

New Lean (`QOU/Core/OneHandedVertexRate.lean`, lean-direct exit 0): `markov_weight_ratio` and `uniform_not_markov`. For the 2-dim braid matrix, the partial trace Tr_2[(1 x D)R] with D = diag(a,b) is scalar iff a = q^2 b; the uniform weight a = b requires b(q^2-1) = 0. Combined with Neshveyev-Tuset 2.4.10 this says: the Gibbs weight is the pivotal element, and uniform evaluation of a vertex is not Markov for q != 1. Still NOT derived: (i) why a LONE edge uses the pivotal state while a SHARED edge uses 1/2 (the edge-share jump), (ii) the exponent 2 for the number of legs. Nothing wired; no Conditional row added.
