---
doc_id: arxiv-2505.22900v2
doc_title: "A Closer Look at Chapoton's q-Ehrhart Polynomials"
section_id: page-001
section_title: "Page 1"
section_number: null
pages: 1-1
source_pdf: arxiv-2505.22900v2.pdf
source_sha256: 3ffcb8637132df40
toc_source: undetermined
doc_brief: "A Closer Look at Chapoton's q-Ehrhart Polynomials — If P is a lattice polytope (i.e., P is the convex hull of finitely many integer points in Rd ), Ehrhart’s famous theorem (1962) asserts that the"
---
A CLOSER LOOK AT CHAPOTON’Sq-EHRHART POLYNOMIALS
MATTHIAS BECK AND THOMAS KUNZE
Abstract. If P is a lattice polytope (i.e., P is the convex hull of finitely many integer points in Rd ),
Ehrhart’s famous theorem (1962) asserts that the integer-point counting function |tP ∩Z d | is a
polynomial in the integer variable t. Chapoton (2016) proved that, given a fixed integral form
λ : Zd →Z , there exists a polynomial chaλ
P (q,x ) ∈Q (q)[x] such that the refined enumeration function
∑m∈tPqλ(m) equals the evaluation chaλ
P (q, [t]q) where, as usual, [ t]q := qt−1
q−1 ; naturally, for q = 1 we
recover the Ehrhart polynomial. Our motivating goal is to view Chapoton’s work through the lens of
Brion’s Theorem (1988), which expresses the integer-point structure of a given polytope via that of its
vertex cones. It turns out that this viewpoint naturally yields various refinements and extensions of
Chapoton’s results, including explicit formulas for chaλ
P (q,x ), its leading coefficient, and its behavior
ast→ ∞ . We also prove an analogue of Chapoton’s structural and reciprocity theorems for rational
polytopes (i.e., with vertices inQ d ).
1. Chapoton Polynomials
LetP⊂R d be alattice polytope, i.e., the convex hull of finitely many points in Zd . TheEhrhart
polynomialof P is defined via ehrP(t) :=|tP∩Z d| fort∈Z >0 [10]. It is an important invariant of P
and enjoys numerous applications in various mathematical fields (see, e.g., [4]). Chapoton [8] initiated
the study of
ehrλ
P(q,t) := ∑
m∈tP∩Zd
qλ(m)
whereλ : Zd→Z is a fixed integral form. Naturally, for q = 1 we recover the Ehrhart polynomial of
P, but the algebraic structure of ehrλ
P(q,t ) is a priori not clear. Chapoton’s main theorem [8] is as
follows. We define, as usual, [ t]q := qt−1
q−1 and we call two verticesv , wof P adjacentif they form an
edge ofP. We say that λ isgeneric and positive with respect to P ifλ(v)̸=λ(w) whenevervand
ware adjacent vertices, andλ(v)≥0 for any vertexv.
Theorem 1(Chapoton).If P is a lattice polytope and λ is an integral form that is generic and positive
with respect toP, then there exists a polynomialcha λ
P(q,x)∈Q(q)[x]such that
chaλ
P (q,[t]q) = ehrλ
P(q,t)
for all positive integers t. The degree of chaλ
P(q,x )is m := max{λ(v) :v vertex ofP} , and all the
poles of the coefficients ofcha λ
P(q,x)are roots of unity of order≤m.
Date: 2 May 2026.
2010Mathematics Subject Classification.Primary 52B20; Secondary 05A15.
Key words and phrases.Lattice polytope, rational polytope, q-Ehrhart polynomial, Chapoton polynomial, quasipolyno-
mial, reciprocity theorem, vertex cone.
We are grateful to Tewodros Amdeberhan, Fr´ ed´ eric Chapoton, Serkan Ho¸ sten, Leonid Monin, Dusty Ross, Raman
Sanyal, Christopher Voll, and an anonymous referee for helpful remarks and pointers to the literature.
1
arXiv:2505.22900v2  [math.CO]  3 May 2026
