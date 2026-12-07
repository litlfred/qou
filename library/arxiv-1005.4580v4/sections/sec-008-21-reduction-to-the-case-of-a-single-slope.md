---
doc_id: arxiv-1005.4580v4
doc_title: "THE DEGREE OF A q-HOLONOMIC SEQUENCE IS A QUADRATIC QUASI-POLYNOMIAL"
section_id: sec-008-21-reduction-to-the-case-of-a-single-slope
section_title: "Reduction to the case of a single slope"
section_number: 2.1
pages: 8-9
source_pdf: 1005.4580v4.pdf
source_sha256: 1005295c08740ce6
toc_source: outline
---
operators, presented for example in [ vdPS03, Sec.3]. Rather than develop the whole theory, we will highl ight the
diﬀerences between the diﬀerential case and the q-diﬀerence case.
In the case of linear diﬀerential operators, the basic opera tors x andx∂x satisfy the inhomogeneous commutation
relation
(13) [x∂x,x ] = x
The right hand side of the above commutation relation leads t o consider Newton polygons are convex hulls of translates
of the second quadrant R− × R+. For examples of such polygons, see [ vdPS03, Sec.3.3]. As a result, the slopes of
the Newton polygons of linear diﬀerential operators are alw ays non-negative rational numbers. On the other hand,
in the q-diﬀerence case, the q-commutation relation ( 3) preserves the L and M degree of a monomial in M,L .
In the case of linear diﬀerential operators of a single varia ble x, the WKB solutions involve power series in x1/r
and polynomials in log x. In the case of linear q-diﬀerence operators, the WKB solutions involve power seri es in qn
and polynomials in n. In addition, the convergence conditions are easier to deal with when q = 0, and much harder
when q = 1. Convergence when q = 1 involves regularizing factorially divergent formal pow er series.
Consider a q-diﬀerence operator P and its Newton polygon N (P ). In this section, we will allow the coeﬃcients
ai(M,q ) of P from Equation ( 5) to be arbitrary elements of the ﬁeld K{{M }}. Recall that the Newton polygon N (P )
consists of ﬁnitely many segments and two rays. We will say th at P is slim if all its monomials lie in the bounded
segments of its Newton polygon. We will say that P1 > P2 if the boundary of N (P1) lies in the interior of P2 or in
the interior of the two rays of P2. We will say that an operator P from Equation ( 5) is monic ifad(M,q ) = 1. Recall
the Minkowski sum
N1 +N2 = {a +b| a ∈N1, b ∈N2}
of two polytopes in the plane. Here and below, we will always c onsider the Minkowski sum of two convex polytopes
that arise from linear q-diﬀerence operators, i.e., polytopes that consist of two v ertical rays and some bounded
segments.
The next lemma is a q-version of Hensel’s lifting lemma.
Lemma 2.1. IfP is monic and slim, for every partition of its set of slopes in t wo diﬀerent sets S1 andS2 there exist
unique slim and monic operators P1 and P2 with slopes S1 and S2 respectively, and an operator R(P ) so that
P =P1P2 +R(P ), R (P )>P.
Proof. This follows as in the diﬀerential case. The only diﬀerence i s that monomials M aLb andM a′
Lb′
commute up
to a power of q. The next example will explain the proof. Suppose P =aM +bL +cM 2L +M 3L2 is a monic slim
THE DEGREE OF A q-HOLONOMIC SEQUENCE IS A QUADRATIC QUASI-POLYNOMIAL 9
operator with Newton polygon N with two slopes, where a,b,c ∈K. Now N =N1 +N2 shown as follows:
We want to ﬁnd unique x0,y 0,y 1,y 2 ∈K so that
aM +bL +cM 2L +M 3L2 = (x0M +L)(y0 +y1ML +y2M 2L2).
Multiplying out, we obtain that
aM +bL +cM 2L +M 3L2 =x0y0M +y0L +y1LML +R(P ), R (P ) = x0y1M 2L +x0M 3L2 +LM 2L2 >P.
Thus, we obtain the system of equations
x0y0 =a, y 0 =b, qy 1 =c.
The above system can be solved uniquely in K whether q is present or not. □
Proposition 2.2. Suppose P is monic and N (P ) = N1 +N2 where N1 and N2 have no slope in common. Then
there exist unique monic operators P1 and P2 with Newton polygons N1 and N2 such that P =P1P2. In addition, we
have:
D/DP = D/DP1 ⊕ D/DP2.
Proof. It follows verbatim from the proof of Theorem 3.48 in [ vdPS03] using Lemma 2.1. □
