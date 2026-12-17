---
# qou-7srp
$schema: bean/1.0.0
title: 'Remark interpreting MonodromyHitchinY.pdf at qou:QOU.MassDerivation.quantum_planck_approx'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T23:35:35Z
updated_at: 2026-11-24T13:03:45Z
parent: qou-aqfj
---

witten1988 is cited at QOU/MassDerivation.lean:170 and QOU/Calculations.lean:142 on lemmas quantum_planck_approx and h_q_value_in_unit_interval, labelled '- Quantum Planck derivation'. Those lemmas are arithmetic facts about the literal hbar_q = 1 - 1/q at q = 1.1097, closed by norm_num; Witten's TQFT paper contains no hbar_q and derives nothing about it. The citation is decorative at those two sites (it is load-bearing at the genuine TQFT/Chern-Simons sites: models-of-qous/categorical-action-vs-chern-simons.md, quantum-observable-universes/reeb-su2.lean, categorical-reeb*.lean, Glossary.lean). Record the split and drop or re-source the two Quantum-Planck sites.

Source: `library/monodromyhitchiny/MonodromyHitchinY.pdf` — no `references.ts` entry yet
Relevance: **tangential** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

STALE LINE 2026-08-21 (bean qou-kqbk, PR #5384). The body above says 'no `references.ts` entry yet'. There is one:

  library/monodromyhitchiny/  ->  [laszlo-pauly-sorger]
  On the monodromy of the Hitchin connection

The library registration backlog is drained to zero. NOT closing this bean — the entry existing is necessary for the task in the title and not sufficient. Use [laszlo-pauly-sorger] as the citation key when you do it.

## 2026-11-22 — fixed in PR #9116: MassDerivation and Calculations: witten1988 removed; ħ_q = 1 − 1/q is attributed to [leitner2026] as the framework definition.

Session: https://claude.ai/code/session_01Qmmkt5c8TSSh1GGk4PoPDu



## 2026-11-24 — Tranche 3 origin/main reconciliation

Verified on origin/main (acb646cc6fe): decorative witten1988 removed from MassDerivation and Calculations; hbar_q = 1 - 1/q attributed to [leitner2026] in merged PR #9116 (3261766cc51 / 3885f1e31ec).
