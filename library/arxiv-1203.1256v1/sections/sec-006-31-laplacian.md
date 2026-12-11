---
doc_id: arxiv-1203.1256v1
doc_title: "The Laplacian on planar graphs and graphs on surfaces R. Kenyon ∗"
section_id: sec-006-31-laplacian
section_title: "Laplacian"
section_number: 3.1
pages: 7-8
source_pdf: arxiv-1203.1256v1.pdf
source_sha256: 12517b72c995e96b
toc_source: outline
doc_brief: "The Laplacian on planar graphs and graphs on surfaces R. Kenyon ∗ — 54 sections: Front matter; Introduction; Background"
---
The Laplacian on a network G is the operator ∆ : RV → RV deﬁned for
f ∈ RV by (1). Since RV has a natural basis, consisting of functions δv
which are 1 at v and zero elsewhere, we often write ∆ as a matrix ∆ =
(∆ vv′)v,v′∈V where ∆ vv′ = −cvv′ if v,v ′ are adjacent and the diagonal entries
are ∆ vv =∑
v′∼vcvv′. See for example (8) which is the Laplacian of the graph
of Figure 1.
Associated to the Laplacian is the quadratic form Q on RV deﬁned as
Q(f ) = ⟨f, ∆f ⟩ =
∑
v∼v′
cvv′(f (v) −f (v′))2 (2)
which is called the Dirchlet energy of f . Here ⟨,⟩ is the natural inner
product in which the basis {δv}v∈V is orthonormal.
From the expression (2) we see that ∆ is positive semideﬁnite with ker nel
consisting of the constant functions (we assume unless stated ot herwise that
G is connected).
Another useful operator is the incidence matrix d, deﬁned as follows.
Fix an (arbitrary) orientation for each edge e, so that e+ ande− are its head
and tail. Deﬁne d : RV → RE by the formula
df(e) = f (e+) −f (e−).
Then it is easy to verify that
∆ = d∗Cd,
where C is the diagonal matrix of conductances, and d∗ is the transpose of d
(its adjoint for the inner product ⟨, ⟩ above): for an element w ∈ RE we have
d∗w(v) =
∑
e→v
w(e)
7
where the sum is over the edges e containing endpointv, and directed towards
v. We can call df the gradient of the function f and d∗w the divergence
of the ﬂow w.
Note that we can write the Dirichlet energy as
Q(f ) = ⟨df,Cdf⟩
where here ⟨,⟩ is the natural inner product on RE.
