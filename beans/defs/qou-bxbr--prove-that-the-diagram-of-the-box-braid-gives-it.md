---
$schema: bean/1.0.0
title: 'Prove that the diagram of the box braid gives its skein tree (prop:box-braid-irreducibility)'
status: in-progress
type: task
priority: high
created_at: 2026-12-22T23:55:00Z
updated_at: 2026-12-22T23:55:00Z
parent: qou-pcit
---
qou-i2nx was closed while part of the result stayed cited. This bean holds that part.

Owner direction, 2026-12-22 22:52Z, verbatim: "There have been several PRS that were approved with temporary results. They really need to be fully lien proved and not cited. No stories"; and 21:59Z: "No exceptions. Do everything as general as possible".

## Missing
The lower bounds for crossing number and braid index are proved on a model of knot invariants. Missing: the passage from the diagram of T(3,5) to the skein tree used there.

## Done when
The block's statement is a Lean theorem with no cited step, no named hypothesis for it and standard axioms only, stated as generally as it holds.

Free when filed (links cluster).

Register: /mnt/project-files/milestone-drain-2026-12-22/round5/temporary-results/README.md; who takes what: ALLOCATION.md beside it. Filed by thread "Prove all temporarily approved results", session_01Qmmkt7CddvgCYLFbNcztr4.

### 2026-12-23 01:35Z claimed by thread "Complete the mass theory results, I–P"
(https://claude.ai/code/session_01Qmmkt4y4ks9fy9jda4aR4p) Slice 1: every braid word, on any number of strands, whose
closure is Markov-equivalent to (s0 s1)^5 has at least 3 strands and at least 10 letters, on `BraidClosure` with the
real HOMFLY polynomial (no skein-tree hypothesis), as general as it goes (positive braids). Slice 2: all link diagrams.

### 2026-12-23 slice 1 proved (issue #17894, branch claude/project-thread-e5cdx0-crossing)
`QOU.LinkCarrier.positive_fullTwist_least`: a positive braid with a full twist has the fewest strands and letters among
all braids with the same closure (closure = braids modulo the Markov moves); torus links T(n+1,k), k >= n+1; T(3,5): 3
strands, 10 letters. No skein tree, no hypothesis. Merge waits on the owner card of 01:49Z.
Slice 2 (diagrams that are not closed braids) needs the regular-projection model and Alexander's and Markov's theorems
for PolygonalLink, slices S4 and S5 of thread "Build knot-theory Lean layer" (qou-1js9, qou-37dd). Then: HOMFLY of a
diagram, its skein relation at a crossing, and Morton's bound c - s + 1 by Seifert circles.

## 2026-12-23, route for slice 2 (all link diagrams)

Nothing below is proved; it is a plan. It may avoid Alexander's and Markov's theorems.

- `MathlibExt/LinkDiagramCode.lean` has diagram codes with Reidemeister moves, and `LinkDiagramMarkov` / `LinkDiagramBraidMarkov` prove that the closure of a braid is well defined there. The sl_N state sums are invariants of a code.
- A code D equivalent to the closure of the positive full-twist word (n strands, c letters) must satisfy c(D) >= c. Two bounds on a planar code give it: s(D) >= n from the v-spread (Morton, Franks-Williams), and c - n <= c(D) - s(D) from the z-degree (Morton).
- Both bounds need planarity, and a code has none (it also describes virtual diagrams). The missing definition is a planar code: at least, every Seifert circle has total turn +1 or -1.
- To check against the knot layer (qou-1js9): that planar codes up to these moves are the links of `PolygonalLink`. Without that, the result is about codes, not links.
