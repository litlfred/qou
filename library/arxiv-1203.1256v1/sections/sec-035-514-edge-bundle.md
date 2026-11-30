---
doc_id: arxiv-1203.1256v1
doc_title: "The Laplacian on planar graphs and graphs on surfaces R. Kenyon ∗"
section_id: sec-035-514-edge-bundle
section_title: "Edge bundle"
section_number: 5.1.4
pages: 41-42
source_pdf: arxiv-1203.1256v1.pdf
source_sha256: 12517b72c995e96b
toc_source: outline
doc_brief: "The Laplacian on planar graphs and graphs on surfaces R. Kenyon ∗ — 54 sections: Front matter; Introduction; Background"
---
One can extend the deﬁnition of a vector bundle to the edges of G. In this
case there is a vector space We ∼= W for each edge e as well as each vertex.
One deﬁnes connection isomorphisms φve = φ−1
ev for a vertex v and edge e
containing that vertex, in such a way that if e = vv ′ then φvv′ = φev′ ◦φve,
where φvv′ is the connection on the vertex bundle.
The vertex/edge bundle can be identiﬁed with W |G|+|E| = WG ⊕WE,
where WE is the direct sum of the edge vector spaces.
A 1 -form (or cochain) is a function on oriented edges which is antisym-
metric under changing orientation. If we ﬁx an orientation for each edge,
a 1-form is a section of the edge bundle, that is, an element of W |E|. We
denote by Λ 1(G, Φ) the space of 1-forms and Λ 0(G, Φ) the space of 0-forms,
that is, sections of the vertex bundle.
We deﬁne a map d : Λ 0(G, Φ) → Λ 1(G, Φ) by df(e) = φyef (y) −φxef (x)
where e =xy is an oriented edge from vertex x to vertex y. We also deﬁne
an operator d∗ : Λ 1 → Λ 0 as follows:
d∗ω(v) =
∑
e=v′v
φevω(e)
where the sum is over edges containing v and oriented towardsv. Despite the
notation, this operator d∗ is not a standard adjoint of d unless φev and φve
are adjoints themselves, that is, if parallel transports are unitar y operators
(see below).
41
The Laplacian ∆ on Λ 0 can then be deﬁned as the operator ∆ = d∗Cd as
before:
d∗Cdf(v) =
∑
e=v′v
ceφevdf(e)
=
∑
e=v′v
ceφev(φvef (v) −φv′ef (v′))
=
∑
v′
cvv′(f (v) −φv′vf (v′))
= ∆ f (v).
We can see from the example (15) above on K3 that ∆ is not necessarily
self-adjoint. However if φvv′ is unitary: φ−1
vv′ =φ∗
v′v thend∗ will be the adjoint
of d for the standard Hermitian inner products on W |G| and W |E|, and so in
this case ∆ is a Hermitian, positive semideﬁnite operator. In particula r on a
line bundle if |φvv′| = 1 for all edges e =vv ′ then ∆ is Hermitian and positive
semideﬁnite.
