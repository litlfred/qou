---
# qou-2k68
$schema: bean/1.0.0
title: 'GAP: BraidBoostInertialEquivalence cannot be derived until inertial mass has an independent definition'
status: completed
type: task
priority: normal
created_at: 2026-11-25T00:38:04Z
updated_at: 2026-12-29T08:20:00Z
parent: qou-s028
targets:
    - 'prop:mass-energy'
    - 'def:mass-identity'
    - 'def:contact-affine-chart'
    - 'def:quantum-pressure'
    - 'def:q-step'
---

Owner ask 2026-11-25: "derive BraidBoostInertialEquivalence" (QOU/Core/CategoricalHamiltonianLegendre.lean:501, from 1e8db432857). Related: qou-91w7 (E -> MeV map, owner call).

FINDING (measured from the Lean source; this is not a derivation):
1. The class takes `inertialMass` and `holonomyMass` as FREE functions `BraidClass -> R` and asserts that they are equal. The corpus nowhere defines inertial mass from dynamics, and no "boost of a braid" exists anywhere in folio/ or computations/. The only "boost" hits are the unrelated c3 meridian-boost audits of 2026-07-12 and 2026-07-25.
2. So the class is satisfiable for ANY holonomyMass by setting inertialMass := holonomyMass (`fun _ => rfl`), and braidRestEnergy_eq_holonomyMass_div_sq_of_boost_equiv then holds with no hypothesis left. The "conditional" theorem therefore amounts to the definition E := worldlineEnergy(m, v = 0), and prop:mass-energy stays a definition. That matches the 2026-11-15 owner ruling "energy is defined as m c_q^2".
3. The worldline Lagrangian -m c_q sqrt(c_q^2 - v^2) is postulated: it is not obtained from the categorical Lagrangian. That Lagrangian's traced Reeb-clock form is the polynomial a2 w^2 + a1 w + a0 (trace_scaled_reeb_eq_lagrangianClock), where w is a Reeb (time) rate and v is a horizontal velocity.

CANDIDATE ROUTE (untested): define inertial mass as the kinetic coefficient of the clock Lagrangian, 2 a2 = 2 hbar_q^2 tau(reeb >> reeb).
- Assume the Stokes hypothesis hStokes (reeb^2 is the mass endomorphism of the boundary word) and frobeniusForm = counit. Then reeb_holonomy_leftTrace_eq_functional_hol (CategoricalLagrangianTwoTermBridge.lean:193) gives tau(reeb^2) = the Frobenius functional of hol(w), i.e. the mass trace.
- That predicts m_in = 2 hbar_q^2 x (mass trace). This is not m(beta) of def:mass-identity unless the factor 2 hbar_q^2 and the framing factor are accounted for. It is a falsifiable test that has not been run.
- The route also needs a map from the clock rate w to the velocity v.

Status: OPEN. Needs an owner choice of definition for inertial mass (chat, 2026-11-25).


