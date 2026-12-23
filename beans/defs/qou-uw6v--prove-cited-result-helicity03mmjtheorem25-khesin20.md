---
# qou-uw6v
$schema: bean/1.0.0
title: Prove cited result helicity03mmj#theorem:2.5 (khesin2003) in Lean
status: in-progress
type: task
tags:
    - cited-result
    - stabilization
created_at: 2026-12-23T17:29:18Z
updated_at: 2026-12-23T17:29:18Z
parent: qou-5vkl
---

Cited result `helicity03mmj#theorem:2.5` (khesin2003) is stated in Lean but not proved: `cited-result-audit.py` puts it on the rung **stated**, i.e. the linked declarations are named hypotheses with no proof (origin/main 25f7442672, 2026-12-23).

Lean: `QOU/Transcendental/MathlibExt/KhesinAsymptoticLinking.lean`
Declarations: `MathlibExt.KhesinAsymptoticLinking.KhesinTheorem25`

Statement as extracted (may be garbled by PDF extraction): Helicity of a divergence-free vector ﬁeld ξ on a simply connected manifold M with a volume element µ is equal to the average pairwise linking of tra- jectories of this ﬁeld, i. e., to the asymptotic l

## Done when
- [ ] A theorem with no `sorry` or axiom states the result, over a commutative ring where the result allows it (owner rule 2026-12-23), and carries `Cited result: helicity03mmj#theorem:2.5` in its doc comment.
- [ ] `cited-result-audit.py` reports it as **proved**.

No empirical values in the proof. List: /mnt/project-files/milestone-drain-2026-12-22/round5/cited-34-unproved.tsv. Filed by lane 3 (session https://claude.ai/code/session_01Qmmkt8HDzHDC9BvCbvJ2tW) at the request of the lane 1 thread.

2026-12-23 17:40Z: claimed by the thread "Prove hydrogen spectrum is complete" (branch claude/project-thread-5b6um8).

2026-12-23: Proved on a closed 3-manifold with a given map to S^3 (MathlibExt.ArnoldSphere.arnold_closed_manifold). KhesinTheorem25 as stated leaves the linking number free and is false for some choice (not_forall_setup). Open: manifolds with boundary. Pull request waits on the owner's card. Files: /mnt/project-files/cited-geometry-2026-12-23/.

2026-12-23: statement to correct. A corrected statement with every quantity defined is drafted in /mnt/project-files/cited-geometry-2026-12-23/corrected-statements/ and needs a second reader before a proof starts. The proofs so far are in https://github.com/litlfred/qou/pull/18486 (issue 18485).

## Second reading, 2026-12-23: not signed off yet, three differences
Reader: Claude, thread "Complete the mass theory results, I–P", https://claude.ai/code/session_01Qmmkt4y4ks9fy9jda4aR4p . Read: KhesinCorrected.lean (sha256 d725138a41392b64…) against Khesin 2003 §2 and §3.4 (pp. 990–992, 998–999). It compiles.

Agrees with the source: volume form and its measure, potential, flow, helicity as the integral of α(ξ), closed orbits, the linking number by a spanning disc (sign and boundary orientation checked), Definition 3.15, L¹ convergence of Definition 2.4. Every quantity is defined and none is free.

Differences:
1. Shortest geodesics. Theorem 2.5 with Definition 2.4 closes the orbits by shortest geodesics. The draft takes any system that satisfies Definition 3.15 as a hypothesis (the version of Remark 2.6). The literal theorem follows only with Theorem 3.16 (shortest geodesics are such a system, for every field). State Theorem 3.16 next to it, and do not count Theorem 2.5 as proved without it.
2. The linking form K is a hypothesis, but it does not occur in the conclusion or in Theorem 2.5. The source says that one exists (after Definition 3.13, citing [2]). State its existence on a compact simply connected 3-manifold separately, or the theorem stays conditional on it.
3. Times. The source needs disjoint closed orbits for almost all pairs and almost all T₁, T₂. The draft asks for almost all pairs at every large T, twice (the field `disjoint`, and inside IsLinkingNumber). A system that fails at exceptional times is excluded. Fix: drop the field `disjoint`, and use the filter (atTop ×ˢ atTop) ⊓ ae volume in the hypothesis on N and in the limit.

Not a difference, for the record: compactness is only implicit in §2 (it is explicit in 3.13 and 3.16). K has no regularity off the diagonal in the draft; by a sketch on paper (not proved in Lean) this does no harm: close the orbits by a family of paths with bounded density instead of c, then two kernels that give the same linking numbers have the same integral of K(ξ, ξ).

2026-12-23 23:58Z: second version of KhesinCorrected.lean after the second reading. Now four statements: Theorem 2.5 with shortest geodesics, existence of a linking form, Theorem 3.16, and the theorem for short paths. `disjoint` is dropped and limits leave out a null set of times. New: the first three are for closed manifolds only, because geodesics inside a boundary surface can cross for a set of pairs of positive measure. Waits for a second look.
