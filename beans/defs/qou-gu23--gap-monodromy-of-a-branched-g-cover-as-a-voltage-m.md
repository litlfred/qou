---
# qou-gu23
$schema: bean/1.0.0
title: 'GAP: monodromy of a branched G-cover as a voltage map (yslf step 2)'
status: todo
type: task
priority: low
tags:
    - mathlib-gap
    - bring-foundations
created_at: 2026-11-27T22:05:07Z
updated_at: 2026-12-27T12:46:21Z
parent: qou-6qbv
blocking:
    - qou-yslf
---

Split out of qou-yslf on 2026-11-27 (branch claude/equivariant-triangulation-2026-11-27). Given a compact Riemann surface X with a holomorphic action of a finite group G, and a triangulation of X/G with every branch value a vertex: show X is homeomorphic to the voltage lift (MathlibExt/VoltageLift.lean, liftPerm) of that triangulation along the monodromy voltages, with face voltages trivial and voltages generating G. Needs: X minus the fibres of branch values is a regular G-covering of the complement, and its monodromy. Mathlib has IsCovering but no monodromy or classification of covers. Open. No axiom or class may stand in for it.



2026-11-27: now a BACKUP route. By owner ruling (map-first) the chi = -6 chain starts from the finite Bring map (QOU/BringsSurface/BringMapChain.lean) and the smooth surface is a model of the map, so the chain does not need this bean.


## 2026-12-03 — Bring gaps thread (session_0151ZZJwWJeKmxFdwiSoh9Gz, PR #11138)
S5EuclideanSignatures.lean (sorry-free): S5 has no generating vector of signature (2,2,2,2), (3,3,3), (2,4,4), (2,3,6). So s5_least_genus_four holds with hEuc replaced by hMono (monodromy half of Riemann existence, qou-gu23). Audit docs/audits/2026-12-03-bring-gaps-status.md. Owner decision cards posted in the thread (G2, G3, existence step). Open; do not close.

