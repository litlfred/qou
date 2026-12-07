---
doc_id: arxiv-1504.00792v2
doc_title: "TheZ-invariant massive Laplacian on isoradial graphs"
section_id: sec-008-31-definitions
section_title: "Definitions"
section_number: 3.1
pages: 12-14
source_pdf: arxiv-1504.00792v2.pdf
source_sha256: 349ccc47386dea85
toc_source: outline
---
Deﬁnition 3.1. Suppose that edges of the graph G are assigned positive conductances
(ρ(e))e∈E and that vertices are assigned (squared) masses (m2(x))x∈V. Then, the massive
Laplacian operator ∆m : CV→ CV is deﬁned by:
(∆mf)(x) =
∑
y∼x
ρ(xy)[f(x)−f(y)] +m2(x)f(x), (10)
=d(x)f(x)−
∑
y∼x
ρ(xy)f(y),
where d(x) = m2(x) +∑
y∼xρ(xy). The massive Laplacian operator is represented by an
inﬁnite matrix, also denoted ∆m, whose rows and columns are indexed by vertices of G, and
12
whose coeﬃcients are given by:
∀x,y∈ V, ∆m(x,y ) =



−ρ(xy) if y∼x,
d(x) if y =x,
0 otherwise .
A function f in CV is massive harmonic on G if ∆mf = 0.
We now introduce a one-parameter family of conductances and masses, indexed by the elliptic
modulus k∈ [0, 1).
Deﬁnition 3.2. To every edge e of G, assign the conductanceρ(e) =ρ(θe|k), deﬁned by:
ρ(θe|k) = sc(θe|k). (11)
To every vertexx of degree n of G, assign the mass m2(x) =m2(x|k), deﬁned by:
m2(x|k) =
n∑
j=1
[A(θj|k)−ρ(θj|k)] ⇔ d(x|k) =
n∑
j=1
A(θj|k), (12)
where d(x|k) is the diagonal term at the vertex x, and A(·|k) is given by Equation (8).
The main object studied in this paper is the corresponding k-massive Laplacian operator
denoted by ∆m(k), deﬁned by:
(∆m(k)f)(x) =
n∑
j=1
[A(θj|k)f(x)− sc(θj|k)f(xj)]. (13)
Notation. From now on, to simplify notation, we only keep the dependence in k in state-
ments and omit it in proofs, writing ∆ m, ρ(θe) = sc(θe), m2(x), d(x) =∑n
j=1 A(θj).
From Deﬁnition 3.2, it is not clear that the mass is non-negative and that the conductance
and mass are analytic at k = 0. This is proved in the next two results.
Proposition 6. For every k∈ [0, 1) and every vertex x of G, m2(x|k)> 0; it is equal to 0 if
and only if k = 0.
Proof. Returning to the deﬁnition of m2(x), see (12), it suﬃces to show that each term
A(θj)− sc(θj) is positive when k >0 and equal to 0 when k = 0, for θj∈ (0,K ). Consider
the function f(u) := A(u)− sc(u) on [0,K ]. Then f(0) = 0 by deﬁnition (8). To prove that
f(K) = 0, we observe that as u→ 0, using (51) and (60),
f(K−u) = A(K−u)− sc(K−u) =−A(u) + dc(u)− cn(u)
k′ sn(u) =O(u) + O(u2)
u +O(u3)→ 0.
13
Moreover, using formulas (57) and (64), we have
d2f(u)
du2 = d
du
(dc2(u)
k′ − K−E
k′K − dc(u) nc(u)
)
=− sn(u)
cn3(u)(k′− dn(u))2.
When k > 0, the second derivative of f is negative on (0 ,K ) implying that f is strictly
concave on (0,K ) and thus positive. When k = 0, the ﬁrst derivative of f is identically 0 so
that f is constant and equal to 0.
Lemma 7. For every edge e and every vertex x of G, the conductance ρ(θe|k) and the mass
m2(x|k) are analytic at k = 0.
Proof. We use the expansion [AS64, 16.23.9] of sc in terms of the nome q = exp(−πK′/K):
ρ(θe|k) = sc(θe
2K(k)
π |k) = π
2k′K(k) tan(θe) + 2π
k′K(k)
∞∑
n=1
(−1)n q2n
1 +q2n sin(2nθe).
Since 1/k′, K and q are analytic at 0 [AS64, 17.3.11 and 17.3.21] for K and q, respectively
we obtain the analyticity of the conductances.
The addition formula (61) for A reduces the analyticity of the masses to those of the conduc-
tances, thereby concluding the proof.
Example: G = Z2. For every edge e, we have θe = π
4 , i.e., θe = K
2 , implying by [Law89,
2.4.10] that ρ(e) = sc(K
2 ) = 1√
k′ . Moreover, using (12) we have, for every vertex x,
m2(x) = 4
(
A
(K
2
)
− sc
(K
2
))
= 2
(
1− 1√
k′
)2
,
where to derive A( K
2 ) we have used (60) with u = K
2 and again [Law89, 2.4.10].
In particular, the analyticity of the conductances and masses around k = 0 (k′ = 1) proved
in Lemma 7 is straightforward in this case.
