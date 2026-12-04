---
doc_id: arxiv-14022323v1
doc_title: "Deformed phase space for 3d loop gravity and hyperbolic discrete geometries"
section_id: sec-019-b-dihedral-angles-between-hyperbolic-triangles-a
section_title: "Dihedral angles between hyperbolic triangles and the ﬂatness constraint"
section_number: B
pages: 19-21
source_pdf: arxiv-1402.2323v1.pdf
source_sha256: f1882e3b56971717
toc_source: inferred
doc_brief: "Deformed phase space for 3d loop gravity and hyperbolic discrete geometries — 22 sections: Front matter; Introduction; LQG phase space and its deformatio"
---
In the ﬂat case, the geometric interpretation of the ﬂatness constraint was described in details in [12]. We focus
here on the new curved case, and show that similar results can be obtained. That is, we want to show that the ﬂatness
constraint enables to evaluate the extrinsic curvature (measured by dihedral angles between triangles) as the one of a
homogeneous 3D hyperbolic geometry made by gluing hyperbolic triangles. For simplicity, we restrict our attention to
the case of three triangles glued together. In the dual picture, this corresponds to three ribbon vertices, connected by
three edges e1,e 2,e 6 which represent the edges of the triangles meeting at a common point. This point is represented
as the face formed by those three ribbon edges. The notations and orientations are ﬁxed by the Figure 6.
The 2D angles around the face are
cosφ26 =−ˆbop
2 · ˆb6, cosφ16 =−ˆb1· ˆ˜b6, cosφ12 =−ˆ˜b1· ˆ˜bop
2 . (110)
If the gluing of triangles can be embedded in 3D hyperbolic space, the dihedral angle between the two triangles which
meet along the edge dual to e1 is
cosθ1 = cosφ26− cosφ12 cosφ16
sinφ12 sinφ16
. (111)
˜u1
u2 ˜u6
ˆbop
2 ˆb6
ˆb1
ˆ˜b6
ˆ˜b1
ˆ˜b
op
2
3 5
4
FIG. 6: This is a face with three edges, and the ﬂatness constraint C = u1˜u−1
1 ˜u−1
6 . It is dual to a vertex shared by three
triangles, which meet along the edges dual to e1, e2, e6. We have indicated the vectors ˆbe, ˆbop
e , ˆ˜be, ˆ˜bop
e which are relevant to the
2d angles.
This would ﬁx the extrinsic curvature as a function of the intrinsic geometry, determined by the 2D angles or
equivalently the lengths.
On the other hand, we have an independent notion of dihedral angles on our phase space. Introduce the normals
to the two triangles hinged on the edge dual to e1, at the point where the three triangles meet,
N12 =
ˆ˜b1× ˆ˜bop
2
|ˆ˜b1× ˆ˜bop
2|
=
ˆ˜b1× ˆ˜bop
2
sinφ12
, N 16 =
ˆ˜b6× ˆb1
|ˆ˜b6× ˆb1|
=
ˆ˜b6× ˆb1
sinφ16
. (112)
The dihedral angle is the scalar product between these two normals, but since they are deﬁned in the frame of two
diﬀerent triangles (one uses ˆ˜b1 and the other uses ˆb1), it is necessary to transport N16 along e1 using the rotation
R(˜u−1
1 ). This leads to the deﬁnition
cos Θ1 =−N12·R(˜u−1
1 )N16. (113)
Using the fact that R(˜u−1
1 )ˆb1 =−ˆ˜b1, a direct calculation shows that
cos Θ1 =−
(ˆ˜b1× ˆ˜bop
2
)
·
(
R(˜u−1
1 )ˆ˜b6×R(˜u−1
1 )ˆb1
)
sinφ12 sinφ16
,
=−
(ˆ˜b1·R(˜u−1
1 )ˆ˜b6
)(ˆ˜bop
2 ·R(˜u−1
1 )ˆb1
)
−
(ˆ˜bop
2 ·R(˜u−1
1 )ˆ˜b6
)(ˆ˜b1·R(˜u−1
1 )ˆb1
)
sinφ12 sinφ16
,
=−cosφ16 cosφ12 + ˆ˜bop
2 ·R(˜u−1
1 )ˆ˜b6
sinφ12 sinφ16
(114)
Now we are in position to relate the two above notions of dihedral angles to the ﬂatness constraint. The latter
readsC =u2˜u−1
1 ˜u−1
6 . We consider the matrix element of C in the vector representation contracted with ˆbop
2 and ˆb6,
H1 =−ˆbop
2 ·R(C)ˆb6 + ˆbop
2 · ˆb6. (115)
H1 = 0 on-shell and it is one of the three independent components of C− 1. Using R(˜u−1
6 )ˆb6 =−ˆ˜b6 andR(u−1
2 )ˆbop
2 =
−ˆ˜bop
2 , we get
H1 =−ˆ˜bop
2 ·R(˜u−1
1 )ˆ˜b6− cosφ26,
= sinφ12 sinφ16 cos Θ1 + cosφ12 cosφ16− cosφ26,
= sinφ12 sinφ16
(
cos Θ1− cosθ1
)
.
(116)
To get to the second line, we have used (114), and to get the last line we have recognized cos θ1 as deﬁned in (111).
Therefore we see that the constraint C = 1 forces the holonomy around the face, u2˜u−1
1 ˜u−1
6 , to know about the
hyperbolic dihedral angles, and identiﬁes the extrinsic curvature as measured by cos Θ 1 with the geometry of 3D
hyperbolic space determined by the intrinsic geometry of the triangles (measured by cos θ1 as a function of the 2D
angles).
