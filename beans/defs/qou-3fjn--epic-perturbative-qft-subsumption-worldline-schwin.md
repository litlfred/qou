---
# qou-3fjn
$schema: bean/1.0.0
title: 'EPIC: math-only cores of the perturbative-QFT dictionary (no virtual quanta, no empirical pins)'
status: completed
type: epic
priority: critical
created_at: 2026-11-19T16:48:44Z
updated_at: 2026-12-07T13:33:55Z
parent: qou-0uga
---

Master epic proving why continuum Feynman perturbation theory arises as the IR effective limit (Q^2 << E_Pl^2, u = m^2 T_min ~ 10^-45) of QOU's ribbon-braid worldlines, and reproducing momentum-dependent QFT observables ((g-2)_e, LHC alpha_s(Q^2), unpolarized & polarized DIS) with zero fitting.

## 2026-11-21 — physics-scope re-check on main 2ae54ab40 (bean-drain sibling, issue #8810)

All seven task children name Lean/probe files absent from main and every branch (see each child). Disposition on an owner card. Audit: `docs/audits/2026-11-21-physics-claim-scope-recheck.md` on branch `claude/physics-scope-audit-2026-11-21` (4df574c79).

## 2026-11-21 — superseded-premise check (owner instruction 2026-11-21, physics-scope sibling)

Superseded basis found: Feynman perturbation theory relies on virtual quanta, excluded by the 2026-11-21 ruling (no virtual photons), and the title's targets are CODATA/PDG comparisons. Do not work this bean on that basis; disposition on the owner card (re-scope to math-only / scrap / leave).

## 2026-11-21 — RE-SCOPED to math only (owner card "Re-scope to math only", 12:09Z; issue #8810)

Previous title: 'EPIC: Perturbative QFT Subsumption & Worldline-Schwinger-Feynman Functor ((g-2)_e, alpha_s(Q^2), DIS, Cutkosky Unitarity)'

Owner chose re-scope. Scope now: pure-mathematics statements that a Feynman/QFT reading uses, stated over generic rings where possible. Out of scope: any comparison with CODATA/PDG/LHC/DIS data inside a formal statement; any construction that needs virtual quanta (owner ruling 2026-11-21: no virtual photons); transcribing other people's loop coefficients. Each child carries its math target below. The QOU-specific step (that the framework produces a given structure) is stated as a conjecture, not assumed.

## 2026-11-22 — wave-2 applicability review (thread "Build ribbon categories and QFT math cores")

**Verdict: APPLIES.** Epic re-scoped to math only on 2026-11-21; consistent with the no-virtual-quanta ruling.

Wave-2 drain: five of seven children have Lean on `claude/qft-math-cores-2026-11-22` (df504460b); txc1 not started (charge boundary), qou-bgq9 partial.

## 2026-12-07 — closed as drained (thread "Derive the Standard Model scope", qou-0uga triage)
All seven children are completed (bgq9, 7ypv, txc1, iw1d, qssg, t3zb) or scrapped (n1ks, owner card 2026-11-21). No open child remains, so the epic is 100% drained.
