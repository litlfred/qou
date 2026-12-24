---
# qou-bb0i
$schema: bean/1.0.0
title: 'DRIFT: kite-tail reconciliation fails on main under both intra words'
status: completed
type: task
created_at: 2026-12-19T14:06:50Z
updated_at: 2026-12-22T15:15:50Z
parent: qou-5vkl
---

Found in the β_Bor re-score (PR #15964): computations/kite-tail-reconciliation.witness.json went True→False, but the sweep shows it fails under grouped too (kite_power_drops_under_cancel, deuteron_pr545). Not a word effect; find what on main moved. See docs/audits/2026-12-19-intra-word-rescore-on-bbor.md.

## 2026-12-19 15:40Z — cause found (antipode/kite thread)
Both causes are owner rulings; nothing else moved. (1) Markov parameter C→D (2026-08-09): with u=√q, C gives (u²+1) and D gives (u⁴+1), but the producer hardcodes KITE_FACTOR=u²+1. (2) Colour-weighted p-n letter (2026-06-01), which affects the deuteron only. Preregistered and exact: under C, the A=1 witness reproduces exactly; under C with the colour-blind p-n letter, the deuteron reproduces exactly (32u^40(u²+1)^5 | ^3). Under D the un-reduced (u⁴+1) power is 3A−1, which matches prop:full-pole-structure-mass-trace. The witness is auditOnly and no content block consumes it. Open: owner decides retire / rescope to D / keep as C history. Audit docs/audits/2026-12-19-kite-tail-drift-two-owner-rulings.md; probe computations/probes/kite_tail_convention_drift/ (local commits 29a9f640a3a..91360c7ccc6; PR follows once #15933 frees the branch).

## 2026-12-19 15:40Z — owner chose rescope to D; PR #16009 (issue #16008). Producer asserts c·u^e·(u⁴+1)^(3A−1), witness 6/6. Waiting on owner merge tap (compute change).

## 2026-12-22 — completed (thread "Clear the stabilization platform chores", lane R5-N4)
PR #16009 (rescope to convention D, the owner's choice) merged. On main 25651c4f38, computations/kite-tail-reconciliation.witness.json has allPassed true (computedAt 2026-12-19T15:19Z).
