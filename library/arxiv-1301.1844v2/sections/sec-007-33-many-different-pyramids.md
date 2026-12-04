---
doc_id: arxiv-1301.1844v2
doc_title: "q-analogues of Ehrhart polynomials F. Chapoton ∗"
section_id: sec-007-33-many-different-pyramids
section_title: "Many different pyramids"
section_number: 3.3
pages: 8-9
source_pdf: arxiv-1301.1844v2.pdf
source_sha256: fca751b6407b98ad
toc_source: outline
doc_brief: "q-analogues of Ehrhart polynomials F. Chapoton ∗ — One considers weighted sums over points of lattice polytopes, where the weight of a point v is the monomial qλ(v) for some linear form λ."
---
LetQ be a lattice polytope in the lattice M.
Deﬁne a new polytope Pyr (Q) in the lattice Z×M as the pyramid with
apex (1,0 ) based on (0,Q ). This is the convex hull of the polytope Q and a
new vertex placed in a shifted parallel space.
Let us choose an integer m≥0 such thatm is not among the values of λ on
Q. For example, one can always choose max Q(λ) +1.
Let us extend the linear form λ to a linear form m⊕λ on the lattice Z×M,
whose value on a vector (k,v ) in Z×M iskm +λ(v).
The Positivity and Genericity conditions still hold for Pyr (Q) with respect
tom⊕λ.
8
Proposition 3.4 Theq-Ehrhart series of (Pyr(Q),m⊕λ) is given by
EhrPyr(Q),m⊕λ = EhrQ,λ/(1 −qmt). (21)
Proof. Let us compute
EhrPyr(Q),m⊕λ =
∑
n≥0
Wm⊕λ(n Pyr(Q),q )tn. (22)
By the deﬁnitions of Pyr (Q) andm⊕λ, this is
∑
n≥0
n∑
i=0
qmiWλ((n −i)Q,q )tn =
∑
n≥i≥0
qmitiWλ((n −i)Q,q )tn−i, (23)
which can be rewritten as the expected result.
