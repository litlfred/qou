---
# qou-zqp4
$schema: bean/1.0.0
title: 'Issue #10155: Topology infrastructure for the generation count (PL braid closures, surfaces, annuli)'
status: todo
type: task
priority: normal
tags:
    - github-issue
    - issue-mirror-2026-12-04
created_at: 2026-12-04T15:51:31Z
updated_at: 2026-12-26T18:39:54Z
parent: qou-5vkl
---

Mirror of GitHub issue https://github.com/litlfred/qou/issues/10155 (no bean was named in it).
Merged PRs that reference it: #10156.

Next step: read the merged PRs against the issue. If they settle it, mark this bean
completed and close the issue. Otherwise record what is still open here.

## Issue text (copied 2026-12-04)

PRs #10137 (orientation-annulus generation index) and #10129 (essential-curve filter on Σ₄) cite topology steps instead of proving them. Mathlib has no PL topology, knots, surfaces or 3-manifolds.

Cited steps (inventory: thread "Build missing Mathlib topology infrastructure"):
- C1 a single-strand component of a braid closure is unknotted
- C2 a link bounding an annulus with unknotted core is T(2,2k) (Epstein)
- C3 Seifert surface of σ^{2k} has genus |k|−1 (Stallings)
- C4 hyperbolic link exteriors have no essential annulus (Thurston)
- C6 genus bounded below by the Alexander/Conway degree
- C7 essential curves on Σ₄

Owner scope ruling 2026-11-28: stages A–E all in scope (recorded in `docs/coordination/owner-rulings.md`).

Stages:
- [x] A geometric braid closure; fixed strands are unknots (C1) — branch `claude/topology-infra-2026-11-28`
- [ ] B PL surfaces with boundary, annuli, Seifert surfaces
- [ ] C Conway/Alexander genus lower bound
- [x] D annulus classification (three-strand links, PR #20151, merged 2026-12-27)
- [ ] E no essential annulus in hyperbolic exteriors
- [ ] folio exposition following the KG conventions for Lean (owner, 2026-11-28)

Session: https://claude.ai/code/session_01Qmmkt4r7oBhhK3M8e97KeS

2026-12-05 triage (thread "Triage the 41 untracked qou issues"): Kept open. Stage A done (#10156). Open: stages B (PL surfaces, annuli, Seifert), C (Conway/Alexander genus bound), D (annulus classification), E; PR #10137 still open and cites these steps.

## 2026-12-15 — re-checked against merged PRs (milestone drain, batch D)
The issue was already checked against its merged PRs in the 2026-12-05 triage (comment on the issue), and its open items still stand. No PR merged since then settles them. Stays todo; the issue stays open.

## 2026-12-19 relevance changed by the tau ruling (thread "Finish flavour mass PRs")
With tau = sigma0^6 sigma1^-1 (closure T(2,6), owner card 2026-12-18) the three-valued index no longer separates mu from tau: every T(2,2k), k >= 2, has index 1 (`torus_genIndex`). The classification stages B-E would now prove a split e | {mu, tau} | hyperbolic, not three generations. Narrowing note and decide checks on branch claude/tau-generation-index-narrowing-2026-12-19 (docs/audits/2026-12-19-tau-generation-index-narrowing.md). Weigh this before investing in stages B-E.


## Claim and first result 2026-12-23 (thread "Complete the mass theory results, I–P")
Stage C claimed (no objection from "part 2" of the knot layer; "Build knot-theory Lean layer" asked, no answer yet). Done on branch claude/project-thread-e5cdx0-twelve, head 54c4a49309, awaiting the owner's card: `BraidKnotOctonion/Topology/Surface/SeifertMatrix.lean` restated over any commutative ring; invariance of the Alexander polynomial under S-equivalence; span of the polynomial <= size of every S-equivalent matrix; a matrix with nonzero determinant is minimal in its class; skein relation. Left in stage C: that the Seifert matrices of one link are S-equivalent (topology), or its combinatorial form for braid closures.

Second result, same branch, head effdb4f9f4: `HeckeTemperleyLieb/ConwayDegreeBound.lean`. The Conway polynomial of a closed braid is defined over any commutative ring with q·qi = 1, without inverting z; for a word with k letters on m + 1 strands every exponent of q lies in [-(k-m), k-m], where k - m = 1 - chi of the surface of discs and bands, and this holds for every braid presentation of the link. Left in stage C: surfaces that do not come from a braid word. Stages B, D and E not started; see the 2026-12-19 note on their reduced relevance before investing.

2026-12-23 15:10Z: stage C results are in PR #18355 (approved, in the merge queue). The rest of stage C (deg Conway <= 1 - chi for every Seifert surface) and part of stage B (Lean Seifert surfaces, surfaces of closed braids) are with bean qou-t0no, issue #18391, branch claude/seifert-surfaces-2026-12-23. The claim here is released; stages D and E are open.

2026-12-24: PR #18355 merged (136e4226df, 00:15Z).



## 2026-12-24 00:55Z smearing thread (relayed)
Stage E compiles in Lean with no cited steps. In a cusped hyperbolic 3-manifold, an annulus with boundary in the cusps and non-contractible core moves into the cusps rel boundary, and so does a π₁-injective torus; both hold for every finite-volume quotient of H³. The PR opens after PR 18565 merges. Still open: stage D (classification of annuli) and S-equivalence of the Seifert matrices of all surfaces of a link. Priority normal: after the tau ruling these stages no longer prove the generation count.



## 2026-12-24 07:41Z
Stage D (classification of annuli) and S-equivalence of the Seifert matrices of all surfaces of a link are claimed by 'Prove volume additivity over blocks'. The smearing thread keeps stage E (waiting on 18565).



## 2026-12-24 07:46Z
The stage D claim by 'Prove volume additivity over blocks' is withdrawn before it started: places are kept free for the first-principles chain. Stage D is open.



## 2026-12-26 18:40Z
Stage D (classification of annuli, issue 20066) is proved in Lean without hypotheses by 'Clear stalled milestone items, part 1', and waits on the owner's card in that thread.

## 2026-12-27 23:55Z stage D checked (thread "Drain stability beans, slice 4 of 5")
Stage D is merged: PR #20151 "Annulus classification of three-strand links, without assumptions" (merged 2026-12-27 00:46Z) closes issue #20066. Ticked above. The bean stays open: stage B (PL surfaces, the rest with qou-t0no), stage E (the smearing thread, waiting on PR 18565) and the folio exposition are still open.
