---
doc_id: arxiv-1005.4580v4
doc_title: "THE DEGREE OF A q-HOLONOMIC SEQUENCE IS A QUADRATIC QUASI-POLYNOMIAL"
section_id: sec-011-24-proof-of-theorem-12
section_title: "Proof of Theorem 1.2"
section_number: 2.4
pages: 10-10
source_pdf: 1005.4580v4.pdf
source_sha256: 1005295c08740ce6
toc_source: outline
---
to the case of a monic regular-singular diﬀerential operato r of the form
(16) P =
d∏
i=1
(L −ai(M,q ))
whereai(M,q ) ∈K[[M ]] for all i anda(0,q ) = 1. It suﬃces to ﬁnd a basis of solutions of the equation Pf = 0 of the
form
f (u,q ) =
∞∑
k=0
φk(n,q )uk
where φk(n,q ) ∈K[n] are polynomials of degree at most d. We will use induction on d. When d = 1, this is proven
in Section 2.3. Let Q =∏ d
i=2(L −ai(M,q )). If we set gn(q) = fn+1(q) −a1(qn,q )fn(q) then it Pf = 0 implies that
Qg = 0. Conversely, the system Pf = 0 is equivalent to the system of equations
(17)
{
f (uq,q ) −a1(u,q )f (u,q ) = g(u,q )
Qg(u,q ) = 0
Now, by induction we have
g(u,q ) =
∞∑
k=0
ψk(n,q )uk
whereψk(n,q ) ∈K[n] are polynomials of degree at most d − 1. Set f (u,q ) =∑ ∞
k=0φk(n,q )uk whereφk(n,q ) ∈K[n]
are polynomials of degree at most d in the ﬁrst Equation ( 17). Both sides are elements of K[[u]][n]. The vanishing of
each coeﬃcient of ukni computes the φk in terms of the ψk by a rank 1 linear system of equations. It follows that we
can ﬁnd a d-dimensional linear space of WKB series solutions of Pf = 0. This concludes the proof of Theorem 1.2.
