---
doc_id: arxiv-1501.00855v1
doc_title: "Closure constraints for hyperbolic tetrahedra"
section_id: sec-003-b-reconstructing-the-tetrahedron
section_title: "B Reconstructing the tetrahedron"
section_number: null
pages: 4-5
source_pdf: arxiv-1501.00855v1.pdf
source_sha256: f5da871cbb1c94a1
toc_source: outline
doc_brief: "Closure constraints for hyperbolic tetrahedra — 19 sections: Front matter; Introduction; I The flat tetrahedron from normal"
---
It is the reciprocal relation that’s particularly interesting for us: if we start with a set of four vectors satisﬁed such
closure constraints, thus summing to 0, there exists a unique tetrahedron (up to translation) such that these vectors
are its face normals. Let us have a closer look at the reconstruction procedure of this tetrahedron.
Starting with four vectors satisfying ⃗C = ⃗Na + ⃗Nb + ⃗Nc + ⃗Nd = 0, we want them to represent the normals to the
tetrahedron faces. Thus each of them deﬁnes an orthogonal plane in which the corresponding triangle lives. The
tetrahedron edges are then at the intersection of two of those planes. This determines the tetrahedron up a global
scale, which is given by computing the tetrahedron volume from the mixed product of the normal vectors.
In more details, let us ﬁrst consider the case that U≡ ⃗Nd· (⃗Nc× ⃗Nb) > 0. If U = 0, the tetrahedron would be
degenerate and we discard this case. If U <0, we would simply follow the same reconstruction procedure as below
by after switching the role of the normal vectors ⃗Nb and ⃗Nc.
Let us assume that there exist a tetrahedron corresponding to these normal vectors, deﬁned as above with the
three the vectors (− →ab,− →ac,− →ad) positively-oriented . Then the edge shared by two faces would be orthogonal to the two
corresponding normal vectors. So tacking their cross-product, we would get the edge vector up to normalization. We
compute explicitly the cross-product of two normal vectors in order to see that the correct coeﬃcient is the tetrahedron
volume:
− →Nb×− →Nc = 1
4
(− →ad×− →ac
)
×
(− →ab×− →ad
)
= 1
4
− →ad·
(− →ab×− →ac
)− →ad = 3
2V− →ad, (10)
where V = (− →ab×− →ac)·− →ad/6 is the oriented volume of the tetrahedron. We have chosen V >0 by deﬁnition.
To ﬁnish to extract the edge vectors, we need an independent formula to compute the volume. We extract it from
the triple product of the normal vectors, indeed:
U =− →Nd·
(− →Nc×− →Nb
)
= 1
2
(− →ab×− →ac
)
·
(3V
2
− →ad
)
= 9
2V 2 > 0. (11)
Finally this allows to express the edge vectors explicitly in terms of the normal vectors:
− →ad =
√
2
U
− →Nb×− →Nc, − →ab =
√
2
U
− →Nc×− →Nd, − →ac =
√
2
U
− →Nd×− →Nd, U = ⃗Nd· (⃗Nc× ⃗Nb)> 0. (12)
This is only valid, as long as the volume is not zero, that is as long as the tetrahedron is not degenerate. As said
above, if U <0, we switch the role of ⃗Nb and ⃗Nc in the reconstruction process.
To conclude this analysis, reciprocally, it is now easy to check that the tetrahedron deﬁned by those edge vectors
as before does indeed have the correct expected normal vectors.
