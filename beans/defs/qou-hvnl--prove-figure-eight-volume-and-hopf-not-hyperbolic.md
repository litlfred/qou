---
# qou-hvnl
$schema: bean/1.0.0
title: 'Prove that the figure-eight knot is hyperbolic and the Hopf link is not (lem:hyperbolic-volume-not-linear)'
status: completed
type: task
priority: high
created_at: 2026-12-23T11:47:36Z
updated_at: 2026-12-26T16:06:47Z
parent: qou-pcit
---
The lemma that the hyperbolic volume of closures is not linear on H_n(q) was split from lem:degree-one-braid-trivial-volume, whose other clauses are proved in Lean (qou-unlk). It still cites two facts.

## Missing
1. The complement of the figure-eight knot has a complete hyperbolic structure of finite nonzero volume (Thurston, two regular ideal tetrahedra).
2. The complement of the Hopf link has none of finite volume (Martelli). Suggested route: it is covered by R^3 with deck group Z^2; two commuting isometries without fixed points leave a quotient of infinite volume, as in QOU.HyperbolicVolume.vol_eq_top_of_isometry.

## Done when
The block's statement is a Lean theorem with no cited step and standard axioms only.

Filed by thread "Clear stalled milestone items, part 1", https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE

2026-12-23: taken by thread "Clear stalled milestone items, part 1". The Hopf link comes first.

2026-12-23: the Hopf link is no longer needed. sigma_1 sigma_2 sigma_1 is conjugate to sigma_1^2 sigma_2, which the quadratic relation puts into the span of words with volume 0 (QOU.Photon.eq_zero_of_conj_invariant, any commutative ring; branch claude/unknot-not-hyperbolic-2026-12-23). What is left: one hyperbolic closure of a three-strand braid, such as the figure-eight knot, has a complete hyperbolic structure of finite volume. Coordinate with the thread that builds the gluing for two-bridge knots (qou-1lt2, branch claude/one-loop-torsion-two-bridge) and with #18224.

2026-12-23: open, not finished. Likely route: the glued two-bridge triangulations and their complements in PR #18275 (thread "Complete the surreals appendix results"). The gluing is not to be built twice.

2026-12-23: the geometric half is proved in Lean. PR 18313 (with the merge steward): the space glued from the ideal tetrahedra is complete hyperbolic of finite volume, for every placed gluing that satisfies its conditions; applied to 4_1, 5_2 and the Borromean rings. Issue 18315, branch claude/ideal-tetrahedra-simplices-2026-12-23: that space is homeomorphic to Glue.Space (Glue.ofGluing D.toGluing) R 2 of PR 18275 (gluedTets_homeomorph), and the space collapsed from the figure-eight diagram is complete hyperbolic of finite volume (figureEightDiagram_isHyperbolic). Still open, so this bean stays open: the homeomorphism of that space with the knot complement (PR 18275's thread); IsHyperbolicOfFiniteVolume.of_homeomorph then gives the theorem. The collapse of the 5_2 diagram is not matched with the 3-tetrahedron gluing here. Session https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE

2026-12-23: PR 18313 merged (9938928d3e, 15:06Z). Still open: the homeomorphism with the knot complement (PR 18275's thread).

2026-12-24: proved in Lean with nothing cited, PR #18701 (issue #18700): QOU.LinkCarrier.volume_linear_iff. The paper text is on branch claude/closed-braid-volume-text-2026-12-24 and waits for an owner card.

2026-12-24: every torus link has simplicial volume zero (`QOU.LinkCarrier.volume_torus`), with nothing cited: PR #18706, issue #18702, on top of #18701. This is the torus-knot clause that prop:thurston-volume-additivity cites from gromov1982; the text change follows separately.

2026-12-26: complete. Lean and text are on main: the simplicial volume of a closed braid is a link invariant and is linear only for at most two strands (PR 18768, merged 2026-12-24).
