---
# qou-jtei
$schema: bean/1.0.0
title: 'Lean: Jacobian-rank smoothness of Bring''s complete intersection p1=p2=p3=0 in P^4 (2,3,5 invertible)'
status: completed
type: task
priority: normal
created_at: 2026-12-03T13:02:43Z
updated_at: 2026-12-03T13:29:05Z
---

From the 2026-12-03 review (thread 'Vet nine-gap closure proposals'). NOT the corpus gap G2 (degree selection, qou-khmu); the external doc mislabelled it.

Statement: over a commutative ring with 2,3,5 units, a point of V(sum x_i, sum x_i^2, sum x_i^3) at which all 3x3 minors of the Jacobian vanish is 0. The minors are 6*(x_j-x_i)(x_k-x_i)(x_k-x_j), so vanishing forces at most two distinct coordinate values; with k copies of a and 5-k of b, the first two equations give 5k a^2/(5-k)=0, so a=b=0.
Correction to the external doc: its case list '(a,a,b,b,c)' and its certificate '30(a-b)^6' are wrong; the right case is 'at most two distinct values'.
Scope note: this gives the polynomial Jacobian criterion only. The arithmetic genus 4 (Hilbert polynomial 6d-3 from the degree 1,2,3 Koszul complex) is a separate, heavier step, and identifying it with the topological genus needs sheaf cohomology that Mathlib does not have.

Recorded in PR #10893 (audit + exact checks, 2026-12-03).

2026-12-03: proved in Lean, PR #10912 (lean-direct exit 0, no sorry). Complete on merge.

Merged in PR #10912 (2026-12-03).
