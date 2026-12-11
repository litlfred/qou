---
doc_id: arxiv-1107.5588v2
doc_title: "Dimers and cluster integrable systems"
section_id: sec-040-33-the-classical-hamiltonians-commute
section_title: "The classical Hamiltonians commute"
section_number: 3.3
pages: 30-33
source_pdf: arxiv-1107.5588v2.pdf
source_sha256: 7117944a18d0e833
toc_source: outline
doc_brief: "Dimers and cluster integrable systems — We show that the dimer model on a bipartite graph Γ on a torus gi ves rise to a quantum integrable system of special type, which we call a cluster integrable"
---
A minimal bipartite graph on a torus provides an algebraic integrable s ystem:
Theorem 3.7. Let Γ be a minimal bipartite graph on a torus T. Then
i) The Hamiltonians Hα;a commute under the Poisson bracket on LΓ .
ii) The Hamiltonians are independent and their number is the half of the dimension
of the generic symplectic leaf.
The part i) of Theorem 3.7 is proved in Section 3.3. The number of Hamilt onians is
counted in Section 3.7, based on the results of Section 3.6. Finally, th e independence of
Hamiltonians is proved in Section 7.4.
The quantum version of our integrable system is established in Sectio n 4.3. The key
point is that the classical Hamiltonians are Laurent polynomials in any c oordinate system
related to a minimal bipartite graph on the torus, and thus admit a na tural upgrade to
elements of the corresponding quantum tori. The claim that they co mmute follows then
immediately from the combinatorial proof of commutativity of the cla ssical Hamiltonians
given below. We also need the independence of the classical Hamiltonia ns, proved in
Section 7.4.
Section 5 is totaly independent: it neither relies on nor used in the pro of of integrability.
Section 6 is not used in the proof of integrability. It discusses more s peciﬁc discrete cluster
integrable systems, assuming Theorem 3.7.
Proof of part i) Take a pair of matchings (M1,M 2) on Γ. Let us assign to them another
pair of matchings ( ~M1,~M2) on Γ. Observe that [ M1]− [M2] is a 1-cycle. It is a disjoint
union of
1. homologically trivial loops,
2. homologically non-trivial loops,
3. edges shared by both matchings.
30
For every edge E of each homologically trivial loop we switch the label of E: if E belongs
to a matching M1 (respectively M2), we declare that it will belong to a matching ~M2
(respectively ~M1). For all other edges we keep their labels intact. Denote by µi and ~µi
the homology classes of the cycles [ Mi]−Φα and [~Mi]−Φα. Clearly ( ~~M1,~~M2) = (M1,M 2).
We use a shorthand ε(∗,∗) for ε(∗,∗) ˆSΓ .
Lemma 3.8. One has
ε(µ1,µ 2) +ε(~µ1,~µ2) = 0. (25)
Proof. We use a local calculation of the Poisson bracket on LΓ given in Section 8. Let us
write (25) as a sum of the local contributions corresponding to the vertices v of Γ, and
break it in three pieces as follows:
ε(µ1,µ 2) +ε(~µ1,~µ2) = (
∑
v∈E1
+
∑
v∈E2
+
∑
v∈E3
)
(
δv(µ1,µ 2) +δv(~µ1,~µ2)
)
.
HereE1 (respectivelyE2 andE3) is the set of vertices which belongs to the homologically
trivial loops (respectively homologically non-trivial loops, double edg es).
Then for any v∈E 1 we have δv(µ1,µ 2) +δv(~µ1,~µ2) = 0 since the elements lv(µ1)∈ Av
provided by µi by the very construction coincides with the element lv(~µ2), and similarly
lv(µ2) = lv(~µ1). So the ﬁrst sum is zero since it is a sum of zeros.
The third sum is also a sum of zeros. Indeed, the contribution of the matchings M1
and M2 at every vertex v∈E 3 is the same, so the local pairing vanishes by the skew
symmetry.
It remains to prove that
∑
v∈E2
(
δv(µ1,µ 2) +δv(~µ1,~µ2)
)
= 0.
Let γ be an oriented loop on Γ. We deﬁne the bendingbv(γ;ϕ) of the function ϕ at a
vertexv of γ as
bv(γ;ϕ) =
∑
E∈Rv
ϕ(E)−
∑
E∈Lv
ϕ(E)∈ R.
Here Rv (respectively Lv) is the set of all edges sharing the vertex v which are on the
right (respectively left) of the path γ, following the direction of the path γ. Lemma 3.8
now follows from Lemma 3.9 below.
Recall the set X of circular-order-preserving maps from the zig-zag paths to R/Z.
Lemma 3.9. There is an α∈ X such that the corresponding function ϕα satisﬁes, for
any simple topologically nontrivial loop γ,
∑
v∈γ
bv(γ;ϕα) = 0.
31
Proof. On a Euclidean torus, a simple closed polygonal curve which is not null-h omotopic
has the property that its net curvature is zero, where the net cu rvature is the total amount
of left turning minus right turning. This fact can be seen by taking an isotopy of the curve
to a straight geodesic through a family of simple polygonal curves; t he total curvature is
an integer multiple of 2 π but changes continuously under the isotopy, and for a geodesic
it is zero.
A map α∈X allows us to draw our graph Γ on a Euclidean torus in such a way that
bv(γ,ϕα) is (with a small proviso) the net curvature of γ at vertexv. This is accomplished
as follows. To each edge E, recall that αr,αl are the angles of the strands crossing E.
We deﬁne a 1-cochain f by f (E) = eiαl +eiαr . We have df = 0, since strands cross two
edges of every face, once with each orientation. Thus there is a mu ltivalued functionF on
vertices of Γ, which is locally well deﬁned but has additive periods ω1,ω 2 for the generators
of H1(S). Extending F linearly over the edges gives a map from Γ to a Euclidean torus
C/⟨ω1,ω 2⟩. Locally, to each edge we are associating a Euclidean rhombus with ve rtices
z,z +eiαl,z +eiαl +eiαr,z +eiαr , where z is determined by F ; the edge E runs from z to
z +eiαl +eiαr , and the vertices z +eiαl,z +eiαr are the centers of the faces adjacent to
E. These rhombi are glued edge to edge to form a Euclidean torus (po ssibly with conical
singularities).
If for each E the angle ϕ(E) = αr−αl is less than π, then the rhombi are positively
oriented and, by Lemma 3.3, the total angle at each vertex is 2 π and our Euclidean surface
is smooth, that is, has no singularities. If a rhombus for edge E, connecting vertices v,v ′,
has angle larger than π, by Lemma 3.3 it will be the only rhombus at v or v′ with this
property. Hence the singularities in our Euclidean structure are fo lds, as shown in Figure
17, and are separated from each other.
It remains to check that if γ contains a vertex v which has a singularity then it is still
true thatbv(γ,ϕ ) measures the net curvature of γ atv. If γ passes throughv but not along
edge E this is trivially true. In the remaining case, γ contains edge E =vv ′: suppose γ
contains consecutive vertices v1,v,v ′,v 2 in order. Then it is straightforward to check that
the sum of the curvature contributions at v and v′ equals the change in Euclidean angle
of the edge v1v to the edge v′v2. In all cases therefore bv is the net curvature of γ, which
is zero.
Figure 17:
32
The part i) of Theorem 3.7 follows immediately from Lemma 3.8. Indeed, the sum
calculating the Poisson bracket of two Hamiltonians can be presente d as a sum of contri-
butions (25). The part i) of Theorem 3.7 is proved. □
