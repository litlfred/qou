---
# qou-60sp
title: 'GAP: S5-equivariant non-abelian map pi1(Bring) -> B_n (E4 follow-up)'
status: todo
type: task
priority: normal
created_at: 2026-12-13T22:17:40Z
updated_at: 2026-12-13T22:33:11Z
---

E4 (issue #14215, PR #14219) shows every S5-equivariant map pi1(Bring) -> B_n has writhe zero on every loop: the abelianised reading fails (trivial and sign characters absent from H1 = 2*(2,1^3); Lean twisted_equivariant_eq_zero). Open: a non-abelian equivariant map, or a reason none exists. Also open: role of (H1 (x) sgn)_{S5} = Z/5 (a sign-equivariant mod-5 label survives). Equivariant AGMV sector labels exist only into lattices with the sign-twisted standard rep (A4 (x) sgn, Z^5 signed perms: rank 2). Audit: docs/audits/2026-12-13-e4-bring-theta-vertex-indexing.md. Parent: structural-gaps synthesis PR #14200.


2026-12-13 follow-up (PR #14219, audit §5): Z/5 label = signed dart count s(g)=sgn(g) mod 5 (face sums +-5). Orbifold route closed in Lean (restrict_eq_one_of_triangle: Delta(2,4,5) torsion-generated, B_n torsion-free => trivial). On corpus dart walks s is choice-dependent for 4/17 words and is not +-writhe mod 5. Still open: equivariant non-abelian maps that do not extend to Delta(2,4,5).
