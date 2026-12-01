---
doc_id: arxiv-math-ph-0202018v1
doc_title: "arXiv:math-ph/0202018v1 13 Feb 2002"
section_id: sec-001-1-introduction
section_title: "Introduction"
section_number: 1
pages: 1-3
source_pdf: arxiv-math-ph-0202018v1.pdf
source_sha256: 4546c8d54c10b8aa
toc_source: inferred
---
Let G be a graph and c a nonnegative weight function on the edges of G deﬁning the
edge conductances. We deﬁne the Laplacian operator ∆ : C|G| → C|G| by
∆ f (u) =
∑
w∼u
c(uw)(f (u) − f (w))
where the sum is over vertices w adjacent to u. This is one of the most basic and useful
operators on G.
On the superposition of G and its planar dual G∗, we can deﬁne another operator,
the ¯∂ operator, which deﬁnes “discrete analytic functions” (tho se which satisfy ¯∂f = 0).
In fact we will deﬁne ¯∂ on more general bipartite planar graphs, see section 3 below .
In the form we use here the deﬁnition comes from a statistical mechanics model, the
dimer model: the determinant of the ¯∂ operator is the partition function of the dimer
model (see section 10).
We show that under a certain geometric condition, called iso radiality, on the em-
bedding of a planar graph, the local structure of these two op erators ∆ and ¯∂ takes on a
surprising simplicity. In particular one can write down exp licitly the determinants and
inverses of these operators, which only depend on local quan tities: the determinants
∗ Laboratoire de Math´ ematiques UMR 8628 du CNRS, Bˆ at 425, Universit´ e Paris-Sud, 91405 Orsay, France.
only depend on the edge weights (not the combinatorics) and t he value of the inverse
on two vertices v1, v2 only depends on a path between the vertices.
In particular for the determinants we have the following res ults. For the deﬁnitions
see below.
Theorem 1.1 Let GT be an isoradial embedding of a periodic planar graph and c the
associated weight function (giving the conductances on the edges). Then the logarithm
of the normalized determinant of the Laplacian is
log det1∆ = 1
N
∑
edges e
π
(
L(θ) + L( π
2 − θ)
)
+ 2θ
π log tan θ,
where N is the number of vertices in a fundamental domain, the sum is o ver the set of
edges in a fundamental domain, c(e) = tan( θ(e)) and L is the Lobachevsky function,
L(x) = −
∫ x
0
log 2 sin tdt. (1)
The determinant of the Laplacian is useful since it computes the partition function
for several other statistical mechancial models, among the m the spanning tree model
(see e.g. [1]) and the discrete Gaussian free ﬁeld. For the ¯∂ operator we have
Theorem 1.2 Let GD be an isoradial embedding of a periodic bipartite planar gra ph
and ν the associated weight function on edges. Then the normalized determinant of the
discrete ¯∂ operator satisﬁes
log det1 ¯∂ = 1
N
∑
edges e
1
π L(θ) + θ
π log 2 sin θ,
where ν(e) = 2 sin θ(e), N is the number of vertices in a fundamental domain, and the
sum is over the edges in a fundamental domain.
For results on and explicit expressions for the inverses of t hese operators, see The-
orems 4.2 and 7.1 below.
Similar statements can be made for nonperiodic graphs, on co ndition that the
right-hand sides makes sense; for this one needs a unique erg odicity assumption on the
translation action on the graph. We will restrict ourselves to periodic cases here.
To a graph GD with critical weight function ν as in Theorem 1.2 is naturally as-
sociated a 3-dimensional ideal hyperbolic polyhedron (wit h inﬁnitely many vertices):
it is the polyhedron P in the upper-half space model of H3 whose vertices are those
of G∗
D, the dual graph of GD. We give a geometric realization of a discrete analytic
function as a deformation of the associated embedding of the graph, alternatively as a
deformation of P . Furthermore there is a relation between the above determin ants and
the volume of the polyhedra, which identiﬁes the entropy of t he corresponding dimer
model to the volume, and the mean energy to the mean curvature .
These results were inspired by the work of and discussions wi th Christian Mercat
[10] who used isoradial embeddings (“critical” embeddings in his terminology) in the
study of discrete analytic functions and the Ising model. Is oradial embeddings appar-
ently ﬁrst appeared in the work of Duﬃn [5]. Our deﬁnition of “ elementary” harmonic
functions, see section 9, also appeared independently in [1 1], where a more detailed
study of these functions is undertaken.
The outline of the paper is as follows.
2
• Section 2. We deﬁne “isoradial” embeddings and critical wei ght functions for
planar graphs.
• Section 3. We deﬁne the ¯∂ operator, discrete analytic functions, and show in what
sense they give perturbations of the embedding. We also prov e the existence,
unicity and asymptotics of the inverse ¯∂−1, as well as giving an explicit local
formula.
• Section 5. We deﬁne the normalized determinant det 1 ¯∂ and prove Theorem 1.2.
• Section 6. We point out the relation between the Laplacian an d our ¯∂ operator
in the case of graphs GT .
• Section 7. We compute the Green’s function on GT and its asymptotics.
• Section 8. We prove that the set of isoradial embeddings of a g raph is convex (and
usually inﬁnite dimensional), and log det 1 ∆ and log det 1 ¯∂ are concave functions
on it.
• Section 9. We discuss a general construction of discrete ana lytic and discrete
harmonic functions on critical graphs.
• Section 10. We discuss connections between the ¯∂ operator and the dimer model.
Here we relate the volume and mean curvature of the polyhedro n P with the
entropy and mean energy of the dimer model.
