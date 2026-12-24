---
# qou-l631
$schema: bean/1.0.0
title: 'Formalise in Lean the cited result prop:change-of-coordinates (provedIn leitner2005)'
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
parent: qou-pcit
created_at: 2026-12-15T18:00:00Z
updated_at: 2026-12-22T20:50:00Z
---

Block `prop:change-of-coordinates` (folio/leitner2005-formal-groups/commutative-approximation/change-of-coordinates.ts) is provedIn `leitner2005` (§6.3, Prop. 6.3.1, with settled Erratum E6.25). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Filed under epic qou-pcit (cross-referenced with `qou-y5ov`); the block carries `tracking: ["qou-l631", "qou-y5ov"]`.

## Done when

A ring-first Lean theorem in `Leitner2005/Thesis/` (no `sorryAx`, lean-direct exit 0 with `-DautoImplicit=false`) proves that changing geometric coordinates $y_i = \varphi_i(x_i)$ on the generating 1-parameter subgroups induces a skew-Poisson $k$-DVPS-bialgebra isomorphism $\mathrm{Dist}(H_{x_<}) \to \mathrm{Dist}(H_{y_<})$, and `prop:change-of-coordinates` points its `lean.ref` at it with a passing `proof-narrative-lean-equiv` attestation.

## 2026-12-22
Proved: `change_of_coordinates` (https://github.com/litlfred/qou/blob/55e652866a/folio/leitner2005-formal-groups/lean/Leitner2005/Thesis/DistMorphism.lean). Branch `claude/project-thread-6o5ijh` at 55e652866a, no sorry, axioms propext/Classical.choice/Quot.sound only. The math PR waits for the owner's card. Thread "Prove cited formal-group results in Lean".

2026-12-22 17:45Z: owner approved (DR-1843); PR https://github.com/litlfred/qou/pull/17436 handed to the merge steward.

2026-12-22 20:50Z: completed. PR https://github.com/litlfred/qou/pull/17436 merged as a95d5f63f3; on main the block links to `Leitner2005.Thesis.DistMorphism.change_of_coordinates`. The owner's approval is recorded as DR-1901 (called DR-1843 above, renumbered in the merge).
