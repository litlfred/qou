---
doc_id: arxiv-1001.0586v3
doc_title: "Dense Crystalline Dimer Packings of Regular Tetrahedra Elizabeth R. Chen ∗"
section_id: sec-004-c-restricted-parameter-space
section_title: "C Restricted parameter space"
section_number: null
pages: 5-7
source_pdf: arxiv-1001.0586v3.pdf
source_sha256: d04fd8d4f8c696ae
toc_source: outline
doc_brief: "Dense Crystalline Dimer Packings of Regular Tetrahedra Elizabeth R. Chen ∗ — 15 sections: Front matter; I Introduction; II Analytical construction"
---
We now specify a subset P′′⊂P ′ of the three-parameter space that consists of double
dimer packings only, and we later optimize density over this subset.
Lemma 3. Consider the restricted parameter space
P′′ =
{
⟨u,v,w⟩∈P ′ :
⏐⏐ 1
2u + 2v
⏐⏐≤ 33
320 +w ∧ |v|≤ 3
64−w
}
, (7)
where⟨u,v,w⟩ is the parameterization in (6). Each double dimer conﬁguration p∈P ′′ is a
packing.
Proof. Since double dimer packings are transitive, it is suﬃcient to look for overlaps of
+F2 only. We write a positive dimer as + F2 +naa +nbb +ncc and a negative dimer as
d− F2 +naa +nbb +ncc. The ﬁrst part of the proof shows that we only need to consider
the 26 neighbors with −1≤ na,nb,nc≤ 1 when looking for overlaps. Note that P′′ has
the shape of a sheared tetrahedron with the four vertices e1,2 = ⟨±3/10, 0, +3/64⟩ and
e3,4 =⟨∓3/5,±3/20,−33/320⟩. We verify that for each conﬁguration corresponding to one
of the four extremal points ej, the plane a + R b + R c separates +F2 from +F2 + 2a and
the plane d/2 +a + R b + R c separates +F2 from d− F2 + 2a. This shows that na≤ 1. By
similar arguments we get na≥− 1 and −1≤ nb,nc≤ 1. Since a, b, c are linear in u, v,
w andP′′ is convex, the separating planes and the restrictions −1≤ na,nb,nc≤ 1 remain
valid for every double dimer conﬁguration in P′′.
By construction ofP′ in Lemma 2 we know that the ten dimers d− F2±a, d− F2±b,
d−F2±c,d−F2±(a+b+c), +F2±(a+b) do not overlap with +F2. Next, we ﬁnd that the
dimers +F2 andd−F2 +a +b−c are separated by the plane F [o,p,q ] for any conﬁguration
inP′′. We ﬁnd similar planes for d− F2 +a−b +c, d− F2−a +b +c, d− F2−a−b +c,
d− F2−a +b−c, and d− F2 +a−b−c, which shows that these six dimers cannot overlap
with +F2. Finally note that pairs of positive neighbors are related by inversion symmetry.
These considerations reduce the number of neighbors that have to be checked from 26 to
ﬁve. The remaining ones are: + F2 +b+c, +F2 +c+a, +F2 +a−b, +F2 +b−c, +F2 +c−a.
Consider the linear edge-to-edge and vertex-to-vertex incidence conditions
Hb+c : E[o,r ]∩ (E[s,p ] +b +c)⁄=∅,
Hc+a : E[o,p ]∩ (E[s,q ] +c +a)⁄=∅,
Ha−b : V [p]∩ (E[r,q ] +a−b)⁄=∅,
Hb−c : V [q]∩ (F [s,p,r ] +b−c)⁄=∅,
Hc−a : V [r]∩ (F [o,q,p ] +c−a)⁄=∅.
(8)
Similar to the linear incidence conditions in Lemma 2, the conditions Hb+c, Hc+a, Hb−c,
Hc−a can be written as four linear constraints for the parameters u,v,w, which correspond
to four boundary planes. Each of the planes separates P′ into two half-spaces. Overlaps can
only appear in one of the half-spaces, and the half-spaces that are free from overlaps are:
Hb+c : + 1
2u + 2v−w≤ 33
320,
Hc+a : − 1
2u− 2v−w≤ 33
320,
Hb−c : −v +w≤ 3
64,
Hc−a : + v +w≤ 3
64.
(9)
The intersection of the four half-spaces is the restricted parameter space P′′.
The condition Ha−b is diﬀerent from the other ones, since it is a vertex-to-edge condition.
It is true if and only if both vertex-to-face conditions V [p]∩ (F [o,r,q ] +a−b)⁄=∅ and
V [p]∩ (F [s,r,q ] +a−b)⁄=∅ are true. We calculate the region of parameter space that is
free from overlap using the half-spaces for these two conditions:
Ha−b : −u≤ 0 ∧ +u≤ 0, (10)
which covers all ofP′. Hence, the vertex V [p] can be incident to the edge E[r,q ] only along
the central plane u = 0, and Ha−b is never needed to prevent overlaps within P′.
Lemma 4. The collectionP′′ contains exactly two maximal density packings with density
4000
4671. The packings are related by a crystallographic symmetry operation.
Proof. The unit cell volume as a function of the parameters ⟨u,v,w⟩,
V =|det[a +b,b +c,c +a]| = 9
25(117 + 60u2− 80uv− 80v2), (11)
is a hyperbolic paraboloid with saddle point at u =v = 0. The parameters ⟨u,v,w⟩ can be
chosen such that V does not depend on w, which means packings corresponding to the line
⟨0, 0,w⟩ are related by a lattice shear. Surfaces of equal volume are hyperbolic cylinders.
The extrema of V|P ′′ are taken on the boundary. We ﬁnd that the densest packings are
located on the maximal lines :
Hb+c∧ Hc−a : + 3
320⟨2, 5, 0⟩ + 1
6u⟨6,−1, +1⟩,
Hb−c∧ Hc+a : − 3
320⟨2, 5, 0⟩ + 1
6u⟨6,−1,−1⟩. (12)
Maximizing the packing density φ = 2 U/V with the tetrahedron volume U =
1
6|det[o−p,o−q,o−r]| = 9 along the maximal lines yields φ = 4000
4671 and two optimal
points:
⟨u±,v±,w±⟩ =± 3
320⟨2, 5, 0⟩. (13)
It can be shown that for two packings with parameters ⟨u,v,w⟩ and⟨¯u, ¯v, ¯w⟩ related by
⟨¯u, ¯v, ¯w⟩ =⟨−u,−v,w⟩ there exists a direct isometry
T = 1
3


+1 −2 −2
−2 −2 +1
−2 +1 −2

 (14)
that symmetrically maps the lattice vectors Ta =−¯b, Tb =−¯a, Tc =−¯c, Td = ¯d and the
vertices of the dimers To = ¯s, Tp = ¯p, Tq = ¯r, Tr = ¯q, Ts = ¯o. In particular, T maps the
optimal points onto each other.
