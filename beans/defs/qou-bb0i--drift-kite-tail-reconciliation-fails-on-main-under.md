---
# qou-bb0i
title: 'DRIFT: kite-tail reconciliation fails on main under both intra words'
status: todo
type: task
created_at: 2026-12-19T14:06:50Z
updated_at: 2026-12-19T14:06:50Z
parent: qou-5vkl
---

Found in the β_Bor re-score (PR #15964): computations/kite-tail-reconciliation.witness.json went True→False, but the sweep shows it fails under grouped too (kite_power_drops_under_cancel, deuteron_pr545). Not a word effect; find what on main moved. See docs/audits/2026-12-19-intra-word-rescore-on-bbor.md.
