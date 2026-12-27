---
# qou-cvrd
title: 'The complex volume of a hyperbolic 3-manifold is a value of the Rogers dilogarithm on the extended Bloch group'
status: in-progress
type: task
created_at: 2026-12-27T18:36:11Z
updated_at: 2026-12-27T18:36:11Z
parent: qou-rtxm
---

Seven pages cite neumann2004 for the statement that CS(M) + i Vol(M) is one value of the Rogers dilogarithm on the extended Bloch group. Lean on main already has: the well-defined Rogers dilogarithm on the extended pre-Bloch group (Neumann, Proposition 2.5, QOU/Transcendental/QCalculus/ExtendedBloch), and the complex volume of every hyperbolic Dehn surgery as i times a sum of Rogers dilogarithms over the flags of the triangulation (`Surgery.exists_labelData`, PR 20544).

To do:
1. State and prove in Lean: one flattening for each tetrahedron, and complex volume = i times the Rogers dilogarithm of the class sum [z_j; p_j, q_j] in the extended pre-Bloch group, modulo i pi^2.
2. The class lies in the kernel of the extended Dehn map (the extended Bloch group).
3. A theorem with a written proof in the paper; links in place of the neumann2004 citations where the proved statement covers them.

Claimed 2026-12-27 by "Clear stalled milestone items, part 1" (session_01Qmmkt7PMZNBmBucEeLrTrE).
