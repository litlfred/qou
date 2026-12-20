---
# qou-8vvq
$schema: bean/1.0.0
title: 'RECHECK: aoperator A=5 crosscheck — combiner vs transfer disagree by 28.8 (rel) on β_Bor'
status: in-progress
type: task
created_at: 2026-12-19T14:06:49Z
updated_at: 2026-12-19T15:10:00Z
parent: qou-5vkl
---

Re-scored on β_Bor in PR #15964. computations/probes/aoperator_a5_crosscheck.witness.json True→False. Likely one code path inside the producer still builds the grouped word; check both paths use atom_canonical_crossings default. Cited in docs/audits 2026-08-24-qfac*, 2026-06-17-aoperator-a6*, 2026-08-28-old-muon*, and the 2026-08-25 workplan. See docs/audits/2026-12-19-intra-word-rescore-on-bbor.md.

## 2026-12-19 — cause found and fixed (thread "Prove the N26 Borromean rank step", session_0151ZZJwGerTVrgnHNfDw8kT)
Not the word. Both code paths call atom_braid_word_3A(2, 3). The producer reuses /tmp checkpoints: DIAG_CACHE was keyed by (len(W_inner), q) and grouped / β_Bor words have equal length; CHI_CKPT had no key. The PR 15964 run restored grouped-word χ for all 176 λ (witness combiner_seconds = 1.5e-5). Fix: key both on a sha256 of the word plus q. Re-run on main 7de7dc9c4 (β_Bor): per-λ max diff 2.84e-13 (rel 1.25e-14), tr_M 0.002155078999 both ways, rel 1.41e-15, allPassed True. Patch + log: /mnt/project-files/handoff/qou-8vvq/. To land on PR 15964 (it regenerated this witness). Close once that lands.
