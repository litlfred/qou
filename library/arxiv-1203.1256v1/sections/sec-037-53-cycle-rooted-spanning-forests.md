---
doc_id: arxiv-1203.1256v1
doc_title: "The Laplacian on planar graphs and graphs on surfaces R. Kenyon ∗"
section_id: sec-037-53-cycle-rooted-spanning-forests
section_title: "Cycle-rooted spanning forests"
section_number: 5.3
pages: 44-47
source_pdf: arxiv-1203.1256v1.pdf
source_sha256: 12517b72c995e96b
toc_source: outline
doc_brief: "The Laplacian on planar graphs and graphs on surfaces R. Kenyon ∗ — 54 sections: Front matter; Introduction; Background"
---
Where as the standard Laplacian determinant counts spanning tre es, in the
case of a one- or two-dimensional vector bundle with connection th e bundle
Laplacian determinant counts objects called cycle-rooted spannin g forests. A
cycle-rooted spanning forest (CRSF) is a subset S of the edges of G, with
the property that each connected component has exactly as man y vertices as
edges (and so has a unique cycle). See Figure 14.
Theorem 5.2 ([11]). For a line bundle on a ﬁnite graph,
det ∆ =
∑
CRSFsT
∏
e∈T
ce
∏
cycles of T
(2 −w − 1/w)
where the sum is over all CRSFs T , the ﬁrst product is over the edges of
T , and the second product is over the cycles of T , where w, 1/w are the
monodromies of the two orientations of the cycle.
44
Figure 14: A CRSF on a square grid.
Notice that for a line bundle the monodromies depend only on the cycle
not on the starting point of the cycle.
Theorem 5.3 ([14]). For a C2-bundle on a ﬁnite graph with SL 2(C) connec-
tion, we have
qdet∆ =
∑
CRSFsT
∏
e∈T
ce
∏
cycles of T
(2 − Tr(w))
where the sum is over all CRSFs T , the ﬁrst product is over the edges of T ,
and the second product is over the cycles of T , where w is the monodromy of
the cycle (starting from some vertex, and in some arbitrary o rientation).
Notice that the trace of the monodromy is independent of starting point
(since conjugation does not change the trace) and orientation, s ince for a
matrix M ∈ SL2(C), we have Tr(M) = Tr(M −1).
Here the function qdet is the quaternion determinant of the self-
dual matrix ∆; this requires some explanation. A matrix M with entries
in GL2(C) is said to be self-dual if Mij = ˜Mji, where
~( a b
c d
)
=
( d −b
−c a
)
.
45
Since ∆ ij = −cijφij where φij ∈ SL2(C), we have ∆ ji = −cijφ−1
ij = ˜∆ ij and
so ∆ is self-dual.
We deﬁne
qdet(M) =
∑
σ∈Sn
sgn(σ)
∏
cycles
1
2tr(w)
where the sum is over the symmetric group, each permutation σ is written
as a product of disjoint cycles, and tr( w) is the trace of the product of the
matrix entries in that cycle. If we group together terms above with the same
cycles—up to the order of traversal of each cycle—then the cont ribution from
each of these terms is identical: reversing the orientation of a cycle does not
change its trace. So we can write
qdet(M) =
∑
cycle decomps
(−1)c+n
c∏
i=1
ˆtr(wi),
where the sum is over cycle decompositions of the indices (not taking into
account the orientation of the cycles), c is the number of cycles, and wi is
the monodromy (in one direction or the other) of each cycle. Here ˆtr is equal
to the trace for cycles of length at least 3; cycles of length 1 or 2 ar e their
own reversals so we deﬁne ˆtr(w) = 1
2tr(w) for these cycles.
As an example, let A =aI,C =cI and B =
( b1 b2
b3 b4
)
. Then
Qdet
( A B
˜B C
)
=ˆtr(A)ˆtr(C) −ˆtr(B ˜B) = ac − (b1b4 −b2b3).
Note that if M is a self-dual n ×n matrix then ZM , considered as a
2n × 2n matrix is antisymmetric, where Z is the matrix with diagonal blocks( 0 −1
1 0
)
and zeros elsewhere. The following theorem allows us to compute
Q-determinants explicitly.
Theorem 5.4 ([9]). Let M be an n ×n self-dual matrix with entries in
GL2(C) and M ′ the associated 2n × 2n matrix, obtained by replacing each
entry with the 2 × 2 block of its entries. Then qdet(M) = Pf( ZM ′), the
Pfaﬃan of the antisymmetric matrix ZM ′.
Note that the matrix ∆ ′ (obtained by replacing entries in ∆ with the 2 ×2
block of their coeﬃcients) is just the matrix ∆ acting on the total sp ace of
46
the bundle WG. So up to a sign we can write
qdet∆ = (det ∆) 1/2.
