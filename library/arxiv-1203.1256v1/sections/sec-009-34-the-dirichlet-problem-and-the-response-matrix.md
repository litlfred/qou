---
doc_id: arxiv-1203.1256v1
doc_title: "The Laplacian on planar graphs and graphs on surfaces R. Kenyon ∗"
section_id: sec-009-34-the-dirichlet-problem-and-the-response-matrix
section_title: "The Dirichlet problem and the response matrix"
section_number: 3.4
pages: 9-10
source_pdf: arxiv-1203.1256v1.pdf
source_sha256: 12517b72c995e96b
toc_source: outline
doc_brief: "The Laplacian on planar graphs and graphs on surfaces R. Kenyon ∗ — 54 sections: Front matter; Introduction; Background"
---
For a network we will take N , the set of nodes, to play the role of the
boundary vertices (which we called B above). Given a function u on N ,
let fu be the harmonic extension of u. Then ∆ fu(v), restricted to N , is a
(generally nonzero) function of v ∈ N . The map Λ : u ↦→∆fu|N is a linear
map Λ : RN → RN called the Dirichlet-to-Neumann map of the network.
For certain conventional reasons we often prefer to work with L = −Λ and
refer to L as the response matrix . See the next section for an example.
We can describe Λ as a matrix as follows. Suppose we index the vertice s
so that vertices in N come ﬁrst. Then we can write ∆ in block form as
∆ =
( A B
Bt C
)
,
whereA has rows and columns indexed by the nodes N andC has rows and
columns indexed by the internal vertices; C is just the matrix of the Dirichlet
Laplacian ∆ N .
The Dirichlet problem (3) can be written as follows: ﬁnd fI on the internal
verticesI so that ( A B
Bt C
)( u
fI
)
=
( g
0
)
,
9
for a function g which is the desired function of u. We can split this into two
linear equations
Au +BfI = g (4)
Btu +CfI = 0 . (5)
This second equation can be solved as
fI = −C −1Btu. (6)
(Here C is invertible, as discussed above).
One can then plug in this value of fI in the ﬁrst equation to get
Au −BC −1Btu =g,
that is, Λ u =g where Λ is the matrix Λ = A −BC −1Bt. Thus
L = −A +BC −1Bt. (7)
We see from this expression that L is symmetric, since A and C are
symmetric. In fact Λ is positive semideﬁnite (and L is negative semideﬁnite),
with kernel consisting solely of the constant functions. This follows from the
fact that
⟨u, Λu⟩ = ⟨f, ∆f ⟩ ≥ 0
where f is the harmonic extension of u (one can check this using (6)).
