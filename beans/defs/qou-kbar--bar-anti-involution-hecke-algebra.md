---
# qou-kbar
$schema: bean/1.0.0
title: "prop:kl-bar-hecke-anti-involution in Lean: existence, uniqueness and the trace of the bar anti-involution"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T20:10:00Z
updated_at: 2026-12-27T20:10:00Z
---

The existence of the anti-involution S on H_n (item 1) is cited; the Lean reference proves only scalar identities for one generator. Claimed by the thread "Prove cited information and knot results in Lean" (R5-N7).

Plan: S = bar map composed with word reversal, on the Hecke algebra over any commutative ring with an involution exchanging q and q^-1; uniqueness; the no-go of item 2 through the character sigma -> q; for item 3 the full statement tr(S x) = bar(tr x) for every x, by uniqueness of the Markov trace, where the page claims only generators.

## Done when
- [x] Lean.
- [ ] Page; second reading; owner card.

2026-12-27: `QOU.Hecke.BarAntiLaurent.kl_bar_hecke_anti_involution` compiled, standard axioms; issue #20997; head bfe5c3977ae1ed6ccfab650ea789216e693734fe on claude/project-thread-g0novz. Card and second reading asked.
