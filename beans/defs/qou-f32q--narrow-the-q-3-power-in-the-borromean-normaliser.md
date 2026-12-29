---
# qou-f32q
title: 'F32: narrow the power q^-3 in the normaliser of the Borromean observable'
status: in-progress
type: task
priority: normal
tags:
    - named-choices
    - proton
created_at: 2026-12-29T17:39:14Z
updated_at: 2026-12-29T17:52:00Z
parent: qou-x2v3
---

**Done (by hand, with an exact computer check; not in Lean; no page changed).** With S the colour singlet, S^2 = c S and c = [3]_q!/q^3, F32 is the choice of a unit u in u S.
- If the singlet is a sum over braids lifting the six orderings, with the identity braid counted once, then q -> -q, s_i -> -s_i fixes S. So u is even in q and the power is odd. This excludes q^0 without any mass relation.
- If the weight is also a product over crossings and respects stacking, all crossings have one sign, and only q^-3 (positive) and q^3 (negative) remain.
- With x = -1/q the factor of one positive crossing on an antisymmetric pair, hbar_q = 1 + x and c = sum_w x^(2 l(w)). So if both use the same crossing, the choice between q^-3 and q^3 is the naming in N32.

**Negative.** The volume form does not choose. Set to 1 on the same word as the coform it gives q^-3 or q^3; on reversed words it gives -[3]_q!; normalised by its own duality it gives [3]. The strand's ring and its exterior dual fix only the line spanned by S.

**Still chosen.** (1) The colour weight is a sum over the six orderings, not their average (the projector of the labelled mass trace). (2) hbar_q is read from the same crossing as that sum.

**Next step.** The owner's tap on whether row F32 gets this narrowing, with a proposition and Lean. The table text is in #21562, so a row change goes there or after it.
