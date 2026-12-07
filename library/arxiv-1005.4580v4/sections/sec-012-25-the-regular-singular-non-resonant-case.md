---
doc_id: arxiv-1005.4580v4
doc_title: "THE DEGREE OF A q-HOLONOMIC SEQUENCE IS A QUADRATIC QUASI-POLYNOMIAL"
section_id: sec-012-25-the-regular-singular-non-resonant-case
section_title: "The regular-singular non-resonant case"
section_number: 2.5
pages: 10-12
source_pdf: 1005.4580v4.pdf
source_sha256: 1005295c08740ce6
toc_source: outline
---
of a non-degenerate regular-singular operator . Recall from Section 1.3 that a regular-singular q-diﬀerence operator
has the form
(18) P =
d∑
i=0
ai(M,q )Li
where ai(M,q ) ∈ K[[M 1/r ]] for all i and a0(0,q )ad(0,q ) ⁄= 0. The characteristic polynomial χ(x,M,q ) of of a
regular-singular operator P is given by
(19) χ(x,M,q ) :=
d∑
i=0
ai(M,q )xi
THE DEGREE OF A q-HOLONOMIC SEQUENCE IS A QUADRATIC QUASI-POLYNOMIAL 11
The eigenvalues ofP are the roots of the equation χ(x,M,q ) = 0. Since K is algebraically closed, Puiseux’s theorem
implies that the eigenvalues of P are elements of the ﬁeld K{{q}}; see [ Wal78]. In other words, a regular-singular
operator P has d eigenvaluesλi(M,q ) ∈K((M 1/r ′
)) for some r′. After we replace r byr′, we assume r′ =r below.
We say that a regular singular operator P is non-degenerate if its eigenvalues satisfy the non-resonanse condition
that λj (0,q )/λi(0,q ) ⁄=qk for all i ⁄=j and all k.
Suppose that P is a non-degenerate regular-singular operator as above. Co nsider Equation ( 6)
(20) ad(u,q )f (uqd,q ) + · · · +a0(u,q )f (u,q ) = 0
We will show that the general solution to ( 20) is a WKB sum. Without loss of generality we assume r = 1. We will
construct a basis of solutions of the Equation ( 20) of the form
(21) f (u,q ) = λ(q)n
∞∑
k=0
φk(q)uk
that satisfy φ0(q) = 1. Here n = logu/ logq. The point is that although f (u,q ) ⁄∈K[[u]], the ratio f (uqj,q )/λ(q)n ∈
K[[u]] for every j. This follows from Equation ( 9). Substitute ( 21) into ( 6) and divide by λ(q)n. The result is an
equation in K[[u]]. The vanishing of the coeﬃcient of u0 gives
d∑
j=0
aj(0,q )λ(q)j = 0
i.e., x =λ(q) is a root of the equation χ(x, 0,q ) = 0. The vanishing of the coeﬃcient of uk for k >0 is the condition
(22) φk(q)c0,k (q) +
k∑
i=1
φk−i(q)ci,k −i(q) = 0
where
ci,j (q) = (d/du)iχ(x,u,q )|(x,u )=(qj λ (q), 0).
Using the initial condition φ0 = 1, it follows inductively that
ψk(q) := φk(q)
k∏
j=1
c0,j (q)
is a homogeneous polynomial of total degree k in the variables ci,j (q), where the degree of ci,j (q) is i +j. For example,
we have:
ψ1 = −c1, 0
ψ2 = c1, 0c1, 1 −c0, 1c2, 0
ψ3 = −c1, 0c1, 1c1, 2 +c0, 1c1, 2c2, 0 +c0, 2c1, 0c2, 1 −c0, 1c0, 2c3, 0
ψ4 = c1, 0c1, 1c1, 2c1, 3 −c0, 1c1, 2c1, 3c2, 0 −c0, 2c1, 0c1, 3c2, 1 −c0, 3c1, 0c1, 1c2, 2 +c0, 1c0, 3c2, 0c2, 2
+c0, 1c0, 2c1, 3c3, 0 +c0, 2c0, 3c1, 0c3, 1 −c0, 1c0, 2c0, 3c4, 0
ψ5 = −c1, 0c1, 1c1, 2c1, 3c1, 4 +c0, 1c1, 2c1, 3c1, 4c2, 0 +c0, 2c1, 0c1, 3c1, 4c2, 1 +c0, 3c1, 0c1, 1c1, 4c2, 2
−c0, 1c0, 3c1, 4c2, 0c2, 2 +c0, 4c1, 0c1, 1c1, 2c2, 3 −c0, 1c0, 4c1, 2c2, 0c2, 3 −c0, 2c0, 4c1, 0c2, 1c2, 3
−c0, 1c0, 2c1, 3c1, 4c3, 0 +c0, 1c0, 2c0, 4c2, 3c3, 0 −c0, 2c0, 3c1, 0c1, 4c3, 1 −c0, 3c0, 4c1, 0c1, 1c3, 2
+c0, 1c0, 3c0, 4c2, 0c3, 2 +c0, 1c0, 2c0, 3c1, 4c4, 0 +c0, 2c0, 3c0, 4c1, 0c4, 1 −c0, 1c0, 2c0, 3c0, 4c5, 0
Note that c0,k = χ(qkλ(q), 0,q ) ⁄= 0 for all k due to the non-degeneracy of ( 20). It remains to show that there
exists c such that δ(φk(q)) ≥ck for all k. To prove this, observe that
c0,k (q) =
d∑
j=0
aj(0,q )(qkλ(q))j
satisﬁes that
δ(c0,k ) = min
0≤j≤d
{δ(aj (0,q )λ(q)j) +kj}
is attained at least twice. Since a0(0,q ) ⁄= 0, it follows that for large k, the above minimum is attained at j = 0. In
other words, we have
δ(c0,k ) = c :=δ(a0(0,q )).
12 STA VROS GAROUF ALIDIS
Thus,
δ(
k∏
i=1
c0,i (q)) ≥ck +c′
for all k large enough. On the other hand, δ(ci,j (q)) ≥ 0 for all i,j . The above formulas imply that δ(φk(q)) ≥c′k
for all k. Thus, for every eigenvalue λ(0,q ) of P there is a unique WKB solution ( 21) of Equation ( 20). Since there
are d distinct eigenvalues, the constructed solutions form a bas is for the vector space of solutions of ( 20). This gives
a proof of Theorem 1.2 in the non-degenerate regular-singular case.
Remark 2.4. In the case of regular-singular linear diﬀerential equatio ns, expressions of the form ( 22) appear.
However, one needs to estimate the numerator of those expres sions, as well as the denominator. See for example,
[GG06] and references therein. This explains why the WKB theory of q-diﬀerence equations at q = 0 is much simpler
than the corresponding theory at q = 1.
