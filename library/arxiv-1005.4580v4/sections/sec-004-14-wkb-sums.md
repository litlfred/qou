---
doc_id: arxiv-1005.4580v4
doc_title: "THE DEGREE OF A q-HOLONOMIC SEQUENCE IS A QUADRATIC QUASI-POLYNOMIAL"
section_id: sec-004-14-wkb-sums
section_title: "WKB sums"
section_number: 1.4
pages: 4-5
source_pdf: 1005.4580v4.pdf
source_sha256: 1005295c08740ce6
toc_source: outline
---
consider the q-diﬀerence equation
(6) ad(u, q )f (uqd, q ) + · · · + a0(u, q )f (u, q ) = 0
Note that if f (u, q ) solves ( 6), and if fn(q) := f (qn, q ) makes sense, then fn(q) solves ( 1) and vice-versa. It
turns out that the general solution to ( 6) is a WKB sum. The latter are generalizations of the better known
generalized power sums discussed in Section 3.1 below.
Deﬁnition 1.4. (a) A formal WKB series is an expression of the form
(7) fτ (u, q ) = qγn 2
λ(q)nA(n, u, q )
where τ = (γ, λ (q), A ) and
• the exponent γ is a rational number,
•
A(n, u, q ) =
M∑
i=0
∞∑
k=0
φ i,k (q)uk/r ni
is a polynomial in n with coeﬃcients in Q((q1/r ))[[u1/r ]] for some r ∈ N.
• λ(q) ∈ Q((q1/r )) and φ 0, 0(q) = 1.
• there exists c ∈ Q so that δ(φ i,k (q)) ≥ ck for all i and k
(b) A formal WKB sum is a ﬁnite K-linear combination of formal WKB series.
Observe that if fτ (u, q ) is a formal WKB series, then its evaluation
(8) fτ,n (q) = fτ (qn, q ) ∈ K
is a well-deﬁned K-valued sequence for n > −rc.
Observe further if fτ (u, q ) is given by ( 7), the operators L and M act on fτ (u, q ) by:
(9) ( Lfτ )(u, q ) = qγ (n+1)2
λ(q)n+1A(n + 1, uq, q ), (M fτ )(u, q ) = qγn 2
λ(q)nuA(n, u, q ).
Theorem 1.2. Every linear q-diﬀerence equation has a basis of solutions of the form fτ,n (q). Moreover, the
multiset of exponents of the bases is the multiset of the nega tives of the slopes of the Newton polygon.
Recall that K{{M }} denotes the ﬁeld of Puiseux series in a variable M with coeﬃcients in K. Let δM (f )
denote the minimum exponent of M in a Puiseux series f ∈ K{{M }}.
Theorem 1.3. Every monic q-diﬀerence operator P ∈ D of order d can be factored as an ordered product
(10) P =
d∏
i=1
(L − ai(M, q ))
where ai(M, q ) ∈ K{{M }} and the multiset {δM (ai)|i = 1, . . . , d } of slopes is the negative of the multiset of
slopes of the Newton polygon of P .
Remark 1.5. The WKB expansion of solution of linear q-diﬀerence equations given in Theorem 1.2 appears
to be new, and perhaps it is related to some recent work of Witten [ Wit], who proposes a categoriﬁcation of
the colored Jones polynomial in an arbitrary 3-manifold. The curious reader may compare [ Wit, Eqn.6.21]
with our Theorem 1.2. We wish to thank T. Dimofte for pointing out the reference to us.
THE DEGREE OF A q-HOLONOMIC SEQUENCE IS A QUADRATIC QUASI-POLYNOMIAL 5
Remark 1.6. Although the proofs of Theorems 1.2 and 1.3 follow the well-studied case of linear diﬀerential
operators in one variable x, we are unable to formulate an analogue of Theorems 1.2 and 1.3 in the diﬀerential
operator case. Indeed, q is a variable which seems to be independent of the spacial variables x of a diﬀerential
operator. The meaning of the variable q can be explained by Quantization, or from Tropical Geometry (where
it is usually denoted by t) or from the representation theory of Quantum Groups ; see for example [ Gar] and
referencies therein, and also Section 4 below.
Theorem 1.4. If fn(q) is a ﬁnite K-linear combination of formal WKB series of the form (7), then for
large n its degree is given by a quadratic quasi-polynomial and its l eading term satisﬁes a linear recursion
relation with constant coeﬃcients.
