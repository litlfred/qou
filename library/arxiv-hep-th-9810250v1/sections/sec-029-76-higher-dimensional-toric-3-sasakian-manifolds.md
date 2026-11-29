---
doc_id: arxiv-hep-th-9810250v1
doc_title: "3-Sasakian Manifolds"
section_id: sec-029-76-higher-dimensional-toric-3-sasakian-manifolds
section_title: "Higher Dimensional Toric 3-Sasakian Manifolds"
section_number: 7.6
pages: 47-49
source_pdf: 9810250v1.pdf
source_sha256: 6fa5866a408150bc
toc_source: inferred
doc_brief: "3-Sasakian Manifolds — 34 sections: Front matter; Deﬁnitions and Basic Properties; Sasakian Manifolds"
---
We begin with the deﬁnition of a toric 3-Sasakian manifolds which is motivated by
the hyperk¨ahler case [Bi-D].
Definition 7.6.1: A 3-Sasakian manifold (orbifold) of dimension 4m −1 is said to be a
toric 3-Sasakian manifold (orbifold) if it admits an eﬀective action of a m-torus T m that
preserves the 3-Sasakian structure.
The importance of toric 3-Sasakian manifolds is underlined by the following recent
Delzant-type theorem of Bielawski:
Theorem 7.6.2 [Bi 3]: Let S be a toric 3-Sasakian manifold of dimension 4n −1. Then S
is isomorphic as a 3-Sasakian T n-manifold to a 3-Sasakian quotient of a sphere by a torus,
that is to a S(Ω) for some Ω.
This theorem includes the degenerate case when the quotient is a sphere or a discrete
quotient of such. The Betti numbers of a 3-Sasakian orbifold obtained by a toral quotient
of a sphere were computed by Bielawski [Bi 2] using diﬀerent techniques than the ones
employed in Section 7.5:
Theorem 7.6.3 [Bi 2]: Let Ω∈Mk,n+1(Z) be non-degenerate so that S(Ω) is a compact
3-Sasakian orbifold of dimension 4(n −k) + 3. Then we have
7.6.7
b2i =

k + i −1
k

,
i < n + 1 −k.
Furthermore, the Betti number constraints of Proposition 4.4.2(ii) can hold for S(Ω) if
and only if k = 1.
Combining Theorems 7.6.2 and 7.6.3 with Lemmas 7.3.3 and 7.3.6 which give obstruc-
tions to smoothness gives the somewhat surprising result [B-G-M 7],
Theorem 7.6.4: Let S be a toric 3-Sasakian manifold.
(i) If the dimension of S is 19 or greater, then b2(S) ≤1.
(ii) If the dimension of S is 11 or 15, then b2(S) ≤4.
(iii) If b2(S) > 4, then the dimension of S is 7.
A corollary due to Bielawski [Bi 3] is:
47
Corollary 7.6.5: Let S be a regular toric 3-Sasakian manifold. Then S is one of the
3-Sasakian homogeneous spaces S4n−1, RP4n−1 or
SU(n)
S
U(n−2)×U(1)
 .
Next we give an explicit construction of toric 3-Sasakian manifolds not eliminated by
Theorem 7.6.4. It is enough to show that A4,8 and A4,7 are not empty as the rest follow
by deletion of rows of the corresponding Ω∈A4,∗. We shall present two three parameter
families of solutions, namely
7.6.6
A1 =



1
1
1
2
1
1 + 2l
1
16
1 + 2m
−1
3
2c


,
A2 =



1
1
1
2
2
1
1 + 2l′
−1
1
16
1 + 22n
3
−1
3
2c′
−1


,
where l, l′, m, n ∈Z+, and c, c′ ∈Z.
With the aid of MAPLE symbolic manipulation program, we ﬁnd
Lemma 7.6.7 [B-G-M 7]: Let ∆= 2(31c + 6 + 19 · 2l−1 −7 · 2m−1).
(i) Ω1 = ( I4
A1 ) is admissible if and only if c̸ = 0 and is not divisible by 3, and ∆̸ = 0
and is not divisible by 7, 19 nor 31.
(ii) Ω2 = ( I4
A2 ) is admissible if and only if c and all minor determinants of A2 are non-
vanishing, and c′̸ ≡0
(mod 3), l′̸ ≡0
(mod 4), c′̸ ≡5
(mod 7), and 11, 19, 37, 71
do not divide det A = 19 · 22n −63 −148c′ −11 · 2l′, and the following conditions hold:
gcd(3, 4c′ + 2l′ + 1, 2c′ −2l′ −1) = 1
gcd(7, 22n+1 −2l′ + 1, 3 · 2l′ + 22n + 4) = 1
gcd(19, 22n −2l′+4 −15, 3 · 2l′ + 22n + 4) = 1
gcd(25, 32c′ −3 · 22n −3, 6c′ + 22n + 1) = 1.
The conditions in this proposition guarantee that the quotient spaces denoted by
S(c, l, m) and S(c′, l′, n) are smooth manifolds of dimension 11 and 15, respectively.
It is routine to verify that the three parameter inﬁnite family given by
7.6.8
c ≡14
(mod 21),
l̸ ≡1
(mod 5),
m̸ ≡α(c)
(mod 18),
where 2α(c) = 22(31c + 6)
(mod 18) satisﬁes the conditions in (i) of Lemma 7.6.3. This
gives examples in dimension 11. (Notice that as 2 is a primitive root of 19 the equa-
tion deﬁning α(c) has a unique solution
(mod 18) for each value of c.) Similarly, it is
straightforward to verify that the inﬁnite family given by
7.6.9
c′ = 2,
l′ = 1,
n ≡21
(mod 90),
satisﬁes the conditions (ii) of Lemma 7.6.7. We have arrived at:
Theorem 7.6.10 [B-G-M 7]: There exist toric 3-Sasakian manifolds S of dimensions 11 and
15 with b2(S) = 2, 3, 4. Consequently, the Betti number relations of Proposition 4.4.2 do
not hold generally. More explicitly there are compact 11-dimensional 3-Sasakian manifolds
for which b2̸ = b4, and compact 15-dimensional 3-Sasakian manifolds for which b2̸ = b6.
48
