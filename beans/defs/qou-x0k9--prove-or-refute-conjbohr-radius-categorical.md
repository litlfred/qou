---
# qou-x0k9
$schema: bean/1.0.0
title: 'Prove or refute conj:bohr-radius-categorical'
status: completed
type: task
priority: normal
tags:
    - conjecture
    - predicted-spectra
created_at: 2026-12-07T23:46:36Z
updated_at: 2027-01-02T12:06:00Z
parent: qou-ga2i
targets:
    - 'conj:bohr-radius-categorical'
    - 'conj:bohr-model-closure'
---

Tracking bean for conj:bohr-radius-categorical (folio/quantum-observable-universe/predicted-spectra/bohr-radius-categorical.ts), added for result-completeness case (b). Done when the conjecture is proved here (narrative + Lean + agreement pass), cited as proved elsewhere (provedIn), refuted, or retired to fsh-guts with the owner's consent.

## 2026-12-21 — reduced (https://claude.ai/code/session_01Qmmkt4sgoMU66tAbhNUM3z)
The balance Φ_kin(a₀) = Φ_Coul(a₀) is `QOU.Observations.BohrModel.bohr_virial` at r₁ (Φ_kin = 2T, Φ_Coul = −V), and r₁ = a₀ under BohrScaleHypotheses (PR #14740, revived and merged with main). The kinetic hypothesis is derived in draft PR #16848 (qou-5cni). Open: the premises of conj:bohr-model-closure: the form of the balance (qou-ezhl), K = τn², the Dirac mass = m_e, κ = α_EM ħc (qou-okca).

## 2027-01-02 — PR 22809
Owner card tap 09:58Z, "Yes, all nine pages". In https://github.com/litlfred/qou/pull/22809: relabelled as a remark; the balance is cor:bohr-model-physical-scale. Close this bean when the PR merges.

PR 22809 merged 2027-01-02 12:05Z (b668d77fda). Done.
