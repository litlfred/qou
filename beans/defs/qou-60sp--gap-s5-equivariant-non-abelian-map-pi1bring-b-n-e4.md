---
# qou-60sp
$schema: bean/1.0.0
title: 'GAP: S5-equivariant non-abelian map pi1(Bring) -> B_n (E4 follow-up)'
status: completed
type: task
parent: b9cj
priority: normal
created_at: 2026-12-13T22:17:40Z
updated_at: 2027-01-02T16:54:09Z
---

E4 (issue #14215, PR #14219) shows every S5-equivariant map pi1(Bring) -> B_n has writhe zero on every loop: the abelianised reading fails (trivial and sign characters absent from H1 = 2*(2,1^3); Lean twisted_equivariant_eq_zero). Open: a non-abelian equivariant map, or a reason none exists. Also open: role of (H1 (x) sgn)_{S5} = Z/5 (a sign-equivariant mod-5 label survives). Equivariant AGMV sector labels exist only into lattices with the sign-twisted standard rep (A4 (x) sgn, Z^5 signed perms: rank 2). Audit: docs/audits/2026-12-13-e4-bring-theta-vertex-indexing.md. Parent: structural-gaps synthesis PR #14200.


2026-12-13 follow-up (PR #14219, audit §5): Z/5 label = signed dart count s(g)=sgn(g) mod 5 (face sums +-5). Orbifold route closed in Lean (restrict_eq_one_of_triangle: Delta(2,4,5) torsion-generated, B_n torsion-free => trivial). On corpus dart walks s is choice-dependent for 4/17 words and is not +-writhe mod 5. Still open: equivariant non-abelian maps that do not extend to Delta(2,4,5).

2026-12-13 addendum 2 (PR 14219, a674b77f5): with periodic-braid theorem (math/0609616 Thm 4), no A5-equivariant pi1(X)->B_n with image centraliser Z(B_n) when 5 does not divide n(n-1); every A5-equivariant map into B_3 is trivial (T8 computed, T9 Lean sorry-free). Still open: n=4 reducible image (abelian rank up to 5, A5 in GL(4,Z) possible); n=5,6 (order-5 periodic braids exist). Stays todo.

2026-12-13 addendum 3 (PR 14219, 0ec9fc212): exponent sum mod n(n-1) detects all torsion in B_n/Z (periodic-braid thm, cited); Ab Delta(2,5,5)=Z/5 kills x; so no A5-equivariant pi1(X)->B_n with image centraliser Z(B_n) for ANY n>=3 (n=5,6 included; Lean sorry-free range_le_zpowers_of_triangle_255). Still open: reducible images (centraliser > centre), n>=4. Stays todo.

2026-12-14 addendum 4 (PR 14219, ba716d966): abelian equivariant images vanish for n<=5 (cd(B_n)=n-1, G meets centre trivially, H1|A5=2V4); non-abelian image => no pA in centraliser. Corrected section 6 ('rank up to 5' wrong; bound n-1). Open: non-abelian G with periodic/reducible C(G), n>=4 (n=4: only p~delta^2, C(p)=B_2(D*); obstacle b_delta need not centralise p); abelian n>=6 (BLM route sketched). Stays todo.

## 2026-12-14 — reducible/periodic centralisers, n ≥ 5 (thread cmsg_011bkBLBMGfXd4kzKFRJBWKuSdEsVMhgxHqMWcWZpDTibB)
- Scope (b): every A5-equivariant f: π1(Bring) → B_n is trivial for n ≤ 9 (any image), by induction on the canonical reduction system (Ivanov), the exponent sum on periodic braids, and Δ(2,5,5) having no nontrivial map to a group of order prime to 5.
- n ≥ 10: nontrivial abelian example (5 tubes of 2 strands), checked exactly on B_10. Non-abelian examples by induction from point stabilisers at n = 60, 90, 180.
- Open: non-abelian images for 10 ≤ n ≤ 59. Bean stays open.
- Branch claude/project-thread-t97dl7 head 78af05236; audit docs/audits/2026-12-14-e4-reducible-centralisers.md; Lean MathlibExt/EquivariantReducibleImages.lean (sorry-free); PR waits on owner card.

## Filed 2026-12-15

Filed under milestone b9cj (Open conjectures (formal mathematics) (a prove-or-refute item)) in the round-3 unfiled sweep (thread "Drain figure and chore backlogs").

## 2026-12-24: a non-abelian labelling on 30 strands
- Question for 10 <= n <= 59 answered: there is a non-abelian A5-equivariant pi1(Bring) -> B_30, hence for every n >= 30 (issue #18617, Lean QOU/BringsSurface/BringBraidLabellings, exists_nonabelian). Ten tubes of three strands, one per pair of points; the stabiliser of a pair is a torus orbifold with two cone points of order 2, sent to B_3 modulo the full twist with cone points s and g s g^-1 and handle [s,g].
- Non-trivial for every n >= 10 is proved too (exists_nontrivial).
- Still open: non-abelian for 10 <= n <= 29; the vanishing for n <= 9 rests on cited braid-group facts. Text on an owner card.

2027-01-02: See qou-7h4w: part (a) is in Lean under the same three named facts, on the same branch. Thread 'Settle the foundations and Bring conjectures'.

2027-01-02: PR #22957 is merged: prop:bring-equivariant-braid-labellings, 10 and 30 strands are exact under three named braid facts. The facts themselves stay with qou-7h4w. Thread 'Settle the foundations and Bring conjectures'.
