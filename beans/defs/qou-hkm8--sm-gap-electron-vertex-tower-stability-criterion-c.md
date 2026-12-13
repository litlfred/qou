---
# qou-hkm8
title: 'SM gap: electron-vertex tower-stability criterion C2 (g = 2 stable) (N-table F12)'
status: todo
type: task
priority: normal
tags:
    - sm-closure
created_at: 2026-12-13T12:23:50Z
updated_at: 2026-12-13T12:45:00Z
parent: qou-4iop
---

## Gap
The criterion selecting the stable vertex is chosen, not derived.

## Lean class / file
PR 14046

## What would discharge it
Derive C2 or name it. Derived only with compiled, sorry-free Lean and no measured value in the proof; otherwise a named premise (N-table row) or an honest scope-(a) negative.

## Owner thread
unowned

## Source
PR 14071 F12. Epic qou-4iop, milestone qou-htfv.

## 2026-12-13 — recorded as a chosen reading (thread "Fix SM bookkeeping beans")
C2 (charge part = centre projection in H_3 of the Markov conditional expectation) is a **chosen reading, not derived**: PR #14046 (open, preregistered, exact in Q(q), n = 3,4,5, scope a) states so itself. Under C2 the (σ₀,σ₁) vertex has F2 = 0 at every n, so g = 2 is tower-stable; a vertex touching a strand outside the electron gives F2 = −q/(q²+1)³. No anomaly derivation; CODATA not used. The N-table row F12 (PR #14071, open) tracks it as "Open". Naming it as an N-row of `intro-named-choices.md` is a content change put to the owner on a card in this thread; until then this bean stays open (rule 13a: the criterion is underived).
