---
# qou-ni4b
$schema: bean/1.0.0
title: 'GAP: SU(3) colour action on the QOU three-strand Hecke state space — abstract module exists, framework-native action open'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
    - 8f-colour
created_at: 2026-07-31T19:56:30Z
updated_at: 2026-12-16T22:45:49Z
parent: qou-8lxd
---

2026-08-02 sharpened status.

This is now strictly the framework-native colour-action gap.

- CLOSED precursor: the abstract colour-action class is already satisfied on the octonion base module `O = C ⊕ C^3` (`sm-colour-stabilizer-action`; `OctonionColourActionBaseModule.lean`). So this is no longer 'octonion fragments only'.
- OPEN content: construct an injective colour action on the framework's own three-strand Hecke / braid-state module, not merely on some faithful module somewhere.
- Required strengthening for real closure: the action should target the QOU three-strand state space and be compatible with its Hecke / braid structure.

Keep this bean separate from qou-d7h1: colour SU(3) acts on the underlying strand state space; flavor SU(3) organizes hadron multiplets.



## Claim reset 2026-10-04

Was in-progress with no bean update since 2026-08-02 and no main commit naming it since 2026-09-20 (owner decision 3). Re-claim with `bun run beans:claim` if you pick it up.

## Progress update 2026-11-16 (PR #8139, `0435e799b9eb320f989c979717153b33245cefc1`)

Formalized the exact 3-strand Hecke vs $\mathfrak{su}(3)$ dimension, derived commutant Lie algebra, and reality/cubic-anomaly obstructions in `folio/quantum-observable-universe/lean/QOU/StandardModel/ThreeStrandColourTowerCP.lean` (wired into `QOU.lean`, `0` `sorry`, `0` custom axioms) with 50-dps + symbolic probe `computations/probes/three_strand_colour_tower_cp_probe.py`:
- `h3_wedderburn_dim_sum`: $\dim H_3(q) = 1^2 + 2^2 + 1^2 = 6 = 3!$.
- `h3_irrep_dim_lt_su3_fund` & `specht_end_dim_lt_su3`: every irreducible Specht module $V_\lambda$ of $H_3(q)$ has $\dim V_\lambda \le 2 < 3 = \dim_{\mathbb{C}} \mathbf{3}$ and $\dim \mathrm{End}(V_\lambda) \le 4 < 8 = \dim \mathfrak{su}(3)$.
- `h3_commutant_derived_lie_dim_eq_three`: the derived Lie algebra $[\mathrm{End}_{H_3}(H_3), \mathrm{End}_{H_3}(H_3)] \cong 0 \oplus \mathfrak{sl}_2 \oplus 0$ of the 6D regular commutant has dimension $0 + 3 + 0 = 3 < 8 = \dim [\mathfrak{su}(3), \mathfrak{su}(3)]$.
- `specht21_vs_su3_triplet_obstruction` & `schurWeyl_su3_three_strand_decomp`: at real $q_0 > 1$, $V_{(2,1)}$ is real self-conjugate ($C_3 = 0$), whereas $\mathbf{3}$ of $\mathfrak{su}(3)$ has non-zero cubic Casimir anomaly $C_3(\mathbf{3}) = -C_3(\bar{\mathbf{3}}) \ne 0$ ($\mathbf{3} \not\simeq \bar{\mathbf{3}}$), requiring the complexified octonion/tensor module $\mathbb{O} = \mathbb{C} \oplus \mathbb{C}^3_e$ (`OctonionColourActionBaseModule`) and $(\mathbb{C}^3)^{\otimes 3} = (10 \times 1) \oplus (8 \times 2) \oplus (1 \times 1)$ ($\dim_{\mathbb{C}} = 27$, unique 1D singlet $\Lambda^3(\mathbb{C}^3) \otimes V_{(1^3)}$). Kept `in-progress` per owner bean policy.


