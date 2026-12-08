---
# qou-bivd
$schema: bean/1.0.0
title: Remark interpreting [habiro2008] at folio/quantum-observable-universe/lean/QOU/BraidKnot/Keysto…
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T23:34:57Z
updated_at: 2026-11-24T13:03:46Z
parent: qou-vva9
---

Record the paraphrase gap: the file cites determination by values at all roots of unity where the source proves determination by a Taylor expansion at any one root and by infinitely many prime-power-order roots, over complex roots rather than the real fold values the Lean interpolates. Scope-(a): the Lean theorems are unaffected — they are self-contained interpolation facts — only the cited antecedent is looser than the source.

**From the source**
- Abstract / Thm 1.1 — J_M in Zhat[q] unifies the SU(2) WRT invariants: evaluation at each root of unity zeta recovers tau_zeta(M), and tau_zeta(M) for all roots of unity is determined by the values at infinitely many roots of unity of prime power order.
  Use here: The precise rigidity statement the Keystone files gesture at; using the prime-power-order form would make the cited antecedent match the source.

Source: `library/arxiv-math-0605314v1/0605314v1.pdf` (`habiro2008`)
Relevance: **supporting** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

## 2026-11-22 — fixed in PR #9116: KeystoneHabiroInfiniteRigidity: the docstring now states Habiro rigidity correctly and says the Lean mirrors it rather than using it.

Session: https://claude.ai/code/session_01Qmmkt5c8TSSh1GGk4PoPDu



## 2026-11-24 — Tranche 3 origin/main reconciliation

Verified on origin/main (acb646cc6fe): KeystoneHabiroInfiniteRigidity docstring updated to state Habiro rigidity accurately in merged PR #9116 (910439abbeb / 3885f1e31ec).
