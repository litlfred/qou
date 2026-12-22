---
# qou-kz9i
$schema: bean/1.0.0
title: 'embeddability-closure: spectral-filter remark genus claims and localisation hypothesis'
status: completed
type: task
priority: normal
tags:
    - narrative-proof
created_at: 2026-11-29T16:33:53Z
updated_at: 2026-12-22T22:28:45Z
parent: qou-uisz
---

thm:embeddability-closure is restated without arbitrary crossing changes, and items 2-3 are conditional on the hypothesis that every knot of Seifert genus <= 4 admits a localized knot structure. Derive or state that hypothesis as a definition or conjecture. The companion remark embeddability-closure-spectral-filter still claims |g(L+)-g(L-)| <= 1 under a crossing change; check it, since crossing changes from the unknot reach knots of every genus. Re-read predicted-spectra/knot-formula-table and torus-embeddable-complete against the restricted moves.

From the narrative-proof owner-items pass, 2026-11-29.



2026-12-20: audit PR #16117 (issue #16116) handed to the merge steward. Content fix awaits an owner card.



2026-12-20: owner card "Replace with the true statement"; content fix pushed to PR #16117 (e95449d5510).

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22 claimed
Thread "Clear stalled milestone items, part 1" (https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE), round-5 lane R5-F6a. Re-measuring on main.

## 2026-12-22 resolved, waiting on the merge
Owner cards 17:52Z then 18:02Z ("Prove it in the remark"): by def:localized-knot every knot admits the structure, with the unit as its point, so the hypothesis is gone and the genus bound stands as its own condition. Issue #17476. Follow-up seen: genus-filtration-ideal-derivation.md uses "localized knot structure on Σ_g" in a relative sense that the definition does not give.

## 2026-12-22 closed
Merged in PR #17502. The localisation hypothesis is gone: every knot has a localized-knot structure, proved in the remark, and the genus bound is its own condition. Not covered: genus-filtration-ideal-derivation.md says "localized knot structure on Σ_g" in a relative sense that the definition does not give.

## Summary of Changes
The localisation hypothesis is gone: every knot has a localized-knot structure, proved in the remark, and the genus bound is its own condition. Not covered: genus-filtration-ideal-derivation.md says "localized knot structure on Σ_g" in a relative sense that the definition does not give.
