---
doc_id: arxiv-1203.1256v1
doc_title: "The Laplacian on planar graphs and graphs on surfaces R. Kenyon ∗"
section_id: sec-048-71-the-spectral-curve-of
section_title: "The spectral curve of"
section_number: 7.1
pages: 59-61
source_pdf: arxiv-1203.1256v1.pdf
source_sha256: 12517b72c995e96b
toc_source: outline
doc_brief: "The Laplacian on planar graphs and graphs on surfaces R. Kenyon ∗ — 54 sections: Front matter; Introduction; Background"
---
Let Φ be a ﬂat line bundle on G with monodromy z1,z 2 around the standard
generators of the homotopy group of T2. Let ∆ = ∆ Φ the associated Lapla-
cian. See for example Figure 23. In this example the associated Lapla cian
determinantP (z1,z 2) = det ∆ is (with the vertices in the order indicated)
P (z1,z 2) = det


6 −3 −z−1
1 −1 −z−1
1 0
−3 −z1 6 0 −1 −z−1
2
−1 −z2 0 4 −1 −z−1
1
0 −1 −z2 −1 −z1 4

 =
= 3z2
1 + 3
z2
1
−4z1z2 − 4z1
z2
− 4z2
z1
− 4
z1z2
−76z1 − 76
z1
+z2
2 + 1
z2
2
−52z2 − 52
z2
+ 264.
(17)
In general P is a (Laurent) polynomial with coeﬃcients which are polyno-
mials in the conductances. It is called the characteristic polynomial of ∆.
The curve {(z1,z 2) ∈ C2 | P (z1,z 2) = 0 } is the spectral curve of ∆. Note
59
that P is symmetric: P (z1,z 2) = P (z−1
1 ,z −1
2 ). This is because we can write
∆ = d∗Cd where d∗ is the Hermitian transpose of d when |z1| = |z2| = 1.
The Newton polygon of the network G on the torus is the Newton
polygon of P , that is, the convex hull of
{(i,j ) ∈ Z2 | zi1
1 zj2
2 is a coeﬃcient of P }.
It is a centrally symmetric polygon centered at (0 , 0).
By Theorem 5.2 we can write
P (z1,z 2) =
∑
CRSFs
( ∏
e
ce
)
(2 −w − 1/w)k,
=
∑
(r,s)⁄=(0,0)
Cr,s(2 −zi
1zj
2 −z−i
1 z−j
2 )k, (18)
where in the ﬁrst line we used the fact that in a CRSF on a torus all cyc les
have the same homology class, and in the second line we sum over all ho mol-
ogy classes (r,s ) ∈ Z2 (we need only sum over one of each pair (r,s ), (−r, −s))
where (r,s ) = (ik,jk ) with i,j being relatively prime. The coeﬃcient Cr,s is
the weighted sum of CRSFs with k cycles of homology class ( i,j ), that is (if
we orient the cycles in the same direction) of total homology class ( r,s ).
This shows that the zr
1zs
2 coeﬃcient of P (z1,z 2) is only due to the CRSFs
with cycles in direction r/s. Thus the Newton polygon N tells us which
homology classes of CRSFs are possible for G; equivalently, the maximal
number of vertex-disjoint cycles in G which have homology class ( i,j ) is
determined by the integer point in N which is farthest from the origin in
direction (i,j ).
In the above example (17), P can be written in “Newton polygon form”
P =
1
−4 −52 −4
3 −76 264 −76 3
−4 −52 −4
1
.
From this, one can write P in a unique way in form (18):
P (z1,z 2) = 3(2 −z1 − 1
z1
)2 +64(2 −z1 − 1
z1
)+(2 −z2 − 1
z2
)2 +48(2 −z2 − 1
z2
)+
+ 4(2 −z1z2 − 1
z1z2
) + 4(2 − z1
z2
−z2
z1
). (19)
60
Thus there are, for example, exactly 48 CRSFs with a single cycle whic h
has homology class (0 , ±1).