## 2026-12-03 owner ruling (card 22:33Z): prove for map surfaces
Regular-map case done: S5RegularMapTorus.no_S5_regular_map_on_torus (sorry-free, PR #11138). Open: S5-maps with several dart orbits (product-one relation needs planarity of the quotient map). Do not close.

2026-12-03: step (ii) combinatorial Riemann-Hurwitz proved, CombinatorialRiemannHurwitz.lean (PR #11143, 298c77364). Steps (i) voltage converse and (iii) planar product-one remain.

2026-12-03: step (i) voltage converse proved, MathlibExt/VoltageRecover.lean (0a802d6f3, PR #11143). Only step (iii) planar product-one relation remains.


2026-12-04: hMono proved for S5 voltage hypermaps (PR #11159, dc632bd3d): S5HypermapGenus.egv_of_planar_genus_one and s5_voltage_least_genus_four (4 <= g modulo hTorus). Remaining: hTorus (no unbranched genus-1 S5 cover of a genus-1 base; needs abelian holonomy). Keep open.


2026-12-04 01:10Z plan for TorusHolonomyAbelian (owner card: A, prove in Lean). Statement A(s): Unbr s (every cell trivial monodromy) and total genus <= 1 => hol(s,e) commutative. Induction on |E|-c(tau), peel at a tau-moved dart in comp(e0), after restricting s to that component (restriction s_C: sigma,tau identity off C; cycle counts and components add; genus additive; hol unchanged on C). Cases: G0 -> genus0_product_one, all values 1, hol trivial. Split (a,b same M1 cycle): s1 unbranched (reverse mon_merge, mon_skip), same genus; w1 c w2^-1 in hol(s1,a) because the M-cycles of s are trivial; hol(s,a) <= hol(s1,a). Handle (same comp, different M1 cycles): s1 is G0, unbranched except the two M1 cycles A,B with c B c^-1 A = 1; genus0 list gives hol(s1) cyclic = <x>, y = x^-1; hol(s,a) <= <x, w'> with w' x w'^-1 = x, abelian. Join: one restricted component has genus 0, forcing A = B = 1, so its hol is trivial; hol(s,a) <= <hol1(a), w hol1(b) w^-1>, abelian. Keep open.


2026-12-04: torus input PROVED in Lean (PR #11159, d41d9d728). isComm_hol_of_genusLe_one (MathlibExt/VoltageTorus.lean), TorusHolonomyAbelian instance and s5_voltage_least_genus_four_unconditional (QOU/BringsSurface/S5TorusUnconditional.lean). Sorry-free, standard axioms. Bean stays open: other Bring gaps (several-orbit maps) remain.


2026-12-04 (thread Close the Bring surface gaps): several-orbit case PROVED. s5_free_hypermap_least_genus_four in QOU/BringsSurface/S5MapLeastGenus.lean (PR 11159, commit 3de3ca0b4) gives genus >= 4 for any connected free S5-hypermap with any number of dart orbits. No sorry; standard axioms only. Still open, so the bean stays open: the topological step from a Riemann surface to a voltage map (a backup route, not needed by the map-first route).


2026-12-14 (branch claude/project-thread-7a4kfc, commit bb9185f59): QOU/BringsSurface/S5GenusFourSignature.lean proves every connected free S5-hypermap of genus 4 has signature (0;2,4,5) (transposition, 4-cycle, 5-cycle) and cellular Lefschetz count 2-Σfix = 2ψ(g), Σψ²=120. Sorry-free. Audit docs/audits/2026-12-14-s5-genus-four-signature.md. Equality case of least genus done. STILL OPEN: analytic Riemann-surface -> hypermap backup. Keep open.


2026-12-14 (PR #14236, commit d2f71bf59): H1 bridge closed for map surfaces. QOU/BringsSurface/S5H1Character.lean `free_hypermap_H1_character`: connected free S5-hypermap of genus 4 => tr(g | H1(-;Q)) = 2psi(g) for every g, dim H1 = 8 (with HopfTraceThreeTerm.hopf_trace and HypermapCochainTrace.trace_H1). Sorry-free, standard axioms. Character-level Chevalley-Weil H1 = 2(W x sgn) for map surfaces; no H1-irreducibility hypothesis needed. STILL OPEN: Riemann surface -> hypermap (qou-gu23), G2 (S5 base symmetry, owner-named choice). Strangler field-class/pre-transcription crossings await owner card. Keep open.

## 2026-12-19 — branched-cover step in Lean (thread "Prove the N26 Borromean rank step")

Sorry-free, standard axioms, lean-direct exit 0, no warnings. Not yet in a PR: it waits for PR 15914 to merge, then lands as one new PR. (The handoff copies were lost; rebuilt 2026-12-23, see the last section.)

- `MathlibExt/CoveringMonodromy.lean`: monodromy action of π₁(X,x) on a covering fibre; transitive when E is path-connected; the stabiliser is the image of π₁(E,e).
- `MathlibExt/FreeQuotientCovering.lean`: a free continuous action of a finite group on a T2 space has a covering orbit map (`isCoveringMap_quotient_of_free`).
- `QOU/Transcendental/BringsSurface/IsolatedFixedPoints.lean`: fixed points of a holomorphic f ≠ id on a connected Riemann surface are isolated, so finitely many on compact M; the singular set of a finite faithful holomorphic action is finite, closed and invariant, and the action is free off it.
- `QOU/Transcendental/BringsSurface/RegularLocusCovering.lean`: the quotient of the regular locus is a covering map (`isCoveringMap_regularLocus`); the regular locus is open.

Still open (bean stays open): the local branch model z ↦ z^k at singular orbits (cyclic stabiliser already proved), Riemann–Hurwitz, and identifying the monodromy with the voltage assignment.

## 2026-12-19 (afternoon): quotient is a Riemann surface; local monodromy

All sorry-free with standard axioms, lean-direct exit 0. They are not in a PR yet: the handoff copies were lost and these files never reached main; rebuilt 2026-12-23 under the names in the last section.
- GermLocalModel.lean: added `exists_nhds_local_model_analytic` (F = Lⁿ analytic, F' ≠ 0 off 0).
- QuotientChart.lean: `exists_centred_chart` now also exposes the chart formula.
- QuotientRiemannSurface.lean:
  - `OrbitChartData`;
  - `differentiableOn_transition` (removable singularity at the centre);
  - `exists_orbitChartData`, `chartedSpace`;
  - `isManifold_quotient`: M/G is `IsManifold 𝓘(ℂ) ω`;
  - `mdifferentiable_mk`: the projection is holomorphic.
- GermLoopLift.lean: `exists_ball_linearizing_inverse`, `loop_lift` (germ-level local monodromy).
- LocalMonodromy.lean, `exists_local_monodromy`: a small loop around the branch value c p = 0 lifts from σ w₀ to g • σ w₀, with zpowers g = Stab(p).

Still open:
- the global voltage map (gluing the local monodromies with the regular-locus covering monodromy);
- Riemann–Hurwitz, conditional on Radó (separate thread, qou-0nr6; the owner asked for RH on top of it).

## 2026-12-19 late: Riemann–Hurwitz counting step (combinatorial core)
- `MathlibExt/RiemannHurwitzCount.lean` (sorry-free, standard axioms, lean-direct exit 0): `euler_count` gives V−E+F = |G|·χ(quotient cells) − Σ over vertex orbits (|G| − |orbit|), for G acting freely on edges and faces. `euler_count_signature_2_4_5`: 120·2 − (60+90+96) = −6, genus 4.
- Still open: the topological bridge (lift a Radó triangulation of M/G through the branched cover), waiting on the Radó thread interface. (Handoff copy lost; rebuilt 2026-12-23, see the last section.)

## 2026-12-23: rebuilt on branch claude/covering-monodromy (head 39ba60d82)
The 2026-12-19 files were never pushed and the handoff copies are gone, so the names above (GermLocalModel addition, GermLoopLift, OrbitChartData, exists_centred_chart, isCoveringMap_regularLocus) do not exist. Rebuilt, sorry-free, standard axioms:
- MathlibExt/CoveringMonodromy.lean: monodromy functor, endpoint_transitive_stabilizer.
- QOU/Transcendental/MathlibExt/FreeQuotientCovering.lean: isCoveringMap_quotient_of_free.
- MathlibExt/SingularSet.lean: singularSet, regularAction.
- QOU/Transcendental/BringsSurface/IsolatedFixedPoints.lean: fixedPoints_isolated_finite.
- QOU/Transcendental/BringsSurface/RegularLocusCovering.lean: regularLocus_covering.
- MathlibExt/RiemannHurwitzCount.lean: euler_count.
- QOU/Transcendental/BringsSurface/LinearizingChart.lean: exists_linearizing_chart.
- QOU/Transcendental/BringsSurface/QuotientChart.lean: exists_quotient_chart (chart pi x -> psi(x)^k, with the rotation character).
- QOU/Transcendental/BringsSurface/QuotientRiemannSurface.lean: chartedSpace, isManifold_quotient (M/G is IsManifold I(C) omega).
- QOU/Transcendental/BringsSurface/QuotientProjection.lean: mdifferentiable_mk.
- MathlibExt/CyclicRotationCharacter.lean: exists_generator.
- QOU/Transcendental/BringsSurface/LocalMonodromy.lean: exists_local_monodromy (the small loop lifts from psi^-1(eps) to g . psi^-1(eps), zpowers g = Stab p).
Still open: the global voltage map, and the Radó bridge for Riemann-Hurwitz. Keep open.

## 2026-12-23 afternoon: voltages (branch claude/voltage-monodromy, head b003b9053)
PRs 18264 (rebuild above) merged. New, sorry-free, standard axioms:
- MathlibExt/CoveringVoltage.lean: IsRegular, voltage, voltage_refl, voltage_trans, voltage_eq_of_homotopic, voltageHom : FundamentalGroup X (p e) →* Gᵐᵒᵖ, voltage_surjective, voltage_eq_one_iff, isRegular_quotient, isRegular_regularLocus.
- QOU/Transcendental/BringsSurface/BranchVoltage.lean: exists_branch_voltage (the small loop round a branch value lies in the regular locus and has voltage a generator g of Stab p).
- QuotientChart.exists_quotient_chart also returns the slice property.
Still open: gluing into the voltage lift of a triangulation of M/G, and Riemann-Hurwitz; both wait on the Radó interface (not on main). Keep open.

2026-12-27 (session_0151ZZJwGerTVrgnHNfDw8kT): owner card chose to build the RH bridge in QOU, conditional on Radó. Two sorry-free files are in /mnt/project-files/handoff/qou-gu23/ (lean-direct exit 0; axioms are propext, Classical.choice and Quot.sound only):
- RadoTriangulation.lean: verbatim mirror of tools/lean-rado FiniteTriangulation, plus the content class BranchTriangulable (Radó with prescribed vertices). No instance is given.
- FaceLift.lean:
  - a face minus its corners is simply connected and locally path connected;
  - its lifts correspond to the fibre at the barycentre;
  - card_faceLifts: there are exactly |G| lifts through a free covering orbit map;
  - faceMap_not_mem: faces miss the marked branch vertices.

Next gap: identify (M∖S)/G with the complement of the branch points in M/G, so that faceMap factors through regularLocus_covering. Then edges, vertices and the homeomorphism.

2026-12-27 later (same session): the next gap is closed. RegularQuotientInclusion.lean proves:
- (M∖S)/G → M/G is an open embedding with image the complement of the branch points;
- maps that miss the branch points factor through it.

FaceLift.card_faceLifts_regular: for a triangulation of M/G with the branch points as vertices, each face minus its corners lifts to the regular locus in exactly |G| ways, given the regular-locus covering. All three files are sorry-free (standard axioms) and in the handoff folder.

Remaining:
- feed regularLocus_covering into it for Bring (ContinuousConstSMul from hhol);
- edges and vertices (vertex fibre |G|/|G_p|);
- glue the lifts and build the homeomorphism realization(T̃) ≃ₜ M.

2026-12-27 11:15Z: Pushed to PR #20427 at 0162a9bf90. It adds the edge lifts (card_edgeLifts_regular), the vertex count (card_fibre_mul_card_stabilizer) and the holomorphic case (exists_triangulation_cellLifts): every face and edge lifts in |G| ways for a finite holomorphic action, which is Bring's case with G = S5. PR #20552 proves the BranchTriangulable field at v4.32. Still open: gluing the lifts into a homeomorphism realization(T~) -> M, and the alternating Euler count.

2026-12-27 11:34Z: PR #20427 merged: face and edge lifts, the vertex count, and the holomorphic case. Still open: glue the lifts into a homeomorphism realization(T~) -> M, then the alternating Euler count.


## 2026-12-27 gluing step, PR #20619
This PR proves that a lift of a face minus its corners extends to the closed face (`exists_extend_lift`). It rests on slice neighbourhoods, the corner limit of a lift, convex corner neighbourhoods, and the fact that a face is the closure of the face minus its corners. All are sorry-free. Still open: glue the extended face lifts into a homeomorphism onto M, and the Euler count.


## 2026-12-27 PR #20698 merged
`exists_closedFaceLifts` is proved: each face of the Radó triangulation of M/G has a continuous lift of its closed face to M that lies over the face, stays regular away from the corners, and whose G-translates cover M. It is sorry-free. Still open: translates meet only along shared edges and corners (the homeomorphism onto M), and the Euler count.
