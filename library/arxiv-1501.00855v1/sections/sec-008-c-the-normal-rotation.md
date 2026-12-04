---
doc_id: arxiv-1501.00855v1
doc_title: "Closure constraints for hyperbolic tetrahedra"
section_id: sec-008-c-the-normal-rotation
section_title: "C The normal rotation"
section_number: null
pages: 11-14
source_pdf: arxiv-1501.00855v1.pdf
source_sha256: f5da871cbb1c94a1
toc_source: outline
doc_brief: "Closure constraints for hyperbolic tetrahedra — 19 sections: Front matter; Introduction; I The flat tetrahedron from normal"
---
We have just constructed a holonomy H∈ SU(2) as the product of the group elements h1,2,3 around the triangle.
This will actually play the role of the normal to the hyperbolic triangle. Indeed, it has three main characteristics:
1. It is invariant under translation on the hyperboloid.
2. The rotation axis of H is truly the normal vector to the triangle (at the origin).
3. Its rotation angle is the deﬁcit angle of the triangle which, in hyperbolic geometry, is the area of the triangle
up a κ2 factor (that we have set to 1 for simplicity’s sake). Indeed triangle areas in hyperbolic geometry are
bounded and ideal triangles (with their three points sent to inﬁnity) have the maximal area of πκ2. This is very
diﬀerent from the ﬂat case, which have of course unbounded triangle areas.
Let us detail those claims. The ﬁrst statement reﬂects simply the fact that the construction of the three “translation
vectors”𝓁1,2,3 corresponding to the three triangle edges are invariant under translations of the three vertices:
𝓁a,b,c∈ SB(2, C)
L∈SB(2,C)
−→ L𝓁a,b,c∈ SB(2, C) = ⇒
⏐⏐⏐⏐⏐⏐
𝓁1 =𝓁−1
a 𝓁b −→ 𝓁1
𝓁2 =𝓁−1
a 𝓁c −→ 𝓁2
𝓁3 =𝓁−1
b 𝓁c −→ 𝓁3
. (40)
As a consequence, the SU(2) group elements h1,2,3, deﬁned from the Cartan decomposition of the 𝓁1,2,3 are also
invariant under global translation of the triangle. Let us point out that the group elements 𝓁1,2,3 and h1,2,3 are not
invariant under SU(2) rotations. Indeed considering the action of k∈ SU(2) on 𝓁a,b,c, we don’t directly a triangular
matrix, we have to correct the action by some SU(2) group elements on the right and we have to play around a little
bit to get a non-trivial action of rotations:
𝓁a,b,c
k∈SU(2)
−→ 𝓁(k)
a,b,c =k𝓁a,b,ck−1
a,b,c, with
{
𝓁(k)
a,b,c∈ SB(2, C),
ka,b,c∈ SU(2), =⇒
⏐⏐⏐⏐⏐⏐⏐
𝓁1 =𝓁−1
a 𝓁b −→ 𝓁(k)
1 =𝓁(k)−1
a 𝓁(k)
b =ka𝓁1k−1
b
𝓁2 =𝓁−1
a 𝓁c −→ 𝓁(k)
2 =ka𝓁2k−1
c
𝓁3 =𝓁−1
b 𝓁c −→ 𝓁(k)
3 =kb𝓁3k−1
c
This can be converted into laws of transformations of the boosts and SU(2) holonomies under rotations:
⏐⏐⏐⏐⏐⏐⏐
𝓁1 =b1h1 −→ 𝓁(k)
1 =ka𝓁1k−1
b = (kab1k−1
a ) (kah1k−1
b )
𝓁2 =b2h2 −→ 𝓁(k)
2 =ka𝓁2k−1
c = (kab2k−1
a ) (kah2k−1
c )
𝓁3 =b3h3 −→ 𝓁(k)
3 =kb𝓁3k−1
c = (kbb3k−1
b ) (kbh3k−1
c )
Finally,H = h2h−1
3 h1 gets mapped to H (k) = kaHk−1
a and is transformed by conjugation by the rotation ka (and
not the original rotation k) rooted at its origin point.
As for the geometrical interpretation of the holonomy H, and the related second and third properties listed above,
geometry, directions and angles are more easily seen in the pure boost representation using the Cartan decomposition.
Let us consider the triangle rooted at the origin Ma = I, taking 𝓁a = I and thus 𝓁b =𝓁1 and 𝓁c =𝓁2 for simplicity’s
sake. The two other vertices are then Mb =𝓁b𝓁†
b =𝓁1𝓁†
1 =B2
1 and Mc =𝓁c𝓁†
c =𝓁2𝓁†
2 =B2
2, and its third edge boost
is given by the closure relation B3 =B−1
1 B2H with H∈ SU(2). We parametrize these pure boosts by decomposing
them onto the Pauli matrices, keeping the indices implicit:
B = cosh η
2 + sinhη
2 ˆu·− →σ , η ≥ 0, ˆu∈S 2.
The boost parameters η1,2 give the (hyperbolic) length of the two edges connected to the origin, while the boost
directions ˆu1,2 are the tangent vectors to the triangle edges at the origin vertex. Similarly η3, deﬁned through
TrB2
3 = Trb2
3 = Tr𝓁3𝓁†
3, gives the hyperbolic length of the third edge.
We also parametrize the SU(2) group element H, in terms of its rotation angle θ and axis ˆv:
H = cos θ
2 +i sinθ
2 ˆv·− →σ , θ ∈ [0, 2π], ˆv∈S 2. (41)
Let us look at its product with an arbitrary boost B. Computing the trace of their product gives:
TrHB = coshη
2 cosθ
2 +i sinhη
2 sinθ
2 ˆu· ˆv, (42)
so we can extract the scalar product ˆu· ˆv from the imaginary part of this trace. Let us apply this to our three pure
boosts B1,2,3 related by the closure constraint relation B−1
2 B1B3 =H. This gives us directly the equalities:
⏐⏐⏐⏐⏐⏐
B2H = B1B3
HB−1
3 = B−1
2 B1
H−1B1 = H−1B2HB−1
3
(43)
Taking the trace of these matrix equalities and taking into account that pure boosts are Hermitian matrices and that
the trace of two pure boosts is thus real, we have:
ImTrH−1B1 = ImTrB2H = ImTrHB−1
3 = 0, (44)
thus implying that ˆv is orthogonal to all three boost directions ˆu1,2,3, or abusively that the rotation H is normal to
the three pure boosts B1,2,3. In particular, the rotation axis is collinear to the cross product ˆ u1× ˆu2 and the three
boost directions ˆu1,2,3 are co-planar. This could be also checked by a full explicit calculation from B−1
2 B1 =HB−1
3 ,
computing explicitly η3,θ and ˆu3, ˆv in terms of η1,2 and ˆu1,2:
coshη1
2 coshη2
2 − sinhη1
2 sinhη2
2 ˆu1· ˆu2 = cos θ
2 coshη3
2 (45)
sinhη1
2 sinhη2
2 ˆu1× ˆu2 = sin θ
2 coshη3
2 ˆv (46)
Taking into account that the η’s are all positive, the ﬁrst equation tells us that cos θ
2 is positive, thus the angle θ
actually lives in [0,π ] and the half-angle θ/2 lives in [0,π/ 2]. This means that the normal rotation H does run in the
whole SU(2) group, but only in its SO(3) hemisphere connected to the identity. Further taking the ratio of the two
equations, we have:
(
1
1
tanh η1
2 tanh η2
2
− ˆu1· ˆu2
)
ˆu1× ˆu2 = tanθ
2 ˆv, (47)
from which we can extract both angle and rotation axis. The pre-factor is always positive, since 1 / tanh is greater
than 1 while the scalar product ˆu1· ˆu2 is always bounded by 1. The potential sign coming from the relative orientation
of the two boost directions entering the cross product ˆu1× ˆu2 is to be fully absorbed in the rotation axis ˆv.
Geometrically, at the origin M = I, the tangent hyperplane P 0 to the hyperboloid H3 is the 3d space orthogonal
to the unit timelike vector N 0 = (1, 0, 0, 0) and can be straightforwardly identiﬁed to R3. The isomorphism between
P 0 and R3 is simply:
⃗ x∈ R3↔ (0,⃗ x)∈P 0⊂ R3,1.
The tangent direction ˆu1,2 live in this space. The 3d direction normal to the triangle is naturally the direction
⃗N = ˆu1× ˆu2 orthogonal to both ˆu1 and ˆu2, and thus collinear to ˆv. Moreover, we have:
Tr(⃗N·⃗ σ)(coshη
2 + sinhη
2 ˆua·⃗ σ) = Tr(⃗N·⃗ σ)(coshη
2 + sinhη
2 ˆub·⃗ σ) = 0, ∀η,
implying that both hyperbolic edges are orthogonal to the 4-vector (0 , ⃗N). We can go further and show that the
third edge, and thus the whole triangle, are also orthogonal to this vector (0 , ⃗N). Therefore, the triangle T entirely
lives in the 2-hyperboloid deﬁned as the intersection HN
2 =H3∩PN of the 3-hyperboloid and the hyperplane PN
orthogonal toN = (0, ⃗N). The 2-hyperboloidHN
2 is special, it contains the time-like vector (1, 0, 0, 0) and is a section
of the 3-hyperboloid deﬁned by merely removing one spatial direction. It is possible to check by a straightforward
calculation2that the points along the third edge of the triangle also lay in HN
2 . Actually this is true whatever the
lengthsη1,2 of the two edges attached to the origin, and all the hyperbolic triangles with one vertex at the origin and
two vertices along the boost directions ˆu1 and ˆu2 all lay in this 2-hyperboloid HN
2 .
Now that we have related the rotation axis ˆv∝ ˆu1× ˆu2 of the SU(2) holonomy H to the normal direction to the
triangle, we can further relate its rotation angle θ to the deﬁcit angle around the hyperbolic triangle, and thus to its
(hyperbolic) area (up to the κ2 factor that we have set to 1 for the sake of simplicity). To this purpose, we extract
the cosine laws of the hyperbolic triangle from the closure relation B−1
2 B1B3 =H. More precisely, we take the trace
of the Hermitian square of the three boost products given above in (43):
TrB2
2 = Tr
(
B2
1B−2
3
)
TrB2
3 = Tr
(
B2
1B2
2
)
(48)
TrB2
1 = Tr
(
B2
3H−1B2
2H
)
.
And we compare the resulting equalities to the cosine law for a hyperbolic triangle:
coshη1 = cosh η2 coshη3− sinhη2 sinhη3 cosθ23
coshη2 = cosh η1 coshη3− sinhη1 sinhη3 cosθ13 (49)
coshη3 = cosh η1 coshη2− sinhη1 sinhη2 cosθ12,
relating the hyperbolic edge length η1,2,3 to the triangle angles θc = θ23, θb = θ13 and θa = θ12 (between these
edges). By deﬁnition of the boosts and triangle, we know that the edge lengths are given by the boost parameters
coshηi = TrB2
i . Then the trace equalities allow to compute the triangle angles from the scalar products between the
boost direction. The only non-trivial data is the action by conjugation by the SU(2) holonomy H in the last identity
above in (48), which aﬀect the deﬁnition of the angle θbc opposite to the edge a:
cosθ13 =−ˆu1· ˆu3, cosθ12 = ˆu1· ˆu2, cosθ23 =
(
H−1⊿ ˆu2
)
· ˆu3, (50)
where H acts as a 3d rotation on the boost direction ˆu2. If H was the identity I, this would be proof that the angles
sums up to π. But here, for a non-degenerate hyperbolic triangle, the SU(2) holonomy H is generically non-trivial
and its rotation angle is thus exactly the deﬁcit angle π− (θ23 +θ13 +θ12) around the triangle. Since the hyperbolic
triangle area is given by the deﬁcit angle (up to the scale factor κ2), we conclude that the SU(2) group element H
encodes the area of the triangle (ﬁg.5).
u
-u
-H u u
u
2
2
2
3
1
a
b
c
l1
l2
l3
-1
-u1
u1
u
u
2
3
2
-1H u
FIG. 5: Three vectors considered with the opposite of the ﬁrst one always complete a π angle. The rotation H thus induces
the deﬁcit angle around the hyperbolic triangle.
To conclude this section on the hyperbolic triangle, we have deﬁned the translational invariant SU(2) holonomy
H around the triangle, by taking the product of the SU(2) group elements of the Cartan decomposition of the three
translations deﬁning the three edges of the triangle. This holonomy H is to be interpreted as the oriented normal
2 The points of the third edge 3 can deﬁned by the composed boosts Λ η =B1(cosh η
2 + sinhη
2 ˆu3·⃗ σ) where ˆu3 is the boost direction of
B3 and the boost parameter η runs from 0 to η3. We can then check that these points all lay in the hyperplane PN by computing the
scalar product Tr(⃗N·⃗ σ)ΛηΛ†
η.
rotation to the triangle. Its rotation angle is bounded by π and the deﬁcit angle gives the area of the triangle, while
the rotation axis deﬁnes the normal to the triangle at the origin point of the triangle and by extension the hyperplane
section of the 3-hyperboloid in which it lives.
In the next section, we will consider four triangles forming a hyperbolic tetrahedron and consider the closure relation
satisﬁed by the four oriented (outward) normal rotations to these triangles.
