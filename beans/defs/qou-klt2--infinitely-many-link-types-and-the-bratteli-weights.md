---
# qou-klt2
$schema: bean/1.0.0
title: Prove the link-type count and the Markov weights instead of citing them (#17965)
status: completed
type: task
priority: normal
parent: qou-59vq
created_at: 2026-12-23T04:45:00Z
updated_at: 2026-12-23T08:55:00Z
---

Issue #17965, branch `claude/summands-and-link-types`, on top of `claude/weyl-module-dimension` (qou-wmd8).

`prop:knot-particle-correspondence`: closures of braids on n >= 2 strands have infinitely many link types (`infinite_closureTypes`), and every two-row block has a unit weight in the Jones polynomial. `prop:wedderburn-bratteli-recursion`: stated for the weights of the Markov trace itself (`markov_weights_bratteli`).

## Left over

- `prop:wedderburn-as-noncomm-fourier`: the statement is not precise, `lean.ref` is about an arbitrary trace on a product of matrix algebras, and Step 5 of the proof says more about the mass formula than `thm:wedderburn-mass-formula` does.
- `prop:pieri-photon-shift`: `lean.ref` covers only the first sentence of case 2, over the reals.

## Done when

The pull request is merged (needs the owner's card).

Merged in PR #18064 (8c1b1f821e), 2026-12-23.
