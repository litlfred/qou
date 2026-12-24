---
# qou-kdt6
$schema: bean/1.0.0
title: Prove knot detection in full, and replace cited steps in four Hecke-algebra proofs (#17987)
status: completed
type: task
priority: normal
parent: qou-59vq
created_at: 2026-12-23T04:26:00Z
updated_at: 2026-12-23T08:55:00Z
---

Issue #17987, branch `claude/knotted-closure-detection`, on top of `claude/fourier-and-pieri` (qou-npf5).

`prop:knot-eigenbasis-detection`: `knot_eigenbasis_detection` covers the whole statement; the closures are shown not to be the unknot by the Jones polynomial at q = 2. Cited steps replaced in the proofs of `thm:jones-markov-trace` (Temperley-Lieb dimension), `thm:hecke-radical-is-tl-kernel`, `prop:knot-factor-spectral-form` (its last claim now names the hypothesis on q), `prop:frobenius-lepton-meson-bridge`.

## Left over

- `thm:murphy-basis`: the narrative proof still cites Mathas for the Garnir relation (Lemmas 3.12, 3.13) and Lemma 3.9; the Lean proves both.
- `prop:markov-trace-recursive-reducer` and `prop:markov-trace-hecke-functional`: the existence of Ocneanu's trace for every z is cited; the Lean has `ocneanuTraceFamily` and a direct descent.

## Done when

The pull request is merged (needs the owner's card).

Merged in PR #18064 (8c1b1f821e), 2026-12-23.
