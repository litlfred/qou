---
# qou-xlfx
$schema: bean/1.0.0
title: Backfill KG nodes for Lean topic HeckeTemperleyLieb (520 modules)
status: completed
type: task
created_at: 2026-11-28T20:58:26Z
updated_at: 2026-11-28T20:58:26Z
parent: qou-qm2d
---

Library modules in topic `HeckeTemperleyLieb` with no block in the paper: 520 need a block, 7 already covered (measured 2026-11-28). List them with `python3 -I scripts/lean-kg-coverage.py --topic HeckeTemperleyLieb`. Definition of done and conventions: parent epic qou-qm2d.

- 2027-01-01: claimed by the thread "Write paper blocks for the physics clusters" (after qou-1j0b). Same process: sort, search the paper first, write only real results, label helpers internal.

- 2027-01-02, group 1: branch claude/hecke-kg-backfill-1-2027-01-01, four results on the Jones and Alexander polynomials of closed braids, 16 internal labels. Checks pass. The PR waits for the owner. The unit circle bound is Stoimenow math/0606435v2, Theorem 7.4, and the page credits it. He also published the correction of Jones 1985, Corollary 24 (math/0110016); the page does not mention that corollary, because the printed page could not be read. Left for group 2: JonesClosedBraidDegree (Theorem 5), JonesSixthRoot, JonesFourthRootLinks, JonesFourBraid (Theorem 22), ClosedBraidLinearInvariant.

Group 2 (2027-01-02, PR 22737, on top of PR 22730): jones-value-of-a-link-at-i, jones-test-against-the-mirror-image, jones-relation-for-closed-four-braids, loop-value-at-a-level-is-rigid. 204 supporting files labelled internal, about 200 of them in bulk by title and imports.

Group 3 (2027-01-02, PR 22743, on top of PR 22737; PR 22730 merged): young-symmetrisers-over-any-ring, bruhat-order-by-ranks, hecke-families-are-rigid, hook-sum-and-squared-contents. 19 supporting files labelled internal.

2027-01-02, group 4: PR #22746 (ready), 3 results: prop:hecke-basis-for-every-coxeter-group, prop:markov-trace-positive-window, prop:dominance-is-the-bruhat-order. 13 internal labels, 133 stale lines of import shims refreshed. Groups 2 and 3 (#22737, #22743) are merged. About 290 files of this topic still have no label.

2027-01-02, group 5: PR #22747 (ready, on top of #22746), 3 results: prop:temperley-lieb-crossing-is-the-r-matrix, prop:tensor-powers-split-into-jones-wenzl-summands, prop:hecke-elements-modulo-h. 178 internal labels. 171 files of this topic still have no label. Candidates: HeckeLanglandsDual, LinkDiagramMarkov, LengthAdditive, HeckeSymmetricAlgebra, MonotoneWordTraceFactorizes, MarkovTraceRadical, Specht* (absolute irreducibility, multiplicities).

Group 6 (Jan 2 2027), the last files: PR #22750, on main. Groups 4 and 5 (#22746, #22747) are merged. Five pages: closed braids under the Markov moves, when the Markov trace is multiplicative, when the Temperley-Lieb algebra is separable, its Gröbner-Shirshov basis, the Birman-Murakami-Wenzl relations on a self-dual strand. All other files of the topic have a label with a reason. Close this bean when #22750 merges. Open question, not claimed: for which delta and n >= 5 is TL_n(delta) separable over a ring (criterion: all Gram determinants are units; an explicit list only for n <= 4).

2027-01-02: PR 22750 is merged. All six groups are on main, and every file of the topic has a page or a label. Closed.
