---
# qou-c8oh
$schema: bean/1.0.0
title: 'GAP: Hermitian premise for WeylBalancedFiniteQDilogScale (bar-odd release selects sinh carrier)'
status: todo
type: task
priority: normal
created_at: 2026-12-02T22:31:12Z
updated_at: 2026-12-14T23:38:48Z
parent: qou-uwyf
---

From the 2026-12-02 gap-closure map, item 1. The easy half is algebra: among s^k(s - s^-1), s = q^(1/2), only k = 0 is bar-odd, and 1 - q^-1 = q^(-1/2)(q^(1/2) - q^(-1/2)) is not. The real gap is the premise: show the 9-strand release is a bar-odd (q <-> q^-1 antisymmetric) observable. Note the class in NineStrandConditionalDischarge.lean:1448 carries its own conclusion as its only field (scale_eq), so it is a self-assuming carrier under §3b-cond item 5; restate it with the Hermitian premise as the field. Open; do not close while the premise is unproved.


## 2026-12-04 — PR #11270 (issue #11257)
Red team: WeylBalancedFiniteQDilogScale (NineStrandConditionalDischarge.lean:1472) has one field `scale_eq : Λ = 8 * Gq_sinh * me` with Gq_sinh undefined, so it constrains nothing (self-assuming, §3b-cond 5). The G_q^sinh row is the 8G row × 1.000206; the normaliser ranks 2nd of 4 bar-parity-allowed; look-elsewhere 1.0–2.3 %. Judgement: Selected, not Conditional. Owner call; bean stays open. computations/probes/np_qbeta_strangle/near_hit_redteam/.
