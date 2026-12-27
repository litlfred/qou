---
# qou-tr22
$schema: bean/1.0.0
title: 'Link Tran Lemma 2.2 to its Lean proof, and correct the locator Kuniba-Okado Theorem 5'
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T01:00:00Z
updated_at: 2026-12-27T01:00:00Z
parent: qou-nalu
---

`arxiv-1404.0331v1#lemma:2.2` is proved on main (`NguyenTranTorus.tran_lemma_AJ0`) without a claim id. `arxiv-1208.1586v4#theorem:5` is not a claim of that paper: the theorem is Theorem 5 of Kuniba-Okado-Yamada, proved on main; one comment line names both papers.

Held by "Prove cited quantum-group results in Lean" (lane R5-N1), session https://claude.ai/code/session_01Qmmkt7GhxfXaiusooQkKNJ.

## Done when
- [x] The audit lists Lemma 2.2 as proved and no longer lists Theorem 5 under arXiv:1208.1586.

2026-12-27: done in the same local commit as qou-yk72 (4aeb1c9a9a), Lemmas 2.2 and 2.3 both; the audit lists both as proved and no longer lists arxiv-1208.1586v4#theorem:5.

2026-12-27: in PR #20336.

2026-12-27: closed. PR #20336 merged to main as 37e7747196. The cited-result audit on main f3e3eb75fd lists arxiv-1404.0331v1#lemma:2.2 as proved and lists nothing under arXiv:1208.1586.
