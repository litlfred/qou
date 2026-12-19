---
# qou-8vvq
title: 'RECHECK: aoperator A=5 crosscheck — combiner vs transfer disagree by 28.8 (rel) on β_Bor'
status: in-progress
type: task
created_at: 2026-12-19T14:06:49Z
updated_at: 2026-12-19T14:06:49Z
parent: qou-5vkl
---

Re-scored on β_Bor in PR #15964. computations/probes/aoperator_a5_crosscheck.witness.json True→False. Likely one code path inside the producer still builds the grouped word; check both paths use atom_canonical_crossings default. Cited in docs/audits 2026-08-24-qfac*, 2026-06-17-aoperator-a6*, 2026-08-28-old-muon*, and the 2026-08-25 workplan. See docs/audits/2026-12-19-intra-word-rescore-on-bbor.md.
