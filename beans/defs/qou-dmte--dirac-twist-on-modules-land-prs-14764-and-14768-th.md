---
# qou-dmte
$schema: bean/1.0.0
title: 'Dirac twist on modules: land PRs 14764 and 14768, then give CategoricalConnection a real Leibniz constraint'
status: completed
type: task
priority: normal
created_at: 2026-12-22T09:19:22Z
updated_at: 2026-12-26T10:40:00Z
parent: qou-rtxm
---

Owner card 2026-12-15 'Definition, then the sites' (issue #14763). Claimed by thread 'Audit where the Dirac twist was dropped' (session_01Qmmkt93sMCTGjAzvygGgfR), 2026-12-22. Steps: (1) merge main into #14764 and #14768, KG check, hand heads to merge steward; (2) cite prop:dirac-square-spin-factor (merged #14740) from the Lichnerowicz scope note; (3) QOU.CategoricalConnection.leibniz_rhs is a free field (vacuous Leibniz): restate via MathlibExt.ModuleConnection.IsDerivation or record why not. ETA 2026-12-22 12:00Z; if not updated by 2026-12-22 18:00Z, the claim has failed.



## 2026-12-22 status
- PR 14764 head c55c3217611b and PR 14768 head 775ddeb19668: merged with main, KG PASS, Lean ok, marked ready, handed to the merge steward (14764 first).
- Old `QOU.Core.GaugeTheory.CategoricalConnection`: not restated in these PRs. Its category carries no preadditive structure, so `MathlibExt.ModuleConnection.IsDerivation` (which needs a sum) does not apply without adding `[Preadditive C] [MonoidalPreadditive C]` to every user; and its one instance (`LiftingDescent/ChenMultiplicativeIntegralBridge.lean:1585`) would then owe a real Leibniz proof. Left as the remaining item of this bean, to do after both PRs merge, so it does not stack a third change on the queue.

## 2026-12-25 status
- Step 3 taken over by thread "Derive the Dirac operator follow-ups" (the Dec 22 claim lapsed). Owner card 2026-12-25 "Yes, open a draft PR". Plan: keep the structure as it is (its 12 users have no preadditive structure); add `CategoricalConnection.IsLeibniz` (leibniz_rhs is the sum d(a)·b + a·d(b)) under [Preadditive C] [MonoidalPreadditive C], prove it equivalent to `MathlibExt.ModuleConnection.IsDerivation`, and prove it for `matConnection` (ChenMultiplicativeIntegralBridge).
- 2026-12-25 ~17:30Z: step 3 done in PR #19381, marked ready for review and handed to Anti-gravity. It adds `QOU/Core/CategoricalConnectionLeibniz.lean` (leibnizSum; IsLeibniz ⇔ ModuleConnection.IsDerivation; LeibnizConnection) and `matConnection_isLeibniz` in ChenMultiplicativeIntegralBridge, and repoints the lean.ref of def:categorical-connection to QOU.LeibnizConnection. Strangler clean, KG PASS, independent review warn (minor). Close this bean when #19381 merges. Follow-ups, out of scope: Ω¹ is a free field rather than Ω¹(A); the curvature F = ∇² has no Lean.

## 2026-12-26 closed
- #19381 merged (Dec 25). The two out-of-scope follow-ups are also done: #19425/#19459 tie the curvature to any first-order calculus (FirstOrderCalculus.ofFree, LeibnizConnection.toFirstOrderCalculus, curvature_linear), and #19622/#19624 give the maximal-prolongation Ω² with curvature left A-linear (noncommutative) and the Kähler case. #19625: WZ calculus at q²=−1 keeps du∧du. Narrative: #19736 (owner card 2026-12-26).
