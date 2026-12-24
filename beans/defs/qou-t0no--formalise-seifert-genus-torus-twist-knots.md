---
# qou-t0no
$schema: bean/1.0.0
title: 'Formalise in Lean the Seifert genus of torus knots and twist knots (cited seifert1935 in thm:embeddability-closure)'
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - citation-lean
    - brings-surface
created_at: 2026-12-11T18:40:00Z
updated_at: 2026-12-24T07:48:27Z
parent: qou-pcit
---

Result-completeness drain vol3, 2026-12-11. thm:embeddability-closure now states only the genus bound g(K) <= 4, provedIn seifert1935 for g(T_{p,q}) = (p-1)(q-1)/2, with the twist-knot genus (4_1, 5_2 have genus 1) and the invariance of components under Hopf linking / colour-tube threading argued in prf:embeddability-closure. The Lean sibling embeddability-closure.lean stores the genus as a structure field. Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean".

## Done when

A Lean definition of Seifert genus (or a certified lower bound via the Alexander polynomial degree together with an explicit Seifert surface) for torus knots and the two twist knots, with g(T_{p,q}) = (p-1)(q-1)/2 proved, cited from thm:embeddability-closure.

Also (prose-only steps of prf:embeddability-closure):
- *Linking moves*: Hopf linking and colour-tube threading leave every component unchanged, so each component of a link built from the generators by these moves is isotopic to a generator (needs a Lean model of links and of the two moves).
- *Twist knots*: 4_1 and 5_2 have Seifert genus exactly 1 (an explicit genus-1 Seifert surface from the standard twist-knot diagram, and non-triviality, e.g. by the Alexander polynomial).

Scope widened 2026-12-11 (vol3 fix round 2, after independent review rr-vol3 note 3): this bean covers the cited theorem AND the steps argued only in prose in the proof block, which have no Lean either.

## Fill-lean 2026-12-11 (qou PR #13693, branch claude/fill-lean-E-2026-12-11)

RESEARCH: no Seifert surfaces/genus/Alexander polynomial in Mathlib or the repo; lower bound 2g >= deg Delta is topological. Multi-week.

- 2026-12-22 claimed by thread "Build knot-theory Lean layer" (round 5, knot-layer cited).
- 2026-12-22 sizing (thread "Build knot-theory Lean layer", main 25651c4f38): the repo has a braid carrier (`QOU/BraidsAndKnots/LinkCarrier.lean`: Braid, MarkovEquiv, BraidClosure, statements `AlexanderTheorem`/`MarkovTheorem` as Props over an abstract `LinkModel`) and a combinatorial diagram layer (`MathlibExt/LinkDiagramCode.lean`, Reidemeister moves; `HeckeTemperleyLieb/LinkDiagramMarkov.lean`). Mathlib has no PL topology, no isotopy of links, no Seifert surfaces. Seifert genus needs surfaces (no Mathlib support). A combinatorial substitute: canonical Seifert surface from Seifert circles gives the upper bound g ≤ (c − s + 1 − μ)/2 on diagrams; the lower bound 2g ≥ span of the Alexander polynomial needs the Seifert matrix and its invariance (S-equivalence). Size: multi-week. Kept in-progress for the owner card.

### 2026-12-23 14:35Z taken by thread "Clear stalled milestone items, part 1"
https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE ; the knot-layer thread, which sized this item, has been told. New files only, on top of the diagram files of issue #18331. Goal: embedded triangulated Seifert surfaces of a PolygonalLink, the surface of a closed braid, and deg of the Conway polynomial at most 1 - chi for every Seifert surface. Nothing is proved yet.

2026-12-23: slice 1 proved on branch claude/seifert-surfaces-2026-12-23 (head 72696da250, issue #18391). Lean: SeifertSurface, seifertGenus, braidSurface (chi = strands - letters, boundary = closed braid), components_torus (gcd), genus_torusType_le ((p-1)(q-1)/2), embeddability_closure (the block thm:embeddability-closure, no citation left), braid_closure_geometry item 3 for the real closed braid. Open: the lower bound (genera exact), and genus 1 for 5_2 (the braid surface gives 2). Session https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE

2026-12-23: branch claude/seifert-genus-lower-bound-2026-12-23 pushed. Proved: colouring determinant = Conway solution (Shadow.colourDet_eq); points beside strands (Seifert/PlanePaths.lean). Plan of the rest: /mnt/project-files/seifert-genus/lower-bound-plan.md. Session https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE

2026-12-23: proved in Lean, PR #18487 (Lean only, contains #18482). deg of the Conway polynomial <= 1 - chi(S) for every connected Seifert surface (SeifertSurface.exists_conway, over Z); exact genus of closed positive braids and all torus links (seifertGenus_positive, seifertGenus_torus). Left: the paper blocks that still cite exact genera, prop:torus-link-t2n-genus first (paper text, owner card).

#18487 (Lean) merged 2026-12-23 19:07Z. Text branch claude/torus-genus-paper-2026-12-23 waits for the owner's card.

2026-12-23 22:26Z: the owner chose "Open and merge" for the text; PR 18560.

2026-12-24: the paper text on exact genera is merged (#18560, 00:54Z). Left: genus exactly 1 for the twist knot 5_2 (the braid surface gives 2). Taken next by "Clear stalled milestone items, part 1", https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE

2026-12-24, plan for the genus of 5_2, not proved yet: surfaces with one disc per strand and one band per band generator (chi = strands - bands), for all braids written in band generators. 5_2 = closure of s1^2 (s1 s2 s1^-1) s2, 3 discs, 4 bands. Plan: /mnt/project-files/seifert-genus/band-surface-plan.md

2026-12-24: PROVED in Lean, PR #18688 (issue #18661, Lean only): every twist knot has genus exactly 1 (twistKnot_genus), 4_1 and 5_2 included, inside two two-parameter families with Conway polynomial, components and genus. The last open item of this bean; complete it when the PR merges. Session https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE

2026-12-24: #18688 merged at 07:33Z (33b9c4ecc0): every twist knot has Seifert genus 1, with 5_2 and the figure-eight knot, proved in Lean. https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE
