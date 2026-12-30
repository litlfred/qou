---
# qou-bxbr
$schema: bean/1.0.0
title: 'Prove that the diagram of the box braid gives its skein tree (prop:box-braid-irreducibility)'
status: completed
type: task
priority: high
created_at: 2026-12-22T23:55:00Z
updated_at: 2026-12-23T17:24:41Z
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

## 2026-12-23 13:30Z slice 2 (all link diagrams) claimed by thread "Clear stalled milestone items, part 1"
https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE ; the thread of slice 1 has handed it over (it keeps PR 18084). New files only. Nothing below is proved yet.

Plan (no virtual codes, no Seifert surfaces, no Whitney index):
1. A spread shadow: a finite vertex set V with positions in the plane, and disjoint crossings x = (a -> b, c -> d) whose four vertices are near the crossing. A state is a set A of crossings that are kept, with signs; at the others a -> d, c -> b. All states use the same vertices; only the successor permutation changes, by a transposition. Heights are +1 / -1 at the two strands of a kept crossing.
2. Two bounds for a state D with c crossings, writhe w, s Seifert circles (cycles when no crossing is kept): deg_z P <= c - s + 1 and deg_v P <= w + s - 1. Induction on c and on the number of switches from a descending diagram; both sides behave well under the skein relation.
3. Base case, mu components, P = ((v^-1 - v)/z)^(mu-1). The z bound needs only s <= c + mu (transpositions). For the v bound take the descending diagram or its mirror image, whichever has w >= 0: then s >= mu is enough. That is the only place where the plane is used: smoothing two crossings of the same two components keeps mu, and two closed polygons in the plane cross an even number of times.
4. A positive braid with a full twist (n strands, l letters) has deg_z P = l - n + 1 and deg_v P = l + n - 1 (PR 18084). So c >= w >= l + n - s and c >= l - n + s, hence c >= l.
5. Geometry on PolygonalLink: refine a regular projection to a spread shadow with the same crossings; same shadow and same over/under data give equivalent links; the three states at a crossing are a SkeinTriple (PR 18229); a descending state is an unlink.

### 2026-12-23 slice 2 proved (issue #18331, branch claude/link-diagram-crossing-bound-2026-12-23, 53ff78a3c8)
`QOU.MathlibExt.PL.GeomBraid.positive_fullTwist_minimal`: for a positive braid with a full twist, every regular projection of every link of the type of its closure has at least as many double points as the braid has letters, and some projection has exactly this number (`crossingNumber_eq`). T(n+1,k), k >= n+1: k n; T(3,5): 10. No cited step, axioms propext, Classical.choice, Quot.sound. The block prop:box-braid-irreducibility states and explains it. Stacks on PR #18084. Next: merge checks, then the owner's card.
Follow-up, not part of this bean: prf:em-coupling-projection (mass-theory, an earlier chapter) still cites murasugi1996 for the crossing number p(m-1) of T_{m,p}; `crossingNumber_torus` proves it for every p >= m.

2026-12-23: slice 1 merged, PR #18084 (16:27Z, DR-2094): the bound for closed braids. Slice 2 (every link diagram) stays open here.

**2026-12-23, session_01Qmmkt7PMZNBmBucEeLrTrE.** Merged in #18435 (c5c2751e58); issue #18331 is closed. The skein tree of the box braid is proved from its diagram.
