---
doc_id: arxiv-1501.00855v1
doc_title: "Closure constraints for hyperbolic tetrahedra"
section_id: sec-010-a-closure-constraint-for-the-normal-rotations
section_title: "A Closure constraint for the normal rotations"
section_number: null
pages: 14-15
source_pdf: arxiv-1501.00855v1.pdf
source_sha256: f5da871cbb1c94a1
toc_source: outline
doc_brief: "Closure constraints for hyperbolic tetrahedra — 19 sections: Front matter; Introduction; I The flat tetrahedron from normal"
---
After having studied in great details the algebra and geometry of the hyperbolic triangle embedded in the 3-
hyperboloidH3, we ﬁnally consider the tetrahedron in hyperbolic space. It is deﬁned by four points, a, b, c and d
(ﬁg.6), deﬁned by their respective triangular matrix 𝓁a,b,c,d describing their position on the hyperboloid.
a
b
c
d
FIG. 6: We consider a tetrahedron deﬁned by its four vertices.
We want to ﬁnd a closure constraint for this hyperbolic tetrahedron in terms of the triangle normals that we deﬁned
above. On such a tetrahedron, each edge carries a translation vector on the hyperboloid, deﬁned as a SB(2 , C) group
element, 𝓁ab =𝓁−1
a 𝓁b and so on. We Cartan-decompose each translation to in order to identify their pure boost and
rotation components, 𝓁ab =babhab. This requires choosing an orientation for all the edges. We ﬁx the orientation of
the tetrahedron by alphabetic order, so the edge ab is from a to b and so on. Switching the orientation of an edge
simply amounts of inverting the translation, which leads to switching the rotation to its inverse while the boost gets
braided:
𝓁ab =𝓁−1
a 𝓁b =babhab −→ 𝓁ba =𝓁−1
b 𝓁a =𝓁−1
ab = (h−1
abb−1
abhab)h−1
ab .
Here we will focus on the rotations and SU(2) holonomies, so it is enough to keep in mind that reversing the orientation
simply inverts the SU(2) group elements.
a
b
c
d
a
b
c
d
a
b
c
d
a
b
c
d
FIG. 7: We deﬁne the SU(2) holonomies around the four triangles. We root all of them at the reference point a, which means
that the holonomy of the fourth triangle must be parallel transported from point b to pointa. The SU(2) group elements along
the edges compensate and the product of the four holonomies is constrained to the identity.
Let us choose a point on the tetrahedron, for instance a. This reference point will be taken as the origin point,
or root, of the hyperbolic tetrahedron. Starting from this point, we consider the three triangles sharing this node,
(abc), (acd) and (adb), and we construct the three SU(2) holonomies deﬁning the normal rotations to these hyperbolic
triangles:
Habc = hach−1
bc h−1
ab =hachcbhba (51)
Hacd = hadh−1
cdh−1
ac
Hadb = habh−1
dbh−1
ad =habhbdh−1
ad ,
where we use the same convention for these three triangles as we have deﬁned in the previous section on hyperbolic
triangles, but for which we could easily switch orientation conventions without causing any issue. We ﬁnally introduce
the normal rotation to the fourth triangle ( bcd):
Hbcd =hbdh−1
cdh−1
bc . (52)
It satisﬁes a simple closure relation:
HadbHacdHabc =habHbcdh−1
ab , HadbHacdHabc
(
habH−1
bcdh−1
ab
)
= I (53)
The conjugation by the SU(2) group element hab ensures that the holonomy around the fourth triangle is rooted at
the same point a as the other holonomy, in order to guarantee the same transformations for all under global Lorentz
transformations. From the point of view of diﬀerential geometry, the holonomies are the discrete counterparts of
curvature and this closure relation is just Bianchi identity.
Finally, we have to settle the convention of “inward” vs “outward” normals to the triangles. Using the same
conventions and deﬁnitions for the triangles (abc), (acd) and (adb), as in the previous section on hyperbolic triangles.
The edge (ab) is deﬁned by the boost parameter ηab > 0 and boost direction ˆuab, and similarly for the edges (ac) and
(ad). Then the direction axis of the normal rotation Habc goes as ˆuab× ˆuac. Everything about orientations happens
exactly as in the ﬂat case. We choose the order of the points ( a,b,c,d ) such that (ˆuab× ˆuac)· ˆuad < 0. This ensures
that Habc, Hacd and Hadb do deﬁne the outward normals to the there hypberbolic triangle sharing the root point a.
Finally,Hbcd’s rotation axis goes along ˆubc× ˆubd, so thatH−1
bcd deﬁnes the outward normal to the fourth triangle (bcd).
We can therefore conclude that, assuming the orientation condition (ˆuab× ˆuac)· ˆuad < 0, our closure relation deﬁnes
an identity satisﬁed by the four outward normal rotations to the hyperbolic triangles forming the tetrahedron. If this
condition is not satisﬁed, we can simply swap the role of the points b and c and repeat the same procedure.
