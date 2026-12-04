---
doc_id: arxiv-1501.00855v1
doc_title: "Closure constraints for hyperbolic tetrahedra"
section_id: sec-000-introduction
section_title: "Introduction"
section_number: null
pages: 1-3
source_pdf: arxiv-1501.00855v1.pdf
source_sha256: f5da871cbb1c94a1
toc_source: outline
doc_brief: "Closure constraints for hyperbolic tetrahedra — 19 sections: Front matter; Introduction; I The flat tetrahedron from normal"
---
We investigate the characterization of a hyperbolic tetrahedron (embedded in a homogeneous hyperbolic space,
with constant negative curvature) through four group variables interpreted as the respective “normals” to its four
triangular faces and related by closure constraints. The main purpose of this study is its application to loop quantum
gravity with a non-vanishing cosmological constant and the generalization of its associated twisted geometries to the
hyperbolic case.
Indeed, loop quantum gravity oﬀers a non-perturbative framework for a canonical quantization of general relativity
(for a review, see [1, 2]). Its quantum states of geometry are the spin network states and can be understood as
the quantization of twisted geometries. These are a generalization of Regge geometries allowing for torsion (which
encodes extrinsic curvature in the context of loop quantum gravity) introduced by Freidel & Speziale [3] and then
further developed as the natural geometrical interpretation of loop quantum gravity [4–7]. They can be understood as
patchwork of ﬂat polyhedra, individually embedded in ﬂat 3d space, glued together through area matching conditions
across their triangular faces but without face shape matching. Mathematically, given a ﬁxed (oriented) graph (deﬁned
combinatorially), we consider the symplectic reduction T∗SU(2)×E//SU(2)V with one copy of T∗SU(2) on each edge
and one gauge invariance imposed at each node or vertex of the graph. The gauge invariance at each vertex is imposed
by closure constraints, which in turn ensure the existence of a ﬂat convex polyhedron dual to the vertex, uniquely
determined by the T∗SU(2) elements living on the edges incident to that vertex. These structures are illustrated in
ﬁg.1.
The goal is to study the generalization of this setting to curved polyhedra, individually embedded in a hyperbolic
space of given constant curvature. The main purpose is to understand how to account for a non-vanishing cosmological
constant in the loop quantum gravity formalism, but it can also be considered as a ﬁrst step towards understanding
the emergence of curvature in the coarse-graining of spin network states.
So taking into account the cosmological constant in loop quantum gravity is a central issue. At the classical
level, Λ is simply taken into account by a volume term in the Hamiltonian constraint, while it does not aﬀect the
local (Lorentz) gauge invariance. Nevertheless, based on the extensive work on 3d quantum gravity, the persistent
relation between gravity and Chern-Simons theories, the spinfoam quantization of 4d BF theory and the asymptotics
of spinfoam amplitude, it has been conjectured that the cosmological constant Λ should also enter the kinematics of
the theory at the quantum level through a quantum deformation of the local Lorentz group or of the local SU(2)
gauge group.
∗Electronic address: christoph.charles@ens-lyon.fr
†Electronic address: etera.livine@ens-lyon.fr
arXiv:1501.00855v1  [gr-qc]  5 Jan 2015
a
b
c
d
h
h
h
h
ad
ab
dc
cb
va
1
vd
1
va
2
vb
1
FIG. 1: The discrete setting of loop quantum gravity on a ﬁxed graph: each edge end carries a spinor in C2, which deﬁnes a
vector in R3, and each edge carries a group element in SU(2) mapping one vector onto the other by a 3d rotation; this can
be mapped onto a dual twisted geometry with convex polyhedra dual to each node and glued by area matching constraints
through each edge.
In the 3d case, the resulting q-deformation of the corresponding Lorentz group is very well understood from the
canonical point of view in the combinatorial quantization framework for Chern-Simons theory [8–10] and from the
path integral perspective both from the Chern-Simons quantization [11] and the Turaev-Viro spinfoam model [12] with
the asymptotics of the q-deformed{6j}-symbols [13]. From the canonical perspective of loop quantum gravity, which
is subtlety diﬀerent from the Chern-Simons theory, this issue is not entirely settled despite some recent interesting
eﬀorts [14, 15] and [16–19].
For instance, a deformed phase space for loop quantum gravity on ﬁxed graphs has been introduced in [17] by
switching T∗SU(2) for SL(2, C) and deﬁning a braided action of SU(2) at the graph’s nodes. In three space-time
dimensions, it has been proved that this deformed phase space (for 3-valent graphs) provided with suitable gauge-
invariant ﬂatness constraints can be given a geometrical interpretation as equivalent to the data of hyperbolic triangles
glued together as a 2d surface embedded in the three-dimensional (upper) hyperboloid SO(3, 1)/SO(3) of unit time-like
vectors in the (3+1)d Minkowski space. The objective is to extend such a construction to the 4d case.
This requires understanding how the (q-)deformed closure constraints, encoding the (braided) action of the SU(2)
gauge group at the graph’s nodes, can be interpreted as ensuring the existence of a hyperbolic polyhedron dual to
the node. In this paper, we focus on the simplest case of a 4-valent node and the deﬁnition of the dual hyperbolic
tetrahedron.
In the standard case, considering a 4-valent node, a vector ⃗Ni∈ R3∼ su(2), living in the ﬂat 3d Euclidean space
identiﬁed to the su(2) Lie algebra, is associated to each edge attached to the node and labeled by a = 1..4. Then we
impose the following very simple closure constraints at the node:
4∑
a=1
− →Na =− →0 . (1)
On the one hand, the geometrical interpretation is provided by Minkowski’s theorem: there exists a unique (convex)
tetrahedron such that the ⃗Na are the normal vectors of its four triangular faces, that is their norm is the area of the
corresponding triangle while their direction is orthogonal to the triangle’s plane. This actually applies to an arbitrary
number of faces and arbitrary convex polyhedra (see [20, 21]). On the other hand, we use the Poisson brackets
inherited from the T∗SU(2) structure
{Ni
a,N j
a} =ϵijkNk
a , (2)
and the brackets with the closure constraints, or Gauss law in the context of loop gravity, generate the SU(2) action
imposing the gauge invariance at the node. The challenge is to extend this construction to hyperbolic tetrahedra.
From the analysis of the deformed phase space introduced in [17], based on replacingT∗SU(2) by SL(2, C) and using
the Poisson bracket deﬁned by the classical r-matrix of sl(2, C), vectors ⃗N of R3 were replaced by (lower) triangular
2×2 matrices 𝓁:
𝓁 =
(
λ 0
z λ−1
)
∈ SB(2, C), (3)
endowed with a non-canonical Poisson bracket deﬁned in terms of a deformation parameter κ> 0:
{λ,z} = iκ
2 λz, {λ, ¯z} =−iκ
2 λ¯z, {z, ¯z} =iκ(λ2−λ−2), (4)
and a mapping to 3-vectors ⃗T = (2κ)−1 Tr𝓁𝓁†⃗ σby projecting on the Pauli matrices σa. The proposed Gauss law,
generating the (braided) SU(2) action, is then simply𝓁1..𝓁4 = I, where the abelian sum of the standard ﬂat case is now
replaced by the non-abelian group product. We recover all the classical setting as κ→ 0. This leads to the natural
question whether this deformed Gauss law can be interpreted as a closure constraint for hyperbolic tetrahedra.
In this context, our investigation led us to consider two closure constraints, both rather natural but algebraically
quite diﬀerent:
• A compact closure constraint H1..H4 = I in terms of SU(2) group elements Hi∈ SU(2):
Each Hi associated to a hyperbolic triangle comes naturally when composing the boosts around the triangle
embedded in the hyperboloid SL(2 , C)/SU(2) and turns out to deﬁne a straightforward “normal rotation” to
the hyperbolic triangle. Indeed the rotation angle gives exactly the triangle area (up to the curvature radius of
the hyperboloid) and the axis of rotation is orthogonal to the triangle’s plane (suitably transported parallelly).
• A non-compact closure constraint L1..L4 = I in terms of triangular matrices Li∈ SB(2, C):
Exploiting that SB(2, C) deﬁnes a section of the quotient SL(2 , C)/SU(2), each Li corresponds to a suitable
composition of boosts around two edges of the triangle, similarly to the usual wedge product (or vector product)
of two edge vectors in R3 deﬁning the normal vector of a ﬂat triangle. This proposal seems to ﬁt best with the
deformed phase space and symplectic structure deﬁned in [17, 19]
We will prove in this paper how both sets of closure constraint lead to the existence of a unique corresponding
hyperbolic tetrahedron. These two closure constraints clearly reﬂect two dual points of view on the hyperboloid
realized as the quotient SL(2, C)/SU(2), the ﬁrst focusing on the stabilizer group SU(2) and the second focusing on
the coset itself parametrized as a group.
In a ﬁrst section, we will review in details the case of the ﬂat tetrahedron, the closure constraints and a proof that
determine a unique dual tetrahedron. Section II tackles the algebraic description of a hyperbolic triangle, embedded
in the 3d hyperboloid SL(2 , C)/SU(2). The third section deals with the analysis of the compact closure constraint
while the fourth section investigates the non-compact closure constraint. We will conclude with a discussion of the
advantages and shortcomings of these two closure constraints and their application to loop quantum gravity with a
cosmological constant.
During the ﬁnal editing stage of the present short article, we became aware of a new very interesting work [22]
by Haggard and al., developed parallely to our own investigation. Although their approach is not the same, there
seems to be some non-trivial overlap, especially on the introduction of a compact closure constraint for the hyperbolic
tetrahedron. We nevertheless seem to be investigating rather complementary aspects of discrete hyperbolic geometry,
and we recommend [22] to the reader interested by the relation between loop quantum gravity with a cosmological
constant and SL(2, C) Chern-Simons theory.
