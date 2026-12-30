---
# qou-elxl
$schema: bean/1.0.0
title: "Handed holonomy on isospin blocks"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-29T00:24:00Z
updated_at: 2026-12-30T00:01:49Z
parent: qou-pcit
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue: https://github.com/litlfred/qou/issues/21459

Pages: tetrahedron-mirror-invariance-remark.

## Done when
- [ ] Each page has one Lean theorem that states all of its claims.
- [ ] Second reading (signed 2026-12-29 at f2dac49ba7ae); owner card (wording changes); merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at 2f74af4a2257, `tetrahedron-mirror-invariance-remark` against `cycle_holonomy_every_item`. The theorem compiles here and uses only
`propext`, `Classical.choice`, `Quot.sound`.

Agree: the `n`-cycle has `n`-th power `q^{2c}` on every shape with `n` boxes (`n + 1` in Lean), and the mirror `q^{-2c}`; over a domain an
eigenvalue of the cycle or of its mirror is a root of unity if and only if `c = 0`; one row acts by `q^{n-1}`, so `q^2` for `(3)`; the
four triangles `123, 234, 124, 134` have cube `1` on `(2,2)`, and the four-cycle has fourth power `1`; the five content sums.
`GenericUnits` over a field is "`q` is not a root of unity". The twist is `iota^{j^2} A^{j(j+2)}` with `j = n + 1`, `q = A^2`, so
`theta_2 = q^4`.

Open:
1. Lean, item 3. The page says that every cycle holonomy, the faces included, has the property for both orientations. The mirror is
stated for the `n`-cycle but not for the four faces of the tetrahedron. Add that the four mirror triangles (each generator replaced by
its inverse) also have cube `1`. The first is `(sigma_2 sigma_1)^{-1}`, and the others are conjugates as before.
2. Page, last sentence. The general statement is on every shape, and there "for three and four strands these are the blocks of higher
isospin" is false: `(1,1,1)`, `(2,1,1)`, `(1,1,1,1)` have `c = -3, -2, -6`. They are no isospin blocks. Restrict the sentence to shapes with
at most two rows.
3. Page, first paragraph. `theta_j` is proportional to `q^{j(j+2)/2}` only with a factor that depends on the parity of `j`: it is `1` for
even `j` and `iota` for odd `j`. Say "`theta_j = q^{j(j+2)/2}` up to a fourth root of unity".

Settled at f2dac49ba7ae. Clause 1: item 3 now has the four mirror triangles, every generator replaced by its inverse, with cube `1`.
Clause 2: the last sentence is restricted to shapes with at most two rows. Clause 3: `theta_j = q^{j(j+2)/2}` up to a fourth root of
unity. The theorem compiles here on `propext`, `Classical.choice`, `Quot.sound`.