## 2026-11-25T01:13:10Z — owner chose options 1 + 2 ('try'); route 1 result
Probe computations/probes/braid_boost_inertial_clock/ (PR #9402, d32f457aaa5): exact computation in H2(q) and H3(q), 9 braids, pre-registered P1-P3, all hold. m_clock = 2 hbar_q^2 tr_reg is not the holonomy mass m. The ratio is braid-dependent (8 distinct rational functions), never identically 1, and changes sign; at proton q0 it runs -8.5e-4 .. 1.4e-2. m_clock(1) = 0 while m(1) = 2^c.
Scope (a) for this definition. Scope (b) for any hbar^2 x (finite trace) definition, invariant = order of vanishing at q = 1 (same obstruction as E0WeightAllWords).
STILL OPEN: option 2 (an explicit boost action on braids); a compensating 1/hbar^2 from the w -> v map. Next step: formalize-first scaffold for option 2.


## 2026-11-25T01:30:19Z — routes 2a + 2b (owner: '2a 2b'; 'light cone --> affine causality cone should be in corpus')
PR #9402, f32835580e3. All sorry-free, standard axioms.
- QOU/Core/AffineCausalityCone.lean, from def:contact-affine-chart (Z = u/w). The cone's null points +-c_q fix coneForm = c^2 w^2 - u^2 up to scale (quadratic_with_cone_roots). The boosts Z -> (Z+v)/(1+vZ/c^2) fix +-c (boost_fix_pos/neg), compose by velocity addition (boost_comp) and preserve |Z|<c (boost_preserves_cone).
- worldlineLagrangian = -m c_q sqrt(coneForm) (ReebHamiltonianChartBridgeReal), with einbein elimination (ReebWorldlineSignature.einbein_stationary_value). So the worldline form is DERIVED from the cone, not postulated.
- ReebWorldlineSignature: the trace route cannot supply the signature. tau((wX+uY)^2) >= 0 for symmetric X, Y and positive weights (convention-D y >= 0); only a skew Reeb contraction gives an indefinite form. The cone comes from projective geometry, not traces.
STILL OPEN (the conjecture proper): show a braid class's traced Lagrangian along a worldline is boost-covariant, with coefficient m = m(beta). Route 1 (m = 2 hbar^2 tr_reg) is excluded. The E_e / 70x split is unresolved.


## 2026-11-25T01:52:02Z — route 2b: boost covariance is rigid in q (draft PR #9407, stacked on #9402)
QOU/Core/BoostCovarianceRigidity.lean: the traced square A W_R^2 + B W_R W_H + C W_H^2 is boost-covariant iff B = 0 and A = -c_q^2 C. With q-independent traces it holds at most at one q unless A = C = 0.
Probe (pre-registered P5, holds): for substrateDirac at size 2, A, B and C are non-zero polynomials in the data (C = 2 disc Omega).
So imposing covariance at q0 would derive q0 from the substrate (forbidden, 2026-08-02). Route 2b needs a Dirac datum whose traces scale as A/C = -1/(q-1)^2; none exists in the corpus. m = m(beta) stays OPEN.


## 2026-11-25T10:14:11Z — step (1) moved to an INTERACTIVE child session (owner directive)
Interactive research session: session_01EucfRpTfEzeh6w5EMGiM6Q (title 'qou-2k68: E=mc_q^2 open step — braid-attached Hecke Dirac datum'). The owner can steer it directly. The earlier background agent was stopped with no unpushed work.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-11-30 — re-claimed by interactive session session_01EucfRpTfEzeh6w5EMGiM6Q
Owner card (chat): Q1 = all of {4: F1–F4 structural lemmas, 1: Bridge A KZ datum, 2: JM Reeb Laplacian + ad_β, 3: Stokes + required C}; 'let me know if issues'. Q2 (meaning of step 2 coefficient, k vs √k) = deferred. Branch claude/hecke-dirac-datum-2026-11-30.

## 2026-11-30 — step (1): three Hecke data excluded, four choice-free facts (draft PR #10496)
Lean QOU/Core/HeckeDiracCovarianceObstructions.lean (sorry-free, std axioms): F1 the Dirac weights (ħ_q, q⁻¹) lie on the cone (c_q = q⁻¹/ħ_q), so covariance forces τ(𝒟²)=0, clock form k q⁻²(ω²−1); F2 C=0 forces A=0; F3 single-coupling q-dependence allows covariance at no more than one q; F4 einbein fixes only m√k, so step (2) needs an einbein normalisation (owner deferred Q2).
Probe computations/probes/hecke_dirac_datum/ (exact): route 2 (JM Reeb Laplacian + ad_β) not covariant for 9 braids, both traces; route 3 (Stokes ι²=ρ(β)) needs C=−(q−1)²A, unmatched by ad_β; route 1 (Bridge A KZ, Euler Reeb, horizontal = fibres of t=z₁−z₂) fails at the trivial braid: n=2 no horizontal direction, n=3 B=0 forces w=½ where A,C≥0 (any real shift c; corpus c=½). Pre-registered R3a FALSIFIED for the reg trace (A_reg(β≠1) vanishes at q=1), recorded.
All scope (a). Step (1) STILL OPEN (Rule 13a: do not close).

## 2026-11-30 (pm) — F5: the evaluation trace admits no non-degenerate covariant datum (PR #10496, 3b5a84a754c)
Any Leibniz map kills 1, so under τ f = φ(f 1) (the holonomy-mass trace, any linear φ) every horizontal part has C = 0; covariance then gives k = −C = 0, so the traced square vanishes identically for EVERY Reeb part (covariant_eval_leibniz_degenerate). Scope (b), invariant ∇(1) = 0. Route 3 under the Markov trace is excluded for every horizontal part (stokes_eval_trace_eq_zero_of_covariant).
Remaining room: a non-evaluation trace (regular/Casimir). There, for generic q every derivation is inner (∇ = ad_X); covariance asks for X(β,q) with Tr(ad_X²) = −(q−1)² tr_reg(β), B = 0. Solving for X = fitting; X = ρ(β) fails; central X gives C = 0 (F2). Owner decision pending (chat 2026-11-30). OPEN.

## 2026-11-30 (eve) — F6, option 1, R1 (M1 + M2), R3 (PR #10496 @ 8075b3d7810)
Owner cards: (a) '2 question the trace, 1 corpus X regular trace'; (b) 'R1 module + skew Reeb, R3 record route 2b closed'; (c) 'M2 V_(2,1) sl2(R), M1 su(2) sign lemma'. Rows in owner-rulings.md.
- F6 (Lean): central X ⇒ ad_X = 0 ⇒ under ANY trace covariance forces τ(ι²)=0. Option 1 probe: 5 corpus X × 2 Reeb parts × 9 braids, none covariant; all fail at trivial braid.
- R3: conjecture block records route 2b closed for data on A (F5, F6).
- M1 (Lean): compact form su(2) (both parts skew) ⇒ covariance forces A=C=0. Scope (b).
- M2 (probe): V_(2,1) orthogonal seminormal, X=log ρ(β) Cartan split: B=0; u²/ω² = (q−q⁻¹)² (photon vertex σ1σ2⁻¹ and powers), (q−q⁻¹)²/[3] (σ1σ2); required (q−1)². Not covariant. Observation only: photon vertex moves on a cone of speed 1/(q−q⁻¹), not c_q (factor 1+q⁻¹); NOT adopted (would be fitting c).
Step (1) STILL OPEN. Rule 13a.

## 2026-11-30 (late) — M2 photon vertex proved; family scan (PR #10496)
Lean photonVertex_velocity_sq: u² = (q−q⁻¹)² ω² for σ1σ2⁻¹ on V_(2,1). Scan of 166 words (len ≤ 6): none covariant at c_q (V2 holds); V1 FALSIFIED as stated — non-pure words are at rest at q=1 with O(h) velocity (98/98), pure braids not (34 horizontal, 32 divergent, 2 finite). Only the photon-vertex axis has g = 1, i.e. speed exactly q − q⁻¹. Step (1) OPEN.

## 2026-11-30 (night) — merged #10496; photon cone speed + single-photon pressure (PR #10520)
- #10496 merged (42452b18f2b, owner 'merge whats ready'). Ratchet follow-up bean qou-zspc.
- Photon cone speed (owner D1+D3): PhotonConeSpeed.lean: 1/c_γ = 1/c_q + 1/t_P (photon vertex = forward step q−1 + backward step ħ_q). c_q is forced by the convex pair q⁻¹ + ħ_q = 1 (reeb-coefficient-is-hbar-q), q⁻¹ itself assumed. Hecke–Markov p± = q^{±1}/[2]_q is a two-sided normalisation (drift h/[2]).
- Single-photon pressure (owner P1+P2): SingleKnotPressure.lean derives P_q V_q = ħ_q for one knot from def:quantum-pressure; independent of the single-fibre weight, so the photon's excess action tr_M(γ)−1 does not move it; empty world P=0. Probe single_photon_pressure_probe: S_ex(γ)= (φ0+φ1)z + φ01 q²/(q²+1)². P2 (radiation reading) waits on a definition of photon energy.
- Owner 2026-11-30: 'make the ħ_q-type step choice once upstream and have the rest follow' — inventory of choice sites running; proposal to follow. OPEN.

## 2026-12-01 — U1 opened (#10581); #10520 ready
U1: def:q-step + QOU/Core/QStep.lean name Δ₊ = q−1, Δ₋ = ħ_q, h = q−q⁻¹, [n]_q and their relations; six sites (ħ_q, q-connection, c_q, Jackson, Kelvin, q-heat kernel) cite it; no value changes. Flagged: q-heat-kernel uses h for ln q. U2 (84 local Lean copies) next tranche; U3 = bean qou-pa4q. #10520 (photon cone speed, single-knot pressure) merged main, Lean re-checked, ready. Site rebuild after #10496 pushed gh-pages (exit 0). Step (1) OPEN.
Tooling: quoted the YAML titles of 9 beans (qou-cpgt, qou-hvis, qou-splp, qou-sbpl, qou-rgy5, qou-rtec, qou-bbr4, qou-bwtf, qou-qstp, qou-abvn) whose unquoted ': ' broke the beans CLI for every command; text unchanged.

## 2026-12-01 — U1 merged (#10581), #10520 merged, U2 part 1 merged (#10614)
- Owner: fix the h collision → q-heat-kernel-peter-weyl now writes the logarithmic step as ln q (λ avoided: partitions).
- U2 part 1 (#10614, merge f67a4e92922): 59 modules' local ħ_q / q−q⁻¹ now are QStep.stepBwd / stepTwo; QStep steps are abbrev (pilot: E0MuonUnit needs it); ChainTraceFactor needed one extra unfold. Verified from source in a shadow against the restored snapshot; no migration error.
- Sibling module QStepIdentities (dPlus/dMinus/hStep) is in the held 19.
- Held 19 (need restructured libs MathlibExt…BraidKnotOctonion, no current oleans): branch claude/q-step-lean-migration-rest-2026-12-01; owner V1 build running in background (log scratchpad v1.log).
- Infra: restored lake cache predates the Q3 restructure; 7 libs have no/partial oleans here.


2026-12-01: U2 part 2 merged (#10751, c8027dfd935): the 18 held modules now use QOU.Core.QStep. Verified with lean-direct after building the restructured libs; 9 unfolding importers compile. nsi_q_deformed_kernel and ElectroweakBringSchwingerBridge dropped (main rewrote them). Open: about 22 local step defs remain in libs below QOU (HeckeTemperleyLieb, BraidKnotOctonion, MathlibExt) that cannot import QOU.Core.QStep; relocation is an owner decision. Step (1) of the conjecture stays OPEN.


2026-12-01 ~19Z: PR #10759 ready (QStep moved to MathlibExt under namespace QOU.Core.QStep; QOU/Core/QStep.lean is an import shim; 18 local step copies point at it, owner cards Migrate-now + R-A). lean-direct: 35 targets + 400 deps = 435 modules compile; 4 first-pass failures were stale shadow oleans from the restructure on main. Awaiting owner merge go. Separate: #10755 (ACCURACY.md regen) blocks post-merge site rebuild; merge was refused without the owner's go.


- **2026-12-01T20:45Z (`merge-steward`):** Landed **`PR #10759`** (`02435d3c2fa5` -> **`efc3bdec6625854587550fdd70e44418a2a5c8ca`**, `rebase`): `QStep` moved to `MathlibExt/QStep.lean` under namespace `QOU.Core.QStep` with `QOU/Core/QStep.lean` shim and 18 local `q`-step copies wired to it. Keeping `qou-2k68` `in-progress` as Step (1) (`BraidBoostInertialEquivalence`) remains open.

## 2026-12-05 — G2 first pass: f-sum-rule stiffness (thread "Drive the mass tower formula milestone", PR #11765)
Kinetic functional L_f = ½τ([X,[H,X]]) on H_3(q) (TRK f-sum rule / Kohn–SWZ Drude kinetic term), X = content of strand 3 (J_3), H = −(e₁+e₂), convention D. Tracial τ: L_f = 0 identically (X²=1 ⇒ 2(XHX−H), cyclicity; scope (b) for tracial states). Electron-weighted τ(e·)/τ(e): L_f = 4q(q⁴+q²+1)/((q²+1)²(q⁴+1)), 3/2 at q=1; not L_U2 = (q²+1)²/(2q⁵(q⁴+1)) nor L_U1. Scope (a). Probe computations/probes/electron_fsum_stiffness/. Step stays OPEN (Rule 13a).
2026-12-05 (2nd pass, PR #11765 9e7807288): the electron-weighted functional τ(e·)/τ(e) is not positive (negative spread), so its 3/2 is withdrawn. In the GNS state τ(e*·e)/τ(e*e) the f-sum term is 0: e = Δ (half twist), Δ² central ⇒ the state is tracial. Scope (b) for f-sum functionals in electron-word states; spread 2(5q⁸+5q⁴+2)/(q⁸+q⁴+2)² ≠ 1/(2L_U2). Next: a state/position outside the electron word (bond letter/environment). OPEN.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22 what is missing (thread "Clear stalled milestone items, part 2")
Stays open. Missing: a definition of inertial mass from dynamics that is independent of the holonomy mass. The f-sum route gives zero for tracial states.


## Claim 2026-12-23 12:50Z (thread "Complete the mass theory results, I–P")
Claimed on the relay of litlfred's "Keep pushing. Keep chipping away" (12:34Z). Worked in the order b3sp, rqg9, 2k68, 9x7m.


## Result 2026-12-23 (thread "Complete the mass theory results, I–P")
Inertial mass has an independent definition on main (`kinematicInertia`, second velocity jet). New: on the causal cone every regular mass function has exactly one dispersion, and 'inertia = holonomy mass' is the same statement as 'rest energy = m c_q^2' (`QOU/Core/ConeDispersionUnique.lean`). The conjecture block still points to the class that takes the inertia as a free function; pointing it to the kinematic class is a content change and needs an owner card. The identification itself is open. Branch claude/project-thread-e5cdx0-twelve, head ea294f81c5; owner card posted for the PR.

2026-12-24: PR #18355 merged (136e4226df, 00:15Z). What the result section above calls open is still open; the claim is released.

2026-12-24: held for accuracy (owner, 2026-12-23 16:00Z): what is left changes how a predicted value is derived, so ask on a card before a pull request.

## 2026-12-27 a covariant datum exists for every element (PR #20404, issue #20372)
`MathlibExt/DoubledDirac.lean`: on two copies of the algebra, for every element x and every cone speed. It works for every multiple of x, so covariance does not single out the mass. Open: whether the categorical Dirac operator of a braid gives such a datum. The conjecture stays open.

## 2026-12-27T14:12:00Z claimed (thread "Drain swarm handover epics", epic owner for qou-swrm and qou-s028)

Epic owner per the owner's 2026-12-27 14:07Z instruction (one agent per epic). Lanes already live on this bean keep their work; this thread tracks it, closes it when done, and works what is left.

## 2026-12-27T15:30Z — epic-owner triage (thread "Drain swarm handover epics")
Re-read against main 801f7d798f. Nothing an agent can close here without an owner choice: the class needs an owner definition of inertial mass (route 1 already a scope-(a) negative, PR 9402). Left in-progress under the epic owner for tracking; no new compute run.

## 2026-12-27 17:40Z — owner card answered, done in PR #20828 (commit c7e6968db1)
Owner chose "Say it is a definition" (16:58Z). def braidInertialMass := holonomyMass replaces the class; rest-energy and mass-shell results are now unconditional corollaries. Conjecture block retired to fsh-guts; routes (incl. clock-Lagrangian negative, PR 9402) kept in rem:braid-inertial-mass-routes. Complete when #20828 merges.

## 2026-12-29T08:20:00Z completed (thread "Drain swarm handover epics", owner "go" 2026-12-29 08:16Z)
Done: braid inertial mass stated as a definition (holonomy mass), not a derived equivalence (owner card 2026-12-27 16:58Z, "Say it is a definition"); merged in PR #20828.
