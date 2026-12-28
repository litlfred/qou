---
# qou-rbvr
$schema: bean/1.0.0
title: "Retire the false conjecture that the Markov trace is a sum of hyperbolic volumes"
status: in-progress
type: task
priority: normal
tags:
    - exposition
    - stabilization
created_at: 2026-12-28T01:15:00Z
updated_at: 2026-12-28T01:15:00Z
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue #21113. Owner, decision card, 2026-12-28 01:09Z: "Retire it".

conj:reeb-bundle-complement-equals-volume is false for the trivial braid (sum 0, normalised trace 1), the unknot and the Hopf link. The page and its Lean file are in fsh-guts, `retired-blocks/brings-surface/2026-12-28/`.

## Done when
- [x] Page and Lean file in the bin; three remarks and the packing-density remark have a new anchor; no page links to the conjecture. Head 267cdc69c50e2ded13993011fe387bfdaad3ab9e (stacked on qou-gvfx, #21101).
- [ ] Second reading (signed 2026-12-28, on one clause); merged after #21101.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at 267cdc69c5. The page, its block file and its Lean file are in the bin, byte-identical to the versions before the removal. No page of the paper links to the conjecture. The anchors of the torus-knot, Borromean and packing-density remarks are right, and so are the changed sentences of the Borromean remark, the Poincaré–Lefschetz page and the Seiberg–Witten introduction.

**Clause: `hyperbolic-volume-degeneracy-prior-art`.**
- The remark now interprets `thm:borromean-complement`, but its text is about `def:vacuum-volume-scale` and does not mention the Borromean rings. Please let it interpret `def:vacuum-volume-scale` and add that label to its `uses`.
- Its last sentence, "the other factors of the mass law", still presumes that the mass is a volume times other factors. That is the retired factorisation, and the vacuum-volume-scale page says that the scale is not a mass. Proposed: "Hodgson and Masai say nothing about masses, so their result neither supports nor rules out any QOU mass assignment."

**Not part of this change, for its own owner card: `torus-knot-zero-volume-via-reeb`.** It says that the trajectory of σ₁σ₂ (and σ₂σ₁) "completes a T_{2,3} torus knot (trefoil)". The closure of σ₁σ₂ is the unknot; the trefoil is the closure of (σ₁σ₂)². The volume is 0 in both cases, so the conclusion stands, but the knot is wrong, and `thm:torus-knot-kashaev-invariants` is for T(s,t) with 1 < s < t, which leaves out the unknot.

Small: the translation catalogues (`translations/*/notation.po`, `notation.pot`) and one attestation file still have the old label. They are not text of the paper.

2026-12-28: the clause is in (anchor and use of def:vacuum-volume-scale, last sentence). Head ae2cb3fb5080be143bac245d0bd409f6aad2ede2.

**Clause settled, read at ae2cb3fb50.** The remark interprets `def:vacuum-volume-scale`, has it in `uses`, and has the new last sentence.
