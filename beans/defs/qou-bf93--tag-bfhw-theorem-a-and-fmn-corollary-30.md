---
# qou-bf93
$schema: bean/1.0.0
title: 'Link two proved citations: Bryson-Freedman-He-Wang Theorem A and Feray-Meliot-Nikeghbali Corollary 30'
status: completed
type: task
priority: normal
tags:
    - lean
    - cited-result
    - stabilization
created_at: 2026-12-24T04:40:00Z
updated_at: 2026-12-24T07:40:18Z
parent: qou-sfms
---

Claimed by the thread "Prove cited quantum-group results in Lean" (lane R5-N1). Claim ids `arxiv-math-9301212v1#theorem:A` and `arxiv-1705.10485v2#corollary:30`. Both are proved on main but no theorem names the claim, so the audit counts them as open.

## Done when

- [x] One theorem that states Theorem A in full, tagged
- [x] `fmnCorollary30` compared with the source and tagged
- [x] No sorry, standard axioms only, ratchets clean, merged

## Closed

Merged in https://github.com/litlfred/qou/pull/18714 (head 8f827b858d, 2026-12-24 07:35Z). On main a63cb6210b the Lean files of the pull request are the same blobs as at that head, where they compiled with the axioms propext, Classical.choice, Quot.sound only. `cited-result-audit.py` on that main gives the rung "proved" for each claim:

- `arxiv-math-9301212v1#theorem:A`: `bryson_freedman_he_wang_theorem_A`, `QOU/Transcendental/MathlibExt/MobiusEnergy/TheoremA.lean`
- `arxiv-1705.10485v2#corollary:30`: `fmnCorollary30`, `QOU/Transcendental/Observations/QCltFMN/Corollary30.lean`
