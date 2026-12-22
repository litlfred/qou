---
# qou-m3ui
$schema: bean/1.0.0
title: Contact-projection form of d_q^2 on horizontal forms (Cartan identity)
status: in-progress
type: task
tags:
    - result-completeness
    - lean
created_at: 2026-12-08T00:27:17Z
updated_at: 2026-12-22T10:20:37Z
parent: qou-u3jb
---

Prove conj:categorical-dq-squared-horizontal (block categorical-dq-squared-horizontal, split from prop:categorical-dq-squared). Lean: over a commutative ring take abstract endomorphisms theta (wedge with the contact form), iota (interior product with xi), L := iota*d + d*iota, piV := theta*iota, with theta-iota normalisation; prove iota alpha = 0 -> piV (d alpha) = theta (L alpha), deduce d_q^2 alpha = 0 when iota alpha = 0 and L alpha = 0, and d_q alpha = q^-1 d alpha on such forms using L*d = d*L. Then fold the result back into prop:categorical-dq-squared or restate the conjecture as a proposition.

## 2026-12-22T09:45Z thread "Drain the exposition backlog lane"

Claimed. Plan: Lean proof, then restate the conjecture as a proved result; math PR goes to an owner card first.

## 2026-12-22T10:20Z thread "Drain the exposition backlog lane"

Proved in Lean and restated as a result in PR #17149 (issue #17141, owner card 2026-12-22 'Open one PR with all seven', DR-1162). Close when it merges.