## 2026-11-22 — colour action family K0–K4 (PR #9059, prereg c7a93364905, probe 72f583c6d27, result 59695ad7ecd)
computations/probes/qcd_colour_action/RESULT.md. Exact over Q(p,q).
- K0 (R = 1_c ⊗ Ř_f, colour as fixed-position label): (a)–(e) pass; the singlet sector is exactly the nucleon model, z = q³/(q²+1). (f) fails: colour does not move with the strand.
- K1 gl₃ Jimbo: z₃ = q³/[3]_q ≠ z_D. K2 gl₆ Jimbo: Hecke holds, but no colour action in the searched class (classical: witness 1−q; summed q-Chevalley: [e,f] ≠ [k]); z₆ = q⁶/[6]_q. K3/K3′ not Hecke.
- K4 (s_c⊗X + a_c⊗Y, 32 members): a transported colour⊗flavour braid holds iff p²=1 and q²=1 (Gröbner basis). This is a structural exclusion inside the class, scope (a) outside it.
Still open. Closure needs either an owner ruling that K0 counts, or a coideal / twisted colour symmetry of gl₆ outside K4. Not formalised in Lean.

2026-11-22 (spin/background-field probe, PR #9059, computations/probes/qcd_spin_background/, prereg 0415291e97a, probe 4a21dae23ee 39/39, RESULT aa514549e55): scope-(a) MISS. Background colour holonomy K^{(x)n} on (C^N)^{(x)n} (exact Q(q), N=2,3,4): susceptibility at q=1 is sum l_i^2 N^(#cyc-1) (strand winding squared, not spin); Hecke-sign (S2) ratio 2/N; full-twist (S1) expansion 2N+8hbar+4N hbar^2, all positive, only negative constant the -1/N sl-framing. N=3 coincidences 2/N=1-1/N=2/3=(2*1/2)^2-1/3 are N-dependent traps, do not cite. Post-hoc: photon s0s1^-1 alone has negative hbar^2 coefficient -4(N^2-3). No paramagnetic/diamagnetic split exists in colour-only data; the 11/3:-1/3 structure needs a non-colour spin factor = the un-derived theta_I=1 hypothesis of TwistedChannelSplitting.lean. Heat-kernel per-state susceptibility 1 -> 12/17; its RG sign is convention-set. No gluon selected.

2026-11-22 spin-factor probe (PR #9059; 2abaa8ed425 prereg, c3f1b05557a probe, 18dfa1a27e4 result). P1: no transported member of the 16-member commutant class (Jimbo R for colour (x) spin, eigenvalues q, -1/q) braids at real q>1; elim ideal contains q^2(q^2-1)^2(q^2+1)^3(q^4+q^2+1). Scope (b) within the class only. P2: theta_I=1 derived in D/F; no (2s)^2-1/3 split. P3 MISS; -1/3 at N=2 for Lambda^2 W is a post-hoc coincidence. Gluon stays open.



## 2026-11-22 — full-tower colour (owner: "What about looking in the full Tower for the color")
PR #9059. Prereg e16afb61a6d, probe in c3f1b05557a (swept into the sibling's commit, after the prereg), RESULT 5ab55a24497, computations/probes/qcd_colour_full_tower/. 27/27 exact over Q(q).

**T1.** On (C^3)^n the full H_n(q) has U_q(gl3) as commutant, and that action meets (a)(b)(c)(f). The diagonal Markov twists K give z by rank: rank 1 gives q, rank 2 gives z_D (all three supports), rank 3 gives z_3. The unique U_q(gl3)-invariant twist is diag(q^-4,q^-2,1), which is rank 3, i.e. z_3. So convention D is the colour-twisted trace with a SINGULAR twist. Its stabiliser is U_q(gl2) x U(1), and (d) fails: scope (b) within diagonal twists on C^3.

**T4, confirmed.** The colour-singlet sector of (C^3)^{3A} is the (A,A,A) block, which lies in D's radical (dim n!-Catalan) for every A. Scope (b), from ocneanuWeight_conventionD_eq_zero_of_three_rows. In other words, the colour is in the tower and D puts every colour singlet in its radical.

**T2.** The relative commutants have M3 blocks at depth 3, which is generic (a pre-declared coincidence). (b) fails because the centre is commutative.

**T3.** There is no Z3 at real q>1: V^3 is scalar on (2,1) iff h^2(h^2+2)=0, and the branching-graph automorphism group is {id, transpose} / trivial.

**Not tested:** non-diagonal or non-grouplike central twists. Those would be selection.

**Bean stays open.**



## 2026-11-22 — residual symmetry of the D colour twist (PR #9059, computations/probes/qcd_d_residual_symmetry/)

Prereg 3f7b5b43e13; probe 3b45170517a; out 055432050b4; RESULT 2556e7c3247. 27/28 exact over Q(q); the one FAIL is my own pre-registered R3 prediction.
- R1: on (C^3)^n, D = the U_q(gl2) quantum trace on (C^2)^n, extended by zero (K_D = pivotal * q P_12). The twist forces the 2+1 split and the selection rule N3 = 0 (K_D^n N3 = 0). It does not force U(1) charge values; the traceless diag(1,1,-2) is a convention.
- R2: [N3, rho(w)] = 0 for the photon, the electron s0s1s0, the trefoil, the quark letters and V^3. Scope (b) by Schur-Weyl: the U(1) labels colour states, never words. So it cannot be the missing word-level hypercharge.
- R3: each of {1,2}, {2,3} and {1,3} leaves a rank-1 U_q(gl2)xU(1); on {1,3} this is the root-(a1+a2) q-sl2. The pre-registered prediction 'Cartan only' FAILED. All three give the same H_n trace, so the choice is a selection that no Hecke observable sees.
- R4: the -2 ratio comes from tracelessness alone; the mixing family is 1/(12 s^2+1). No Weinberg angle is forced.
Verdict: a colour-breaking stabiliser, not electroweak. This is a reading argument, not an invariant. Bean stays open.



2026-11-22 (Lean): QOU/Braiding/ColourTwistMarkov.lean, commit 84123d764ed on claude/qcd-heat-kernel-beta0-sign-2026-11-22 (PR #9059). Sorry-free over a generic [Field R]. Proved:
- Jimbo gl3 Hecke relation (jimboR_hecke).
- Markov step for all n (twisted_trace_markov): P K = s K implies tr_{n+1} = s tr_n, so z = s/tr K.
- The rank of K fixes z: rank 1 gives q, rank 2 (all supports) gives q^3/(q^2+1), rank 3 gives q^5/(q^4+q^2+1) with K forced to k2*(q^-4,q^-2,1).
- rank_two_twist_conventionD: z(q+q^-1) = q^2; composed with ocneanuWeight_conventionD_eq_zero_of_three_rows.
- An E1,E2-invariant diagonal twist is m2*(q^-4,q^-2,1): invertible, never rank 2, never z_D.

NOT proved: the braid relation for Ř; the trace property on the image of H_n; Ocneanu uniqueness. So the D identification holds at the parameter level only.

Verification: lean-direct exit 0; #print axioms shows no sorryAx.

2026-11-22 coideal-colour probe (PR #9059, computations/probes/qcd_coideal_colour/; prereg 096d888f561, probe d97eaeddd46 35/35 exact Q(q,c1,c2), RESULT d14cd6d8b34): Letzter coideals of U_q(gl3), AI (so3) and AIII (gl2+gl1), s=0, c free. Both commute with Hecke and transport (inherited from B in U, not new), but the q->1 Lie dims are 3 and 4, not 8, so NOT colour (Q4 fail, pre-registered). AIII K-matrix: the RE on the commutant pencil cuts out J ~ J0^-1, a quadratic type-B generator with ratio -c2/(c1 q) set by the free c. On type-A H_n every B-invariant product twist T1(x)g^(n-1) gives z3 (Schur on the partial quantum trace); no c makes any rank-2 D twist B-invariant. D not recovered. Remaining untested lead: the (gl6, gl3+gl3) coideal on C3(x)C2, whose fixed points contain the diagonal sl3(x)1. Also: LITERATURE.md cites math/0512581 as Kolb-Stokman; it is Kolb, 'Quantum symmetric pairs and the reflection equation'. Gluon open. Bean stays open.


### 2026-11-22: rank-2 twist = convention D at the level of the weights (n = 2, 3), commit 47c1f59411e, PR #9059

`QOU/Braiding/ColourTwistMarkov.lean` adds the following, all sorry-free over a generic `Field R` (lean-direct exits 0):
- `sig_braid`: the braid relation for Ř on (R³)^⊗3.
- `sig1_sq` / `sig2_sq`: the Hecke relations.
- `twist_two_comm`: [K⊗K, Ř] = 0.
- `twist_comm_last` and `twist_comm_extend`: the all-n induction steps of the trace property.
- `twisted_trace_comm_H3`: the trace property on the subalgebra generated by σ₁ and σ₂.
- `rank_two_twisted_values`: τ(σ) = z_D and τ(σ₁σ₂) = z_D².
- `rank_two_twist_weights_H2` / `_H3`: the moment equations force the convention-D weights. y_(1³) = 0 comes via `threeRow_eq_zero_of_jones_ocneanu`; [2]²·y_(2,1) = 1.

Scope: n ≤ 3. That a trace on H₃ is fixed by its values on 1, σ₁, σ₁σ₂ (Geck–Pfeiffer / Ocneanu) is cited, not proved. The corpus has no general-n uniqueness theorem. This is a formal check of Turaev 1988 and Wenzl 1988. The bean stays open: the SU(3) colour action itself is still the gap.


2026-11-22 (gl6 coideal probe, PR #9059, d1eba94ddc9): the (gl6, gl3+gl3) Letzter coideal contains B^col = <B1,B2,B4,B5,T1..T3>, which satisfies the U_q(sl3) relations exactly on (C^6)^n, n<=3. It is gl3(x)1 at q=1 and commutes with the transported gl6 Hecke action. It meets (a)(b)(c)(e)(f) and evades K4 (q^2=1), because its coproduct is flavour-dependent at q!=1. (d) fails: the singlet sector is S^(1^3)x4 + S^(2,1)x2, i.e. the fermionic flavour model -R_f^-1, with z = z_D(-q^-1). The reason is that at q=1 the epsilon singlet gives sigma = -P_f. So (d) and (f) are incompatible for any transported sl3(x)1 colour: scope (b), S3 sign invariant, argument not in Lean. Open: whether (d) is the right test (owner). Bean stays open.

Claimed by claude/w7-chen-mult-integral-masstrace-20261123 (Worker 17, 2026-11-23)

EOS (2026-11-23, Worker 17, branch claude/w7-chen-mult-integral-masstrace-20261123, issue #9214):
- Lean 4 module folio/quantum-observable-universe/lean/QOU/Torsion/ChenMultiplicativeIntegralBridge.lean (commit 15db38d0253, 0 sorry, 0 custom axioms — [propext, Classical.choice, Quot.sound] only, zero empirical constants):
  (1) Ordered matrix product path-concatenation multiplicativity (orderedProd_append, eulerStepProd_append), gauge covariance & closed-loop trace invariance (orderedProdFin_gauge_covariant, trace_gaugeTransform_closed_loop), and units/weighted associator conjugation trace invariance (trace_eq_of_units_intertwine, weighted_trace_eq_of_commuting_intertwine).
  (2) Algebraic Chen iterated-integral tensor-coalgebra shuffle homomorphism & group-like signature stability over generic [CommAlgebra Q R] (shuffleEval_chenSigMul, shuffleEval_wordProd, isShuffleGroupLike_segmentSig, IsShuffleGroupLike.chenSigMul, isShuffleGroupLike_piecewiseLinear).
  (3) Picard contraction, linear ODE fundamental-solution uniqueness, and discrete Gronwall O(1/N) error bound + convergence of N-step Euler ordered matrix products (norm_picardOp_sub_le, IsLinearFundSol.eqOn, eulerOrderedProd_error_bound, tendsto_eulerOrderedProd_isFundSol).
  (4) Concrete non-vacuous Matrix (Fin (d+2)) (Fin (d+2)) R Frobenius-Hopf substrate instantiation of MassTraceIdentity: regular trace d * Tr(M) vs counit trace Tr(M) (matFrobHopf_frobeniusMass_eq_trace, matFrobHopf_leftTrace_eq_dim_mul_trace), inner commutator connection nablaEndo = adEndo K satisfying Leibniz and non-vanishing on KZ Casimir kzOmega01 (adEndo_leibniz, adEndo_kzOmega01_ne_zero), block-diagonal Reeb/matter decoupling (evalTraceLin_cross_zero, substrateLagrangian_normalised), and non-abelian 3x3 Borromean two-term instantiation matching twoTermCandidateBorromean (substrate_borromean_two_term_instantiation).
  (5) Explicit 2-row/hook Hecke & KZ monodromy bridge on B_3 ([2,1], dim 2) and B_4 ([2,2], dim 2; [3,1], dim 3), proving exact KZ half-turn fundamental solution, local quadratic Hecke relation, real/complex monodromy-to-Hecke trace equality, and Convention-D 2-row generator synthesis (kzHalfTurnFundReal_isFundSol, kzLocalMonodromyReal_hecke_quad, kzMonodromy_trace_eq_hecke_real, kzMonodromy_trace_eq_hecke_complex, conventionD_twoRow_generator_synthesis).
- Pre-registered 80-dps probe & witness computations/probes/w7_chen_multiplicative_integral/ (PREREGISTRATION.md cbd41d51fb5, probe 15db38d0253, witness 5978c1eb262, workDps=80, outputDps=50, q0Anchor=proton, 59/59 assertions passed, 0 float64): path-concatenation < 2.5e-80, Chen shuffle/deconcatenation < 6e-82, Gronwall O(1/N) bound + Richardson O(1/N) scaling verified, continuous KZ Yang-Baxter & far-commutativity < 4.5e-80, Klein-four V_4 symmetry P_KZ^{[2,2]}(sigma_0)=P_KZ^{[2,2]}(sigma_2) to 2.11e-81 vs [3,1] diff 3.0332, Drinfeld associator Phi_KZ conjugacy < 2.4e-80 with leading zeta(2) commutator norm (1/2)eta_0^2 = 0.0054284 verified to 3.44e-5, and |Tr(P_KZ(w)) - Tr(rho_Hecke(w))| < 1.6e-80 across all 21 knot/link sector-word pairs (3_1, 4_1, T(3,5), Borromean, T(4,3) + Markov stabilizations).

Ready PR opened: https://github.com/litlfred/qou/pull/9228 (head 5978c1eb262, Refs #9214).



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-04 — owner ruling + new exclusion (PR #11305)
Owner card 15:21Z: W with Λ³W ≅ 𝟙 stays a named hypothesis (no colour axiom datum, no reuse of flavour W, K0 not counted). New exclusion (argument, not yet Lean; gap map §3b): Rep U_q(sl₂) at generic q has no three-dimensional Hecke-type object — V_j⊗V_j has 2j+1 distinct braiding eigenvalues, and 𝟙³, V⊕𝟙 fail. So W must come from outside the single-fibre category. Once W exists, Kazhdan–Wenzl (1993) pins the colour category to Rep U_q(sl₃) twisted by ω ∈ ℤ/3: a gerbe route (qou-y7vg) must produce a ℤ/3 class.
Update (same day): the exclusion is now Lean, `QOU/StandardModel/HeckeTypeColourExclusion.lean` (0 sorry; the U_q(sl₂) eigenvalue formula is the cited input), PR #11305 head 498617095ac.

## 2026-12-07 — Kuperberg A₂ spider test (issue #12650, PR #12664)

Prereg a27c2a012, exact over Q(q,t), computations/probes/colour_w_a2_spider/RESULT.md; audit docs/audits/2026-12-07-colour-w-a2-spider.md.
- W = Sym²_q V (spin 1): CKM web relations only at q, t = ±1. Negative.
- W = V ⊕ 1 (sl2) / V ⊕ det⁻¹ (gl2): all web relations hold exactly (t = q), faithful (Levi restriction), but not pivotal under convention D (loop [3] needs the rank-3 z₃ pivotal) and not full (3 or 4 colour singlets vs 1).
- Lean QOU.StandardModel.ColourKazhdanWenzlTwist: KW ℤ/3 cocycle is non-trivial, pulls back to a coboundary on ℤ; Conditional class ColourKazhdanWenzlTwist (no instance).
N34 not discharged. Bean stays open.

2026-12-07 follow-ups (PR #12772, prereg 5e6e1e85e, computations/probes/colour_w_a2_followups/RESULT.md): the z₃ pivotal on the Levi W restricts to convention D on V^⊗n (same normalised trace, z_D), so the trace is not the obstruction. The aether braiding on W⊗W has ≤ 2 eigenvalues only at q² = 1 (any U(1) bicharacter), so W is not a Hecke strand of the aether; H_n reaches W^⊗n only via the gl₃ Jimbo braiding. Bean stays open; N34 restatement on an owner card.

2026-12-12: the (gl6, gl3+gl3) coideal is NOT untested: computations/probes/qcd_coideal_gl6_colour/ (PR 9059) holds it; independent exact re-check in computations/eightfold/e1_coideal_gl6_probe.py (9/9) agrees: fails test (d), singlet sector is the flavour model; scope (b) argued, not in Lean. Stays open (owner decision on test (d)).

## 2026-12-16 — Closed in PR #15273 (main @ 3d60f559bc8e)
Stage-`T2` `[CommRing R]` Lean formalisation (`0 sorryAx`), 85-dps `mpmath` witness (`selected = "none"`, `fitted_parameters = 0`), and 6-part audit report merged onto `main` in PR `#15273` under owner Option-1 approval.

## 2026-12-19 — the (d)/(f) sign argument is now Lean (branch claude/colour-transport-sign-twist-2026-12-19, da883f16c, no PR yet: offered to owner)
`QOU/EightfoldWay/ColourTransportSignTwist.lean`, `[CommRing R]` with `q * qi = 1`, kernels with explicit product, no sorry, axioms propext/Classical.choice/Quot.sound, strangler gate clean (14 ratchets).
- `transported_swap_on_singlet` (q = 1): on an alternating colour factor the transported swap is minus the flavour swap.
- `jimbo_hecke`, `jimbo_twist_inverse`: Jimbo Ř on R²⊗R² and its sign twist h − Ř = −Ř⁻¹.
- `trace_flavour_sub_twist`: σ₁-traces on (R²)^⊗3 differ by 4(q + q⁻¹) (2(3q − q⁻¹) vs 2(q − 3q⁻¹), the probe's numbers).
- `not_conj_flavour_twist`: if 4(q + q⁻¹) ≠ 0, no invertible change of basis carries one to the other.
Still cited (not Lean): the generic-q rigidity step (Tits deformation; Geck–Pfeiffer §7.4) that a transported sl₃⊗1 colour's singlet sector IS the sign twist at generic q. Open as before: whether test (d) is the right test (owner), and the SU(3) action itself. This bean was marked completed in PR #15273; the colour action is still open.
2026-12-19 later (same branch, e4ad23195): the Tits rigidity step for (R²)^⊗3 is now Lean too, by the H₃(q) character table: `multiplicities_sign_twist` / `multiplicities_flavour` (q = 1 traces (8,∓4,2) fix integer multiplicities (0,2,4) / (4,2,0); S₃ table det −6) and `singlet_trace_is_twist` (generic σ₁-trace 2(q − 3q⁻¹), ≠ flavour model's when 4(q+q⁻¹) ≠ 0). Hypotheses left: traces in a ring specialising to ℤ at q = 1; integer Wedderburn multiplicities of the generic singlet sector. Strangler gate clean.
2026-12-19: Wedderburn input stays a hypothesis: the 'Close Lean backing gaps' thread (branch claude/project-thread-byavpu) has seminormal reps and the H_n basis, but no central idempotents or module trace decomposition (reply 2026-12-19 05:17Z).
