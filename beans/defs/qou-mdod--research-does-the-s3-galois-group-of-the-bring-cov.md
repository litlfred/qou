---
# qou-mdod
$schema: bean/1.0.0
title: 'Research: does the S3 Galois group of the Bring cover realise W(SU(3)) inside the G2 colour stabilizer?'
status: todo
type: task
priority: normal
created_at: 2026-12-03T22:47:17Z
updated_at: 2026-12-14T23:38:53Z
parent: qou-0uga
---

Related: qou-qhcr (Bring gaps), qou-khmu (G2 lift). Reading only, literature first. Degree-3 Bring map to icosahedral sphere has S3 Galois closure (genus 13); S3 = W(SU(3)); W(G2) = S3 x Z2; SU(3) subset G2 stabilises an imaginary octonion unit (eightfold-way/dictionary-flavor-layer.md). Not shown: S3 deck group and S5 parity combine into W(G2). Thread Close the Bring surface gaps, coordinator 2026-12-03 22:46Z.

2026-12-04 (thread Bring/SU(2), PR 11197, audit Addendum 2 C1-C3): parity acts on SU_q(2) as the unitary antipode; on the U(1) torus S^2=id so it is exactly -1 on the Cartan at every q (Derived); the q^{±2} twist sits only in horizontal directions. -1 on a Cartan is the central element of W(G2) (3<->3bar) but on the rank-1 SU(2) torus it is also the Weyl reflection, so distinguishing kappa needs the rank-2 SU(3) torus. Reading; stays open.

2026-12-07 (PR #12772, computations/probes/colour_w_a2_followups/RESULT.md T3, exact): on the q-deformed colour vertex (q-antisymmetriser in (ℂ³)^⊗3) every non-identity permutation of e₁,e₂,e₃ moves the vertex line unless q² = 1; Lusztig T₁,T₂ fix it and braid, but T_i² = diag(−q,−q,1), so W(A₂) acts only through B₃. A Bring deck S₃ would have to act through B₃ → S₃, which is not a symmetry of the q-vertex. The Bring cover itself was not computed. Stays open.

## 2026-12-07 — applicability review after the q-Borel no-gos (thread "Close the resurgence and answered beans")

Verdict: **APPLIES, stays open.** #12772 T3 settles the q-deformed side (on the q-antisymmetriser vertex, W(A₂) acts only through B₃, not S₃, unless q² = 1). The Bring cover's S₃ deck group itself was not computed, so the question as titled is open at q² = 1. No change.
