---
# qou-cis9
$schema: bean/1.0.0
title: Construct the kinetic and Coulomb Markov-trace components Phi_1^kin and Phi_1^Coul as Hecke-algebraic objects
status: todo
type: task
priority: normal
created_at: 2026-12-11T20:30:00Z
updated_at: 2026-12-21T11:20:00Z
parent: qou-mfx1
targets:
    - 'conj:bohr-radius-categorical'
    - 'conj:bohr-model-closure'
---

The owner card of 2026-12-11 on conjectures with empty Lean (docs/coordination/owner-rulings.md): the Lean theorem `QOU.Archimedean.bohr_radius_categorical` returned a field of a context class with free functions Phi_kin, Phi_Coul; it is in fsh-guts at `retired-lean/empty-conjecture-lean-2026-12-11/`. The conjecture `conj:bohr-radius-categorical` stays (open-work work item qou-x0k9).

Missing objects: Phi_1^kin and Phi_1^Coul defined from the dressed atomic transfer matrix in H_n(q) (the block lists five candidate routes).

Done when: the virial balance at a_0^cat is a named Prop on these objects.

## 2026-12-21 — reduced (https://claude.ai/code/session_01Qmmkt4sgoMU66tAbhNUM3z)
The balance Φ_kin(a₀) = Φ_Coul(a₀) is `QOU.Observations.BohrModel.bohr_virial` at r₁ (Φ_kin = 2T, Φ_Coul = −V), and r₁ = a₀ under BohrScaleHypotheses (PR #14740, revived and merged with main). The kinetic hypothesis is derived in draft PR #16848 (qou-5cni). Open: the premises of conj:bohr-model-closure: the form of the balance (qou-ezhl), K = τn², the Dirac mass = m_e, κ = α_EM ħc (qou-okca).
