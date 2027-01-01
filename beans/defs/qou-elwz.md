---
# qou-elwz
$schema: bean/1.0.0
title: "Four remarks in Lean: colour-ratio branch points, Borromean trace expansion, central projections, lifting for central extensions"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-28T20:05:00Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-pcg2
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue: https://github.com/litlfred/qou/issues/21399

Pages: brings-surface/colour-ratio-branch-point, mass-endomorphism/borromean-markov-trace-closed-form-remarks, mass-endomorphism/hecke-baer-star-generic-corollary, lifting-and-descent/yekutieli-lifting-condition-cases.

## Done when
- [ ] Each page has one Lean theorem that states all of its claims.
- [ ] Second reading (signed 2026-12-28 at 484fa39c33af); owner card (wording changes); merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at 2376bba3ef, the four pages against their theorems. All four theorems compile here and use only `propext`,
`Classical.choice`, `Quot.sound`. No open clause.

`colour-ratio-branch-point`: the exact argument is right. I recomputed the sextic of `varpi^2` from the six branch points, the
positive form in `s = y^2` (the quadratic part has discriminant -50176/625) and the resultant of `f(y)` and `y^6 f(1/y)`, which is
not zero. `varpi` is not real and not of modulus 1, so the normalised squared trace is not real and the matrix is loxodromic.
`borromean-markov-trace-closed-form-remarks`: the fourth condition is needed for the argument and is right; the general clause of the
theorem has the mixed term `[h]y [h]chi`. I recomputed the expansion to `h^8`.
`hecke-baer-star-generic-corollary`: Lean has any domain's fraction ring and an anti-involution `S` given by its properties, as on
the page. `yekutieli-lifting-condition-cases`: the theorem covers the proposition on groups; the gerbe case is cited to its own page.

This text replaces a copy of the reading of qou-elwx that stood here since the bean was made; that reading was never about these pages.

The signature also holds at 484fa39c33af (head of PR 21403): no page or Lean file of this bean changed since 2376bba3ef.

Read also at 8ec04bb46897: two proof steps in `ColourRatioBranchPoint.lean` changed, no statement. The theorem compiles with them on the
standard axioms only (built at c3c80005317c, which has the same file).
