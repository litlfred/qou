---
doc_id: arxiv-1001.0586v3
doc_title: "Dense Crystalline Dimer Packings of Regular Tetrahedra Elizabeth R. Chen ∗"
section_id: sec-003-b-three-parameter-family
section_title: "B Three-parameter family"
section_number: null
pages: 3-5
source_pdf: arxiv-1001.0586v3.pdf
source_sha256: d04fd8d4f8c696ae
toc_source: outline
doc_brief: "Dense Crystalline Dimer Packings of Regular Tetrahedra Elizabeth R. Chen ∗ — 15 sections: Front matter; I Introduction; II Analytical construction"
---
In order to verify that the dimers of a double dimer conﬁguration are not overlapping (i.e.
that it is a packing), intersections of dimers with their neighbors are studied. It is suﬃcient
to consider the dimer at the origin:
Lemma 1. The space group of a double dimer conﬁguration acts transitively on the dimers.
Proof. The inversion x↦→d +a−x maps positive dimers to negative dimers.
Intersections can occur between three types of simplices forming the surface of a dimer:
triangular faces, edges, and vertices. Given two simplices, we say the incidence condition
for these simplices holds if their intersection is non-empty. Incidence conditions are of either
face-to-face, face-to-edge, face-to-vertex, edge-to-edge, edge-to-vertex or vertex-to-vertex
type.
Next, we replace the simplices by aﬃne subspaces and use the notation V [p] ={p} to
be the vertex p, E[p,q ] ={p +κ(q−p) : κ∈ R } to be the line containing the edge from
p to q, and F [p,q,r ] ={p +κ(q−p) +λ(r−p) : κ,λ∈ R } to be the plane containing the
triangular face spanned by p, q, and r. We say the linear incidence condition holds if the
intersection of two aﬃne subspaces is non-empty. In the following we will consider linear
incidence conditions only. They are easier to handle analytically and can, in certain cases,
be used as suﬃcient conditions for the absence of overlaps.
Lemma 2. Given the nine linear incidence conditions
G+
a : F [o,p,q ]∩ (d−F [o,p,q ] +a)⁄=∅,
G+
b : F [o,q,r ]∩ (d−F [o,q,r ] +b)⁄=∅,
G+
c : F [o,r,p ]∩ (d−F [o,r,p ] +c)⁄=∅,
G+
a+b+c : F [o,r,p ]∩ (d−F [o,r,p ] +a +b +c)⁄=∅,
G−
a : F [s,r,q ]∩ (d−F [s,r,q ]−a)⁄=∅,
G−
b : F [s,p,r ]∩ (d−F [s,p,r ]−b)⁄=∅,
G−
c : F [s,q,p ]∩ (d−F [s,q,p ]−c)⁄=∅,
G−
a+b+c : F [s,q,p ]∩ (d−F [s,q,p ]−a−b−c)⁄=∅,
Ga+b : E[o,q ]∩ (E[s,r ] +a +b)⁄=∅,
(3)
the collection P′ = {p ∈ P: the conditions G±
a, G±
b, G±
c, G±
a+b+c, Ga+b hold} is a three-
dimensional linear space.
Proof. The nine linear incidence conditions are suﬃcient for the statement that the dimer
at the origin is not overlapping with the neighbors at d±a,d±b,d±c,d± (a +b +c), and
±(a +b). Note that L+ is invariant under inversion at the origin, so that we do not have to
consider the neighbors at +(a +b) and−(a +b) separately.
Since the planes involved in the face-to-face condition G+
a are parallel, they coincide if
they are incident, so we can alternatively write G+
a as an equation:
G+
a : 2 o +κ(p−o) +λ(q−o) =d +a (4)
with parameters κ,λ∈ R . This equation is a vector equation and thus there is one scalar
equation for each of its three components. Two of the scalar equations are used to eliminate
κ and λ. The remaining scalar equation is a single linear constraint for the components
of the vectors d and a. Similar constraints are obtained for the seven other face-to-face
conditions. The edge-to-edge condition Ga+b corresponds to the equation
Ga+b : o +µ(q−o) =s +ν(r−s) +a +b (5)
with parameters µ,ν ∈ R . Again, a single linear constraint for the components of the
vectors a and b is obtained. The system of linear constraints turns out to have rank 9, so
the dimension of the space of double dimer conﬁgurations P is reduced from 12 to 3. With
the new scalar parameters u, v, w, the lattice vectors and the oﬀset vector can be written
as
a =
⟨ 27
10 +u, 21
20−v,− 3
20 + 2u +v
⟩
,
b =
⟨
− 3
10−u, 51
20 +v, 27
20− 2u−v
⟩
,
c =
⟨ 129
160−u + 2v + 2w,− 237
320 + 1
2u−v + 3w, 753
320 + 1
2u−v +w
⟩
,
d =
⟨ 1
10 +u,− 1
20 +u +v,− 1
20 +u−v
⟩
.
(6)
Remark 1. (i) The eight face-to-face incidence conditions are important for dense packings,
because the corresponding faces are parallel and therefore can be matched perfectly.
(ii) The face-to-face constraints imposed by G+
a+b+c and G−
a+b+c involve the faces spanned
byo,r,p ands,q,p, respectively. We balance the constraints with an opposing edge-to-edge
constraint with the neighbors at±(a +b) on the ‘opposite’ edge spanned by o,q ands,r in
the form of the incidence condition Ga+b.
