---
doc_id: arxiv-1301.1844v2
doc_title: "q-analogues of Ehrhart polynomials F. Chapoton ∗"
section_id: sec-016-51-special-value-for-empty-polytopes
section_title: "Special value for empty polytopes"
section_number: 5.1
pages: 14-16
source_pdf: arxiv-1301.1844v2.pdf
source_sha256: fca751b6407b98ad
toc_source: outline
doc_brief: "q-analogues of Ehrhart polynomials F. Chapoton ∗ — One considers weighted sums over points of lattice polytopes, where the weight of a point v is the monomial qλ(v) for some linear form λ."
---
Let Q be an empty lattice polytope. By q-Ehrhart reciprocity (theorem 2.5),
theq-Ehrhart polynomial LQ,λ vanishes at [−1]q = −1/q, hence is divisible by
1 +qx.
14
Let us deﬁne the special value ofQ by
vQ,λ =
(LQ,λ(x)
1 +qx
)⏐⏐⏐⏐
x=−1/q
(41)
By construction, the special value is a fraction in Q(q), with possibly poles
at0 and roots of unity.
The special value has the following property, which is not obviously true,
because there exist polytopes with multiplicities in the denominator of their
q-Ehrhart polynomials.
Proposition 5.1 The poles of the special value vQ,λ at roots of unity are sim-
ple.
Proof. Lety =1 +qx and let L(y) be the polynomial LQ,λ((y −1)/q). One
can write
L(y) =
d∑
i=1
ciyi,
for some integerd. The proposition is then equivalent to the statement that c1
has only simple poles at root of unity.
The vector space over Q(q) spanned byyi fori =1,...,d has another basis,
given by polynomials
Pi(y) = y
[i]q
∏
1≤j⁄=iy − [j]q
∏
1≤j⁄=i[i]q − [j]q
,
fori =1,...,d .
The coeﬃcients ci are the coeﬃcients of the polynomial L(y) in the basis
(yi)1≤i≤d. The values of L(y) at the q-integers [i]q are polynomials in q and
give the coeﬃcients of L(y) in the basis (Pi)1≤i≤d.
The change of basis matrix from the basis (Pi)1≤i≤d to the basis (yi)1≤i≤d
is given by the expansion of the polynomials Pi in powers of y. In particular,
the coeﬃcient c1 is computed using only the values of L(y) at q-integers [i]q
and the coeﬃcients of y in the polynomials Pi, which are given by
(−1)d−1 1
[i]q
∏
1≤j⁄=i[j]q
∏
1≤j⁄=i[i]q − [j]q
. (42)
This expression can be rewritten using the q-binomials (up to sign and a power
ofq) as
1
[i]q
[d
i
]
q
, (43)
and has therefore only simple poles at roots of unity. The statement follows.
One may wonder whether this special value has any geometric meaning.
For the examples 1.7, 1.8, 1.9 and 1.10, the special values are 1,1/(1 +q),
0 and −1/q.
As the polytope QP associated with a poset P is empty, one can deﬁne the
special value vP. In the companion paper [5], it is proved using diﬀerent methods
that, for every poset P which is a rooted tree (with the root as maximum), the
special value vP has only simple poles at root of unity.
15
