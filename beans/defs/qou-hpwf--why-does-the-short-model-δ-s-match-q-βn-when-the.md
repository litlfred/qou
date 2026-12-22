---
# qou-hpwf
title: Why does the short-model Δ_S match Q_β(n) when the 11-crossing production Δ misses by 21.5%?
status: todo
type: task
priority: high
created_at: 2026-12-22T09:59:33Z
updated_at: 2026-12-22T09:59:33Z
parent: qou-5vkl
blocking:
    - qou-bg3w
---

## Why

Owner card 2026-12-22 09:59Z ("Restate the Q_β block on the 11-crossing Δ, accepting a 21.5% miss?"), option verbatim *"Hold, investigate first"*. No content change to `qbeta-counit-closed-form` until this is settled.

## The question

At the substrate q (h ≈ 0.20906), ε(Δ)·𝔈₀ with 𝔈₀ = m_e/(q(q−1)) gives:

- short 1-/2-crossing model Δ_S (the block today): ε = h²/2 − h, 0.78365 MeV
- retired 9-crossing word (no gluon): 0.78818 MeV
- 11-crossing production word (`build_nucleon_nf`, ruling 2026-12-22): ε = h(2h⁷+2h⁶+5h⁵+4h⁴+2h³+h²−2h−4)/4, 0.95089 MeV

Why does the short model land at 0.17% of Q_β(n) when the production word, which the owner chose as Δ, does not? Candidate readings to test (literature first, preregister each probe):

1. Δ_S is the leading term of the production Δ in some filtration (crossing count, h-adic order, or a projection onto a subalgebra); the gluon and Borromean parts cancel in the right functional.
2. ε (coordinate sum) is the wrong functional for the long word; a functional that kills the gluon σ₀² contribution recovers Δ_S's value.
3. The match is a coincidence of the short model (no derivation selects it).

Measured Q_β stays in comparison remarks only, never in a proof.

## Done when

A probe or proof shows which reading holds, and a card brings the owner the restatement choice again with that answer.
