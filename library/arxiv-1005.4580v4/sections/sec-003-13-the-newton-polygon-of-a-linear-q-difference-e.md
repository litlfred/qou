---
doc_id: arxiv-1005.4580v4
doc_title: "THE DEGREE OF A q-HOLONOMIC SEQUENCE IS A QUADRATIC QUASI-POLYNOMIAL"
section_id: sec-003-13-the-newton-polygon-of-a-linear-q-difference-e
section_title: "The Newton polygon of a linear q-difference equation"
section_number: 1.3
pages: 3-4
source_pdf: 1005.4580v4.pdf
source_sha256: 1005295c08740ce6
toc_source: outline
---
q-diﬀerence equation ( 1) in operator form by introducing two operators L and M which act on a sequence
(fn(q)) by
(Lf )n(q) = fn+1(q), (M f)n(q) = qnfn(q).
It is easy to see that the operators M and L q -commute
(3) LM = qM L
and generate the so-called q-Weyl algebra
(4) D = ∪∞
r=1K((M 1/r ))⟨L⟩/ (LM 1/r − q1/r M L).
We will call an element of D a linear q-diﬀerence operator. The general element of D is of the form
(5) P =
d∑
i=0
ai(M, q )Li
where ai(M, q ) ∈ K((M 1/r )) for i = 0, . . . , d and ad(M, q ) ⁄= 0. The equation
P f = 0
for a K-valued sequence fn(q) is exactly the recursion relation ( 1). The Newton polygon N (P ) of an element
P ∈ D is deﬁned to be the lower convex hull of the points ( i, δ M (ai)) where δM denotes the smallest degree
with respect to M . Note that usually the Newton polygon N ′(P ) of a 2-variable polynomial is deﬁned to
be the convex hull of the exponents of its monomials. Since we are wo rking locally at q = 0, we view N ′(P )
by placing our eye at −∞ in the vertical axis and looking up. The resulting object is the lower co nvex hull
N (P ) deﬁned above. The Newton polygon of a linear q-diﬀerence equation was also studied in the recent
Ph.D. thesis by P. Horn; see [ Hor09, Chpt.2].
The Newton polygon N (P ) of P is a ﬁnite union of intervals with rational end points and two vertical
rays. Each interval with end-points ( i, d i) and ( j, d j) for i < j has a slope s = (dj − di)/ (j − i) and a length
(or multiplicity) l = j − i. The multiset of slopes s(N (P )) of N (P ) is the set of slopes of s N (P ) each with
multiplicity ls. An example of a Newton polygon of a linear q-diﬀerence operator of degree 7 with three
slopes −1, 0, 1/ 2 of multiplicity 2 , 1, 4 respectively is shown here:
4 STA VROS GAROUF ALIDIS
The Newton polygon is a convenient way to organize solutions to a linea r q-diﬀerence equation. The reader
may compare this with the Newton polygon of a linear diﬀerential oper ator attributed to Malgrange and
Ramis; see [vdPS03, Sec.3.3] and references therein. In analogy with the theory of line ar diﬀerential operators,
we will say that P is a regular-singular q-diﬀerence operator if its Newton polygon consists of a single
horizontal segment. In other words, after a minor change of var iables, with the notation of ( 5) this means
that ai(M, q ) ∈ K[[M 1/r ]] for all i and a0(0, q )ad(0, q ) ⁄= 0.
