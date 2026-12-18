---
# qou-3fxj
$schema: bean/1.0.0
title: Formalise the classical-limit identification L(A_q) = O(B_cl) and Serre-duality descent
status: todo
type: task
priority: normal
tags:
    - lean-backing
created_at: 2026-12-07T19:30:00Z
updated_at: 2026-12-14T23:38:54Z
parent: qou-rtxm
---

`thm:quantum-gap-collapse` (folio/quantum-observable-universe/stochastic-mechanics) states four degenerations under the classical limit functor $\mathcal{L}$; items 1-4 are now proved in Lean (`QOU.AlgebraicSubstrate.quantum_gap_collapse`, `braiding_monodromy_collapse`, branch `claude/lean-backing-stoch-fluid-1207`). The closing paragraph, that $\mathcal{L}(A_q)$ is the coordinate ring $\mathcal{O}(\mathcal{B}_{\mathrm{cl}})$ of the classical Bring's curve and that the self-duality $A_q \simeq \omega^\bullet_{A_q}$ descends to Serre duality, has no proof and no Lean.

## What is missing

1. A definition of $\mathcal{L}$ on the aether algebra $A_q$ (the Lean `ClassicalLimitFunctor` is an abstract monoidal functor with no object $A_q$).
2. A proof that $A_q / (q - 1) \cong \mathcal{O}(\mathcal{B}_{\mathrm{cl}})$ as Hopf algebras (or a literature citation).
3. The descent of self-duality to Serre duality (Hartshorne III.7 is the classical end).

## Done when

The identification is proved (Lean or cited), or the owner confirms the narrowed statement on the branch (the paragraph now says it is outside the theorem) and the expectation is filed as a conjecture block.
