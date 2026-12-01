---
doc_id: arxiv-1504.00792v2
doc_title: "TheZ-invariant massive Laplacian on isoradial graphs"
section_id: sec-006-22-elliptic-functions
section_title: "Elliptic functions"
section_number: 2.2
pages: 9-12
source_pdf: arxiv-1504.00792v2.pdf
source_sha256: 349ccc47386dea85
toc_source: outline
---
This article strongly relies on Jacobi elliptic functions, which we now present. Useful formu-
las are given in Appendix A, our reference is the book of Lawden [Law89] and the one of
Abramowitz and Stegun [AS64].
9
Elliptic modulus and quarter periods. Letk∈ [0, 1], referred to as the elliptic modulus,
and let k′ =
√
1−k2 be the complementary elliptic modulus. The complete elliptic integral
of the ﬁrst kind , denoted K = K(k), and the complete elliptic integral of the second kind ,
denoted E =E(k), are deﬁned by:
K =K(k) =
∫ π/2
0
1√
1−k2 sin2τ
dτ, E =E(k) =
∫ π/2
0
√
1−k2 sin2τ dτ.
The complementary integrals are K′ =K′(k) =K(k′) and E′ =E′(k) =E(k′). They satisfy
Legendre’s identity [Law89, 3.8.29]:
EK′ +E′K−KK′ = π
2. (6)
Jacobi elliptic functions. There are twelve Jacobi elliptic functions, each of them cor-
responds to an arrow drawn from one corner of a rectangle to another, see Figure 4. The
corners of the rectangle are labeled, by convention, s, c, d and n. These points respectively
correspond to the origin 0, K on the real axis, K +iK′, and iK′ on the imaginary axis. The
numbers K and iK′ are called the quarter periods. The twelve Jacobi elliptic functions are
then pq(·|k), where each of p and q is a diﬀerent one of the letters s, c, d, n. The Jacobi
elliptic functions are then the unique doubly periodic, meromorphic functions on C, satisfying
the following properties [AS64, Chapter 16]:
• There is a simple zero at the corner p, and a simple pole at the corner q.
• The step from p to q is equal to half a period of the function pq( ·|k). The function
pq(·|k) is also periodic in the other two directions, with a period such that the distance
from p to one of the other corners is a quarter period.
• The coeﬃcient of the leading term in the expansion of pq(u|k) in ascending powers ofu
about u = 0 is 1. In other words, the leading term is u, 1/u or 1, according to whether
u = 0 is a zero, a pole or an ordinary point.
For instance, the function sc(·|k) (which is the most important Jacobi elliptic function here)
has a simple zero at 0 (with residue 1), a simple pole at K, and is doubly periodic with
periods 2K and 4iK′.
Jacobi functions pq(·|k) also satisfy anti-periodicity relations: if 2L∈{ 2K, 2iK′, 2K + 2iK′}
is not a period, then pq(· + 2L|k) =− pq(·|k), see [AS64, 16.2 and 16.8].
Degenerate elliptic functions. Elliptic functions contain as limiting cases trigonometric
functions (k = 0) and hyperbolic functions ( k = 1). For instance, sc degenerates for k = 0
into tan and for k = 1 into sinh; dn degenerates for k = 0 to 1, see [AS64, 16.6]. Note that
one of the periods goes to inﬁnity: for k = 0 we haveK =π/2 and K′ =∞, while for k = 1,
K =∞ and K′ =π/2; explaining why the limit functions are periodic in one direction only.
From now on, we suppose that the elliptic modulus k is in [0, 1).
10
•s
(0) ( K)
(iK′) ( K +iK′)
c
d n•
•
•
Figure 4: The rectangle [0 ,K ] + [0,iK′] and the four corners labeled s , c, d, n.
Integrals of squared Jacobi elliptic functions. Following [AS64, 16.25.1], we introduce
∀u∈ C, Dc(u|k) =
∫ u
0
dc2(v|k) dv. (7)
Since dc 2(·|k) has no residue at its poles, the function Dc( ·|k) is meromorphic on C. It is
related to Jacobi epsilon function [AS64, 16.26.7].
The deﬁnition of the massive Laplacian of Section 3 involves the function A( ·|k), deﬁned as
∀u∈ C, A(u|k) = 1
k′
(
Dc(u|k) +E−K
K u
)
. (8)
The function A(·|k) is periodic in the direction 2 K and quasi-periodic in 2 iK′, see (62)
and (63).
The explicit expression of the Green function of Theorem 12 involves the function H(·|k),
deﬁned from the function A(·|k) by
∀u∈ C, H (u|k) =−ik′K′
π A
(iu
2
⏐⏐⏐k′
)
. (9)
Properties and identities satisﬁed by the functions A(·|k) andH(·|k) are stated in Lemmas 44
and 45 of Appendix A.2.
One-parameter family of angles. Finally, we deﬁne a one-parameter family of angles,
depending on the elliptic modulus. For every k∈ [0, 1) and every edge e of G,
θe =θe
2K
π ∈ (0,K ), α e =αe
2K
π , β e =βe
2K
π .
Since the elliptic modulus is ﬁxed, the dependence in k is not made explicit in the notation
θe, αe, βe.
11
