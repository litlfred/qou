---
# qou-cnd7
$schema: bean/1.0.0
title: "A primitive, not self-dual, three-dimensional representation of B3 has conductor seven"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T08:41:47Z
updated_at: 2026-12-27T08:41:47Z
parent: qou-5vkl
---

`prop:primitive-braid-rep-conductor-seven` cites Blichfeldt's list and the character tables of A5. Issue #20495.

Proof without them: up to a scalar the image of σ₁σ₂σ₁ is a reflection, so there are two parameters s and u. A finite image makes them algebraic integers with an invariant Hermitian form at every complex place. A product of algebraic integers whose conjugates are all smaller than one is zero, which leaves su = 1 (monomial), s³ = u³ (monomial or self-dual), or su = 2 and s³ + u³ = -5 (conductor 7).

## Done when

- Lean without `sorry`, over every field of characteristic zero, with an example that satisfies the hypotheses; page changed.
- An agent other than the author reads the statement and signs here.
- The owner's yes on a card before the PR.

Claimed by thread "Prove cited information and knot results in Lean", 2026-12-27. Lean: project files, round5/conductor-seven/.
