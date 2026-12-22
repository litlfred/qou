---
# qou-stm2
$schema: bean/1.0.0
title: 'Milestone: Coev routing — every transcendental quantity routed through a named conjecture or AdelicStep'
status: todo
type: epic
priority: high
tags:
    - coev
    - strangler
created_at: 2026-12-11T14:50:00Z
updated_at: 2026-12-22T09:31:07Z
parent: qou-stm0
---

Front of qou-stm0. Only one non-constructive axiom (Coev) is allowed, under the strangler pattern. Gate: scripts/coev-routing-audit.py --check (strict lean-qa row `coev-routing`; baseline docs/audits/coev-routing-baseline.json), built in PR #11316.

2026-12-11 on main 08df7223c55: 80 unrouted transcendental quantities in QOU/Transcendental/ (baseline 75); 0 Coev binders outside a named conjecture. Gate RED, 5 new:
- BraidKnotOctonion/TwistFillingNZ.lean::fillRoot (classical-choice)
- MassTheory/FigureEightVolumeCDT.lean::dirichletLChiMinus3Two (limit-existence)
- MassTheory/FigureEightVolumeCDT.lean::sixTail (limit-existence)
- MathlibExt/Polylog/Clausen.lean::clausenTwo (limit-existence)
- MathlibExt/Polylog/ClausenHorn.lean::zetaR (limit-existence)

Exit criteria:
1. Gate green: the 5 new quantities routed (located cut via QOU/Core/ArchimedeanStep AdelicStep, or a Bridges/ naming bridge).
2. Unrouted count reaches 0; each realised value goes through Transcendental/Realisation/CutRealisation or one Bridges/ file.
3. Coev binders outside a named conjecture stay 0.


- 2026-12-22 (bean qou-ftqw, thread "Consolidate the milestone hierarchy"): owner tapped "Merge to 7 and re-home epics" on the card "Merge the qou milestones down to seven?".  Milestone demoted to an epic under qou-stm0; children unchanged.
