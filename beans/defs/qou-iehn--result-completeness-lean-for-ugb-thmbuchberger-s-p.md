---
# qou-iehn
$schema: bean/1.0.0
title: 'Result-completeness: Lean for UGB thm:buchberger (S-polynomial criterion) and Leitner prop:integration (SPL1 hypotheses)'
status: completed
type: task
priority: normal
created_at: 2026-12-12T12:13:38Z
updated_at: 2026-12-22T20:50:00Z
parent: qou-1o8n
---

Lean refs prove related statements: compositionDiamond_of_unit_lc (GS <-> NF basis) and preprint Thm 3.7 (different hypotheses). Formalise the S-polynomial remainder criterion and the SPL1 integration, or show the hypotheses equivalent. Related: QOU prop:skew-poisson-integration.

2026-12-15: `prop:integration` (`folio/leitner2005-formal-groups/commutative-approximation/integration.ts`) wired with `provedIn: { cite: "leitner2005", locator: "§6.2, Prop. 6.2.13" }` and `tracking: ["qou-iehn"]` (2026-12-11 `provedIn` Lean-formalisation rule, epic `qou-pcit`).

## 2026-12-22
Buchberger half: the forward direction is linked (`buchberger_forward`), the converse is qou-bk8c. Left here: Leitner `prop:integration` under the SPL1 hypotheses. Released.

## 2026-12-22
Leitner half claimed and proved: `prop:integration` = `DistIntegration.integration` under the SPL1 hypotheses (https://github.com/litlfred/qou/blob/55e652866a/folio/leitner2005-formal-groups/lean/Leitner2005/Thesis/DistIntegration.lean). Branch `claude/project-thread-6o5ijh` at 55e652866a, no sorry, axioms propext/Classical.choice/Quot.sound only. The math PR waits for the owner's card. Thread "Prove cited formal-group results in Lean".

2026-12-22 17:45Z: owner approved (DR-1843); PR https://github.com/litlfred/qou/pull/17436 handed to the merge steward.

2026-12-22 20:50Z: completed. PR https://github.com/litlfred/qou/pull/17436 merged as a95d5f63f3; on main the block links to `Leitner2005.Thesis.DistIntegration.integration`. The owner's approval is recorded as DR-1901 (called DR-1843 above, renumbered in the merge). The converse of Buchberger's criterion is not part of this close; it is tracked in qou-bk8c.

2026-12-22 23:00Z correction: the converse of Buchberger's criterion is not open. qou-bk8c was completed by PR 17269.
