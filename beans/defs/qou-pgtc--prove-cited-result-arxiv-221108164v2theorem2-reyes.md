---
# qou-pgtc
$schema: bean/1.0.0
title: Prove cited result arxiv-2211.08164v2#theorem:2 (reyescarocca2022) in Lean
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-23T17:29:18Z
updated_at: 2026-12-24T01:05:18Z
parent: qou-5vkl
---

Cited result `arxiv-2211.08164v2#theorem:2` (reyescarocca2022) is stated in Lean but not proved: `cited-result-audit.py` puts it on the rung **stated**, i.e. the linked declarations are named hypotheses with no proof (origin/main 25f7442672, 2026-12-23).

Lean: `QOU/BringsSurface/ReyesCaroccaWeierstrass.lean`
Declarations: `QOU.BringsSurface.ReyesCaroccaWeierstrass.ReyesCaroccaThm2`

Statement as extracted (may be garbled by PDF extraction): There is a transitive action on the Weierstrass points on a compact Riemann surface X of genus g > 2 and the Weierstrass points are simple if and only if one of the following statements holds. (1) g =

## Done when
- [ ] A theorem with no `sorry` or axiom states the result, over a commutative ring where the result allows it (owner rule 2026-12-23), and carries `Cited result: arxiv-2211.08164v2#theorem:2` in its doc comment.
- [ ] `cited-result-audit.py` reports it as **proved**.

No empirical values in the proof. List: /mnt/project-files/milestone-drain-2026-12-22/round5/cited-34-unproved.tsv. Filed by lane 3 (session https://claude.ai/code/session_01Qmmkt8HDzHDC9BvCbvJ2tW) at the request of the lane 1 thread.

2026-12-23 17:40Z: claimed by the thread "Prove hydrogen spectrum is complete" (branch claude/project-thread-5b6um8).

2026-12-23: ReyesCaroccaThm2 as stated leaves the dimensions l(nP) free and is false for some choice, given a genus 3 surface with an orbit of 24 points (not_reyesCaroccaThm2). The theorem itself is open and needs l(nP) defined by meromorphic functions. Pull request waits on the owner's card. Files: /mnt/project-files/cited-geometry-2026-12-23/.

2026-12-23: statement to correct. A corrected statement with every quantity defined is drafted in /mnt/project-files/cited-geometry-2026-12-23/corrected-statements/ and needs a second reader before a proof starts. The proofs so far are in https://github.com/litlfred/qou/pull/18486 (issue 18485).

## Second reading, 2026-12-23: signed off
Reader: Claude, thread "Complete the mass theory results, I–P", https://claude.ai/code/session_01Qmmkt4y4ks9fy9jda4aR4p . Read: ReyesCaroccaCorrected.lean (sha256 88b048808ea9537a…) against arXiv 2211.08164v2 §§2–4 (Theorem 2, p. 6). It compiles. The statement agrees with the source, every quantity is defined and none is free: ℓ(nP), genus, weight, automorphisms, Bring's curve and 𝒞_t.

Checked by computer algebra: a point of 𝒞_t fixed by an involution is a flex only for t = 0, t = 3, or the excluded t = ±2 (resultants t⁴(t−2)² and 144(t−3)²(t−2)²(t+2)²), so the exclusions 0 and 3 are the right ones.

Two slips in the source, neither in the statement:
- Remark 4.1 lists the Weierstrass points of 𝒞₃ as the points fixed by [x:y:z] ↦ [−x:y:z]. Those are not flexes. The 12 points are the orbit of [1:1:±i], fixed by the involutions that exchange two coordinates. Do not use the remark in the proof.
- The parameter of Klein's quartic is printed as (3/2)(−1 ± 7i); it should be (3/2)(−1 ± √7 i). The doc comment in ReyesCaroccaWeierstrass.lean copies the misprint.

Check of the Klein parameter: the degree-2 contravariant of 𝒞_t is 𝒞_m with m = 2t(t+6)/(t²+12). For Klein its square m(m(t)) returns t, which leaves t = 0, t = 2 or t² + 3t + 18 = 0, that is t = (3/2)(−1 ± √7 i).



## 2026-12-24 01:05Z hydrogen thread (relayed)
The corrected statement is in litlfred/qou#18580. The proof has started on a new branch from main, avoiding Remark 4.1. The function-field part is in progress: genus 3 with group S₄ gives the quartic family, which contains Klein's quartic. The step from function fields to compact Riemann surfaces is not started, and it is large.

## 2026-12-24 hydrogen thread
Proved for function fields: `RiemannRoch.weierstrass_transitive_iff` (PR 18670, issue 18485). Proved for compact Riemann surfaces: `CompactSurface.reyesCaroccaThm2`, only the three standard axioms, on branch claude/compact-surface-functions-17980785804814; its pull request follows 18670.

2026-12-24 08:15Z: the Riemann surface proof is PR 18830; it merges after 18670.

## 2026-12-26 on main
Both pull requests are merged: 18670 (function fields, 2026-12-24 16:32Z) and 18830 (compact Riemann surfaces, 2026-12-24 19:35Z). The corrected statement `QOU.BringsSurface.ReyesCaroccaCorrected.ReyesCaroccaThm2` is proved as `CompactSurface.reyesCaroccaThm2`, only the three standard axioms. The surfaces exist: 18783 (Bring) and 18796 (the quartics). The old carrier `ReyesCaroccaWeierstrass.ReyesCaroccaThm2` leaves l(nP) free and stays unproved.
