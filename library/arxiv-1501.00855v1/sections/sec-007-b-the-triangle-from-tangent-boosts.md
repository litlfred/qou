---
doc_id: arxiv-1501.00855v1
doc_title: "Closure constraints for hyperbolic tetrahedra"
section_id: sec-007-b-the-triangle-from-tangent-boosts
section_title: "B The triangle from tangent boosts"
section_number: null
pages: 9-11
source_pdf: arxiv-1501.00855v1.pdf
source_sha256: f5da871cbb1c94a1
toc_source: outline
doc_brief: "Closure constraints for hyperbolic tetrahedra — 19 sections: Front matter; Introduction; I The flat tetrahedron from normal"
---
We now consider a triangle on H3. Studying the closure constraints deﬁning the hyperbolic triangle is a ﬁrst step
towards developing the closure constraints for the hyperbolic tetrahedron. In particular, it will lead us to introduce
the SU(2) holonomy around the triangle, which will play the role of a group-valued normal vector to the triangle.
a
b
c
l1
l2
l3
= Ω
FIG. 4: Our hyperbolic triangle with labels: we write a,b,c for the three vertices and 1 , 2, 3 for the three oriented edges, and
we set for the sake of simplicity the ﬁrst point to the hyperboloid origin, a = Ω, Ma = I.
The triangle is deﬁned by three points (ﬁg. 4) a,b,c . They are deﬁned by three translations from the hyperboloid
origin Ω = (1, 0, 0, 0), namely 𝓁a,b,c. The resulting points are Ma =𝓁a𝓁†
a and similarly from b andc. We introduce the
three oriented edges of our triangle as 1 = ( ab), 2 = (ac) and 3 = (bc). We deﬁne the translations along each edge:
𝓁1≡𝓁−1
a 𝓁b, 𝓁 2≡𝓁−1
a 𝓁c, 𝓁 3≡𝓁−1
b 𝓁c. (33)
These three group elements obviously satisfy the following closure relation:
𝓁1𝓁3𝓁−1
2 = I. (34)
Let us explain its geometrical meaning. To simplify the discussion, we start with placing one of these points at
the hyperboloid’s origin a = Ω or equivalently at the identity 𝓁a = I, Ma = I. Then the Borel group element along
the two edges connected to a simplify to 𝓁1 = 𝓁b and 𝓁2 = 𝓁c, while the group element on the third edge does not
simplify 𝓁3 =𝓁−1
b 𝓁c. Thus starting with the two points 𝓁b and 𝓁c, we would like to interpret the third group element
𝓁3 =𝓁−1
b 𝓁c as the hyperbolic equivalent of the vector from point b to point c. Since SB(2, C) is not abelian, we have
two possibilities:
• The left composition transformation m that maps one onto the other, 𝓁c = m𝓁b. This is the natural action of
a translation on the 3-hyperboloid H3 as we deﬁned earlier. And m represents the boost sending the point Mb
on the point Mc. Indeed, we have:
mMbm† =m𝓁b𝓁†
bm† =𝓁c𝓁†
c =Mc.
• The right composition transformation 𝓁 that maps one onto the other, 𝓁c = 𝓁b𝓁. This group element 𝓁 is the
translation that should be done to reach point c if point b was taken as the origin on the hyperboloid. This
is actually the proper transformation to consider here. Moreover, the hyperbolic distance between the points
Mb = 𝓁b𝓁†
b and Mc = 𝓁c𝓁†
c is invariant under Lorentz transformations and is equal to the distance between
I = 𝓁−1
b Mb𝓁−1†
b and M = 𝓁−1
b Mc𝓁−1†
b = 𝓁𝓁†. That is, the distance between points b and c is given by the
argumentη of the hyperbolic cosine in Tr𝓁𝓁† = 2 coshη.
We insist on this moot point: the hyperbolic distance between points b and c is given by the (Hermitian) norm
of the Borel group element 𝓁 = 𝓁−1
b 𝓁c and not by the more obvious translation m = 𝓁c𝓁−1
b . Therefore we do have
a closure relation between Borel group elements attached to each triangle edge, 𝓁1𝓁3𝓁−1
2 = I, where the hyperbolic
length of every edge is given by the norm of the corresponding group element 𝓁1,2,3.
Now, there is a one-to-one correspondence between sets of three elements 𝓁1, 𝓁2, 𝓁3 satisfying this closure relation
𝓁1𝓁3𝓁−1
2 = I and hyperbolic triangles up to translations with edges deﬁned by these three group elements and vertices
given by𝓁a =L∈ SB(2, C) arbitarily chosen on the hyperboloid and 𝓁b =L𝓁1 =𝓁a𝓁1 and𝓁c =L𝓁2 =𝓁a𝓁2 derived by
translating the ﬁrst point by the group elements 𝓁1 and𝓁2. In particular, there is a unique triangle determined by 𝓁1,
𝓁2, 𝓁3 =𝓁−1
1 𝓁2 and with its ﬁrst vertex at the hyperboloid origin Ω.
We can translate this closure relation into the pure boost parametrization of the hyperboloid. Let’s start from our
triangle deﬁned by 𝓁1,𝓁2 and𝓁3. For each of these group elements, there is a unique Cartan decomposition 𝓁i =bihi.
So we have:
𝓁1𝓁3𝓁−1
2 = I ⇔ b1h1b3h3 = b2h2 ⇔ (b1)(h1b3h−1
1 ) = b2(h2h−1
3 h−1
1 ). (35)
So we deﬁne the following pure boosts B1,2,3 attached to the three edges and a SU(2) group element H attached to
the whole triangle:
B1 = b1
B2 = b2
B3 = h1b3h−1
1
H = h2h−1
3 h−1
1 , (36)
which satisfy the following closure relation:
B1B3 =B2H. (37)
Let us now consider the converse and start with three pure boosts B1, B2, B3 such that B−1
2 B1B3∈ SU(2). We
would like to show that this uniquely determines the triangle, i.e that we can re-build 𝓁1,2,3 ,and thus also H, from
these boosts. We straightforwardly use the Iwasawa decomposition of the boosts B =𝓁h−1 and deﬁne in order 𝓁1,h 1
and 𝓁2,h 2 and then 𝓁3,h 3:
B1 = 𝓁1h−1
1 ,
B2 = 𝓁2h−1
2 ,
h−1
1 B3h1 = 𝓁3h−1
3 . (38)
Although the third edge (opposite to our ﬁrst vertex a) has a slightly special role with the conjugation by non-trivial
SU(2) group element h1, it does not cause any problem or block the reconstruction of the triangle. From here, we
compute:
B−1
2 B1B3 = h2𝓁−1
2 𝓁1h−1
1
(
h1𝓁3h−1
3 h−1
1
)
= h2𝓁−1
2 𝓁1𝓁3h−1
3 h−1
1
For this product to be in SU(2) as initially assumed, we must have L =𝓁−1
2 𝓁1𝓁3∈ SU(2). But as L is in the SB(2, C)
subgroup, this implies L = I. Thus we can conclude that as expected:
𝓁3 =𝓁−1
1 𝓁2, (39)
and we recover the closure constraint for the hyperbolic triangle written in terms of triangular matrices.
