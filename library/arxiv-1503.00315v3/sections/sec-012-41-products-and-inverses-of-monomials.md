---
doc_id: arxiv-1503.00315v3
doc_title: "SURREAL NUMBERS, DERIVATIONS AND TRANSSERIES"
section_id: sec-012-41-products-and-inverses-of-monomials
section_title: "Products and inverses of monomials"
section_number: 4.1
pages: 19-21
source_pdf: 1503.00315v3.pdf
source_sha256: d0593b1df8e4ffd3
toc_source: outline
doc_brief: "SURREAL NUMBERS, DERIVATIONS AND TRANSSERIES — Several authors have conjectured that Conway’s ﬁeld of surreal numbers, equipped with the exponential function of Kruskal and Gonshor, can be described"
---
4.1. Products and inverses of monomials. We ﬁrst establish a few formulas for
products and inverses of monomials in the case we are working with representations
of a special type.
Deﬁnition 4.13. Let x = A | B with x > 0. We say that A | B is a monomial
representation if for all y ∈No and k ∈N∗, we have A < y < B if and only if
A < ky < B. Equivalently, A | B is a monomial representation if
(1) for every a ∈A there is a′ ∈A such that 2a ≤a′;
(2) for every b ∈B there is b′ ∈B such that b′ ≤1
2b.
As the name suggests, monomial representations deﬁne monomials.
Proposition 4.14. If x ∈No>0 admits a monomial representation, then x ∈M.
Proof. Suppose that x = A | B is a monomial representation of x. Clearly, A <
y < B for every positive number y such that y ≍x, and in particular, A < m < B
for the unique monomial m ∈M such that m ≍x. Since a monomial is the simplest
positive element of its archimedean class, we have m ≤s x. But x ≤s m holds as well,
since x is the simplest number such that A < x < B, and therefore x = m ∈M.
□
Conversely, all monomials admit monomial representations. In fact, we shall
prove that all simple representations of monomials are monomial.
Lemma 4.15. Let m, n ∈M with m <s n.
(1) If m < n, then km <s n for all k ∈N.
(2) If m > n, then
1
2k m <s n for all k ∈N.
Proof. (1) Let m < n be given. We wish to prove that km <s n. We recall that
k = {0, 1, . . ., k −1} | ∅. By deﬁnition of product, we have km = A | B with
A
=
{k′m + km′ −k′m′} ,
B
=
{k′m + km′′ −k′m′′} ,
where k′ ranges in {0, 1, . . ., k −1}.
By Remark 2.1, it suﬃces to check that A < n < B. We can easily verify that
k′m + km′ −k′m′ = k′m + (k −k′)m′ < km < n,
and therefore A < n. Moreover,
k′m + km′′ −k′m′′ = k′m + (k −k′)m′′ ≥m′′.
But m′′ > m and m′′ <s m <s n, hence by Proposition 2.3 m′′ > n. Therefore,
A < n < B, hence km <s n, as desired.
(2) Let m > n be given. We recall that
1
2k = {0} |
n
1
2k′
o
for k′ = 0, 1, . . ., k −1,
hence
1
2k m = A | B with
A
=
 1
2k m′,
1
2k′ m + 1
2k m′′ −1
2k′ m′′

,
B
=
 1
2k m′′,
1
2k′ m + 1
2k m′ −1
2k′ m′

