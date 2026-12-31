---
# qou-tr27
$schema: bean/1.0.0
title: 'Prove the beta-decay matrix element is the generator-volume ratio (conj:trace-ratio-observable)'
status: completed
type: task
parent: b9cj
priority: normal
tags:
    - result-completeness
    - tracking
created_at: 2026-12-14T14:10:00Z
updated_at: 2026-12-31T23:41:51Z
targets:
    - 'prop:trace-ratio-observable'
---

Restated from prop:trace-ratio-observable (owner card 2026-12-14, "PR: both"; result-completeness standing rule 2026-12-11): the statement was a modelling postulate, |M_q|^2 proportional to the product over i <= p of |V_i^par / V_i^dau|^2, with no derivation from the beta-decay vertex. The exact cancellation of the factors i > p is kept as rem:trace-ratio-observable-argument (Lean trace_ratio_observable_of_local). Dependent: hadron-half-life-proof item 3.

## Done when

A derivation of |M_q|^2 from the beta-decay vertex (narrative plus Lean, no measured values) or a checked citation with a Lean-formalisation bean; otherwise a refutation and retirement with the owner's consent.

## Filed 2026-12-15

Filed under milestone b9cj (Open conjectures (formal mathematics) (a prove-or-refute item)) in the round-3 unfiled sweep (thread "Drain figure and chore backlogs").


## 2026-12-22 — re-measured (drain round 4, lane B2, https://claude.ai/code/session_01Qmmkt8B5tfg6onU4LmB8aA)
Re-measured on main: the block is now prop:trace-ratio-observable (with prf:trace-ratio-observable), lean.ref QOU.Archimedean.trace_ratio_observable_of_local, validation not_checked; its 2026-11-29 caveat says the proportionality to |M_q|^2 is not formalised. So the main claim this bean asks for is still unproved, though the block is labelled a proposition (a result-completeness question). Stays open.

## 2026-12-31 — b9cj closure sweep (qou-sw31, https://claude.ai/code/session_01EucfRpmx5vQ5s5BZrP4uTV)

2026-12-31 (b9cj sweep qou-sw31, https://claude.ai/code/session_01EucfRpmx5vQ5s5BZrP4uTV): docs/audits/hydrogen-spectral-algebra/2026-12-23-nucleon-bond-and-deuteron.md §4 (merged via #13449, 1f7a0ac670c) relays from the thread 'Derive the beta decay inputs' that the generator-volume ratio is REFUTED as the 3H->3He matrix element for every q>1; the cancellation part stands. Those Lean files were not re-checked in that audit, and not by me. Per Done-when, retiring needs the owner's consent, so this stays todo. Next: an owner card to retire prop:trace-ratio-observable's |M_q|^2 reading, citing that refutation's Lean file.

## 2026-12-31 — b9cj closure sweep (qou-sw31, https://claude.ai/code/session_01EucfRpmx5vQ5s5BZrP4uTV)

2026-12-31 verified (https://claude.ai/code/session_01EucfRpmx5vQ5s5BZrP4uTV): QOU/Nuclear/VolumeRatioReciprocity.lean on main, lean-direct exit 0, axioms propext/Classical.choice/Quot.sound only. Scope: triton_grouped_ne/triton_chain_ne assume the postulate in both directions with one kappa (reciprocity + the free neutron fixing kappa'=kappa), so they refute the symmetric |M|^2 = kappa*(ratio)^2 reading (scope a). The forward-only route same_strength_ne is general and not instantiated for 3H->3He. Retirement question sent to the coordinator for an owner card.

## 2026-12-31 — b9cj closure sweep (qou-sw31, https://claude.ai/code/session_01EucfRpmx5vQ5s5BZrP4uTV)

2026-12-31 CLOSED by owner card (relayed by swarm manager #2), verbatim: "Close β-decay item" ("Closes the work item on reading a volume ratio as the decay strength: refuted in Lean for strengths that are equal in both directions. No page changes."). Scope (a): the squared volume ratio is refuted as a matrix element that is the same for a decay and its reverse, for 3H<->3He at every q>1. Lean: QOU/Nuclear/VolumeRatioReciprocity.lean, theorems triton_grouped_ne and triton_chain_ne (via postulate_false, reciprocity, constants_eq); lean-direct exit 0, standard axioms only. Merged via litlfred/qou#13449 (1f7a0ac670c). No page changes: prop:trace-ratio-observable states only the cancellation, and the half-life proof treats |M_q|^2 as an input.
