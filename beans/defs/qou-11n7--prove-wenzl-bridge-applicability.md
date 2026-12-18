---
# qou-11n7
$schema: bean/1.0.0
title: 'Prove that the QOU fixes the Markov trace and it equals the Wenzl closed form (conj:wenzl-bridge-applicability-qou)'
status: todo
type: task
parent: b9cj
priority: normal
tags:
    - result-completeness
    - tracking
created_at: 2026-12-11T14:32:11Z
updated_at: 2026-12-15T16:00:00Z
---

Restated from prop:wenzl-bridge-applicability-qou under the result-completeness standing rule (1) (owner 2026-12-11). The Lean only re-applies the unique field of an assumed class MarkovTraceFamilyOneDim; SchurWeylSetup and FibreFunctorMarkovTrace have no instance. Argument: rem:wenzl-bridge-applicability-qou-argument (Schur–Weyl surjection H_n → End_H(V^⊗n), Tannaka–Krein, uniqueness of a Markov trace with given parameter, Wenzl's formula). Dependents that list it in uses: cor:lr-tensor-character-bridge, prop:hecke-branching-trace-decomposition (their text does not use it).

## Done when

Lean proof of uniqueness of the Markov trace with given parameter on H_n(R,q) (or provedIn a checked citation with a formalisation bean) together with the identification of the categorical trace through τ; then restate as a proposition.

## Fill-lean 2026-12-11 (qou PR #13690, branch claude/fill-lean-C-2026-12-11)

Partial: markov_trace_unique_wenzl (MarkovTraceInstance.lean) proves uniqueness, existence and the Ocneanu-weight formula at z_D. Open: the categorical trace through tau equals this Markov trace. Draft split block thm:markov-trace-instance in project files fill-lean-drain-beans-2026-12-11/C-draft-thm-markov-trace-instance/.

## Filed 2026-12-15

Filed under milestone b9cj (Open conjectures (formal mathematics) (a prove-or-refute item)) in the round-3 unfiled sweep (thread "Drain figure and chore backlogs").
