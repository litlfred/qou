---
doc_id: arxiv-1301.1844v2
doc_title: "q-analogues of Ehrhart polynomials F. Chapoton ∗"
section_id: sec-017-52-hahn-operator
section_title: "Hahn operator"
section_number: 5.2
pages: 16-16
source_pdf: arxiv-1301.1844v2.pdf
source_sha256: fca751b6407b98ad
toc_source: outline
doc_brief: "q-analogues of Ehrhart polynomials F. Chapoton ∗ — One considers weighted sums over points of lattice polytopes, where the weight of a point v is the monomial qλ(v) for some linear form λ."
---
One deﬁnes the Q(q)-linear operator ∆ by
∆(f) = f(1 +qx) −f(x)
1 +qx −x , (44)
acting on polynomials in x.
This is a q-analog of the derivative, which has been introduced by Hahn in
[8]. The kernel of ∆ is the space of constant polynomials. The restriction of ∆
to the space of multiples of 1 +qx is an isomorphism with Q(q)[x].
One can translate this action of ∆ on polynomials into an action on the
values at [n]q. Let fn be the value f([n]q). Then
∆(f)([n]q) = fn+1 −fn
qn . (45)
For a lattice polytope Q in the lattice M, deﬁne a new polytope B+(Q) in
the lattice Z×M as the convex hull of the vertex (0,0 ) and the product {1}×Q.
As a polytope, this is just the pyramid over Q. The linear form λ on M is
extended to a linear form B+(λ) deﬁned by
B+(λ)(k,v ) =k +λ(v).
The positivity and genericity conditions clearly hold for (B+(Q), B+(λ)).
Proposition 5.2 One has
∆(LB+(Q),B+(λ)) =qLQ,λ(1 +qx). (46)
Proof. By (45), the value qn∆(LB+(Q),B+(λ))([n]q) is the weighted sum over
(n +1)B+(Q) minus the weighted sum over nB+(Q). By the deﬁnition of
B+(Q), this is nothing else than qn+1 times the weighted sum over (n +1)Q,
namelyLQ,λ([n +1]q). The result follows.
