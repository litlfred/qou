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
updated_at: 2026-12-14T12:00:00Z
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

Sorry-free, standard axioms, lean-direct exit 0, no warnings. Not yet in a PR: it waits for PR 15914 to merge, then lands as one new PR. Copies in `/mnt/project-files/handoff/qou-gu23/`.

- `MathlibExt/CoveringMonodromy.lean`: monodromy action of π₁(X,x) on a covering fibre; transitive when E is path-connected; the stabiliser is the image of π₁(E,e).
- `MathlibExt/FreeQuotientCovering.lean`: a free continuous action of a finite group on a T2 space has a covering orbit map (`isCoveringMap_quotient_of_free`).
- `QOU/Transcendental/BringsSurface/IsolatedFixedPoints.lean`: fixed points of a holomorphic f ≠ id on a connected Riemann surface are isolated, so finitely many on compact M; the singular set of a finite faithful holomorphic action is finite, closed and invariant, and the action is free off it.
- `QOU/Transcendental/BringsSurface/RegularLocusCovering.lean`: the quotient of the regular locus is a covering map (`isCoveringMap_regularLocus`); the regular locus is open.

Still open (bean stays open): the local branch model z ↦ z^k at singular orbits (cyclic stabiliser already proved), Riemann–Hurwitz, and identifying the monodromy with the voltage assignment.