.
Again, it suﬃces to verify that A < n < B. We compare each expression in the
above brackets with n.
• We have m′ <s m <s n and m′ < m. By Proposition 2.3 it follows that
m′ < n and a fortiori
1
2k m′ < n.
20
ALESSANDRO BERARDUCCI AND VINCENZO MANTOVA
• If k > 0, the expression
1
2k′ m + 1
2k m′′ −
1
2k′ m′′ is negative (so in particular
< n) because m ≺m′′ and k′ < k. If k = 0, the expression can be dropped
since k′ ranges in the empty set.
• Since m′′ <s m <s n and m′′ > m, we obtain n < m′′ by Proposition
2.3. Moreover, since m′′ <s n and n is the simplest positive number in its
archimedean class, m′′ must belong to a diﬀerent archimedean class, and
therefore n ≺m′′. It follows that n <
1
2k m′′, as desired.
• If k > 0, then
1
2k′ m +
1
2k m′ −
1
2k′ m′ ≥
1
2k m > n. If k = 0, the expression
can be dropped since k′ ranges in the empty set.
We have thus proved that A < n < B, whence
1
2k m <s n, as desired.
□
Corollary 4.16. Let x <s m ≤s z, with m ∈M. Then x ≺m if and only if x ≺z.
Proof. By Proposition 2.3, x < m if and only if x < z. Excluding the trivial cases,
we may assume that x̸ = 0. Moreover, recall that since m > 0 and x <s m we have
x > 0, and since m is the simplest number in its archimedean class we have x̸ ≍m.
Let n be the unique monomial such that n ≍x; since x > 0 we have n ≤s x and
therefore n <s m. We apply Lemma 4.15 to m and n, distinguishing two cases.
If x ≺m we have n ≺m, and in particular n < m. Let k be any integer such that
kn > x. By Lemma 4.15(1), we have kn <s m. From kn <s m ≤s z and kn < m,
we obtain kn < z by Proposition 2.3. Since x < kn < z and k is arbitrarily large,
we conclude that x ≺z, as desired.
If x ≻m we proceed similarly, applying Lemma 4.15(2) to m and
1
2k n.
□
Corollary 4.17. The representation ωx = {0, kωx′} |
n
1
2k ωx′′o
of Deﬁnition 2.15
is simple.
Proof. By Remark 2.16, ωx′, ωx′′ <s ωx, hence by Lemma 4.15 kωx′, 1
2k ωx′′ <s ωx
for every k ∈N. Therefore, by Proposition 2.3 the representation is simple.
□
Proposition 4.18. For all x ∈M, any simple representation of x is a monomial
representation.
Proof. Suppose that x ∈M and let y ∈No be such that x = ωy. The repre-
sentation of ωy given by Deﬁnition 2.15 is clearly monomial, and it is also simple
by Corollary 4.17. Since all simple representations A | B deﬁne the same convex
class (A; B) = {z ∈No : A < z < B}, all simple representations are monomial, as
desired.
□
Thanks to the above observation, we can ﬁnd simpliﬁed formulas for the product
of two monomials and for the inverse of a monomial.
Proposition 4.19. Let m, n ∈M. If m = {m′} | {m′′} and n = {n′} | {n′′} are two
monomial representations, then mn = {m′n + mn′} | {mn′′, m′′n}.
Proof. Since m, n > 0, we may discard the expressions m′, n′ that are strictly less
than 0 from the representations of m and n. Since the representations are monomial,
we then obtain m′ ≺m, m ≺m′′, n′ ≺n, n ≺n′′. It follows immediately that
{m′n + mn′} < mn < {mn′′, m′′n}.
Let now y ∈No be a number such that
{m′n + mn′} < y < {mn′′, m′′n}. We need to prove that mn ≤s y.
SURREAL NUMBERS, DERIVATIONS AND TRANSSERIES
21
By deﬁnition of product, we have mn = A | B with
A
=
{m′n + mn′ −m′n′, m′′n + mn′′ −m′′n′′} ,
B
=
{m′n + mn′′ −m′n′′, m′′n + mn′ −m′′n′} .
By Proposition 2.3, it suﬃces to show that A < y < B. The inequality A < y follows
immediately from the assumption {m′n + mn′} < y, as the ﬁrst expression in A is
smaller than m′n+mn′ and the second one is negative. For y < B, observe that, since
the given representations of n, m are monomial, the assumption y < {mn′′, m′′n}
implies y <
 1
kmn′′, 1
km′′n
	
for any positive k ∈N. The inequality y < B then
follows easily from the fact that each element of B is dominated by an expression
of the form mn′′ or m′′n.
□
Proposition 4.20. If m = {m′} | {m′′} is a monomial representation, then
m−1 =
n
0, (m′′)−1o
|
n
(m′)−1o
where (m′)−1 is only taken when m′ > 0.
Proof. Let
n :=
n
0, (m′′)−1o
|
n
(m′)−1o
,
where (m′)−1 is only taken when m′ > 0. We need to prove that mn = 1. We
observe that the above representation of n is monomial, and therefore n ∈M by
Proposition 4.18. By Proposition 4.19, mn = A | B where
A
=
n
m′n, m′n + m (m′′)
−1o
B
=
n
m (m′)−1 , m′′n
o
,
and (m′)−1 is only taken when m′ > 0. Using (m′′)−1 < n < (m′)−1, it is easy to
verify that A < 1 < B. Since A contains at least one non-negative number of the
form m′n, it follows that 1 = A | B = mn, as desired.
□
Corollary 4.21. If m, n ∈M and m ≤s n, then m−1 ≤s n−1.
Proof. Take a simple monomial representation m = {m′} | {m′′}, which exists by
Proposition 4.18. Since m ≤s n we have {m′} < n < {m′′}. This immediately
implies that
n
0, (m′′)−1o
< n−1 <
n
(m′)−1o
when m′ > 0, and therefore m−1 ≤s n−1 by Proposition 4.20.
□
