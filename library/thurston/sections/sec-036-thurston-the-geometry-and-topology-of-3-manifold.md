---
doc_id: thurston
doc_title: "The Geometry and Topology of Three-Manifolds"
section_id: sec-036-thurston-the-geometry-and-topology-of-3-manifold
section_title: "Thurston — The Geometry and Topology of 3-Manifolds (page 45)"
section_number: null
pages: 45-45
source_pdf: Thurston.pdf
source_sha256: 33a111aea30336d9
toc_source: inferred
doc_brief: "The Geometry and Topology of Three-Manifolds — 128 sections: Front matter; Thurston — The Geometry and Topolo; Thurston — The Geometry and Topolo"
---
3.5. THE DEVELOPING MAP.
continuation of φ1 along α is of the form γ ◦φi, where γ ∈G. Hence, φ1 can be
analytically continued along every path in M. It follows immediately that there is
a global analytic continuation of φ1 deﬁned on the universal cover of M. (Use the
deﬁnition of the universal cover as a quotient space of the paths in M.) This map,
D : ˜
M →X,
is called the developing map. D is a local (G, X)-homeomorphism (i.e., it is an im-
mersion inducing the (G, X)-structure on ˜
M.) D is clearly unique up to composition
3.13
with elements of G.
Although G acts transitively on X in the cases of primary interest, this condition
is not necessary for the deﬁnition of D. For example, if G is the trivial group and
X is closed then closed (G, X)-manifolds are precisely the ﬁnite-sheeted covers of X,
and D is the covering projection.
From this uniqueness property of D, we have in particular that for any covering
transformation Tα of ˜
M over M, there is some (unique) element gα ∈G such that
D ◦Tα = gα ◦D.
Since D ◦Tα ◦Tβ = gα ◦D ◦Tβ = gα ◦gβ ◦D it follows that the correspondence
H : α 7→gα
is a homomorphism, called the holonomy of M.
In general, the holonomy of M need not determine the (G, X)-structure on M,
but there is an important special case in which it does.
Definition. M is a complete (G, X)-manifold if D : ˜
M →X is a covering map.
(In particular, if X is simply-connected, this means D is a homeomorphism.)
If X is similarly connected, then any complete (G, X)-manifold M may easily be
reconstructed from the image Γ = H(π1(M)) of the holonomy, as the quotient space
X/Γ.
Here is a useful suﬃcient condition for completeness.
Proposition 3.6. Let G be a group of analytic diﬀeomorphisms acting transi-
tively on a manifold X, such that for any x ∈X, the isotropy group Gx of x is
compact. Then every closed (G, X)-manifold M is complete.
Proof. Let Q be any positive deﬁnite on the tangent space Tx(X) of X at some
point x. Average the set of transforms g(Q), g ∈Gx, using Haar measure, to obtain
a quadratic form on Tx(X) which is invariant under Gx. Deﬁne a Riemannian metric
3.14
(ds2)y = g(Q) on X, where g ∈G is any element taking x to y. This deﬁnition
is independent of the choice of g, and the resulting Riemannian metric is invariant
under G.
Thurston — The Geometry and Topology of 3-Manifolds
35
