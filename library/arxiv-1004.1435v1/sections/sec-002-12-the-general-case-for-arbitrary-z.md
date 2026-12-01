---
doc_id: arxiv-1004.1435v1
doc_title: "Lattice Green functions in all dimensions-version 9/4"
section_id: sec-002-12-the-general-case-for-arbitrary-z
section_title: "The general case for arbitrary z."
section_number: 1.2
pages: 5-7
source_pdf: arxiv-1004.1435v1.pdf
source_sha256: 64563939c4b47f4a
toc_source: outline
doc_brief: "Lattice Green functions in all dimensions-version 9/4 — We give a systematic treatment of lattice Green functions (LGF) on the d-dimensional diamond, simple cubic, body-centred cubic and face-centred"
---
More generally, the LGFs for the three-dimensional lattices are als o known. For the
simple cubic lattice one has:
P (⃗0; z) = 1
(π)3
∫ π
0
∫ π
0
∫ π
0
dk1 dk2 dk3
1 − z
3 (cos k1 + cos k2 + cos k3)
Joyce [33] showed that this could be expressed as
P (⃗0; z) = 1 − 9ξ4
(1 − ξ)3(1 + 3ξ)
[ 2
π K(k1)
] 2
;
where
k2
1 = 16ξ3
(1 − ξ)3(1 + 3ξ) ;
with
ξ = (1 +
√
1 − z2)−1/ 2(1 −
√
1 − z2/9)1/ 2.
For the body-centred cubic lattice one has:
P (⃗0; z) = 1
(π)3
∫ π
0
∫ π
0
∫ π
0
dk1 dk2 dk3
1 − z(cos k1 cos k2 cos k3) .
Maradudin et al. [37] showed that this could be expressed as
P (⃗0; z) =
[ 2
π K(k2)
] 2
where
k2
2 = 1
2 − 1
2
√
1 − z2.
For the face-centred cubic lattice one has:
P (⃗0; z) = 1
(π)3
∫ π
0
∫ π
0
∫ π
0
dk1 dk2 dk3
1 − z
3 (c1c2 + c1c3 + c2c3)
where ci = cos ki. Joyce [33]) showed that this could be expressed as
P (⃗0; z) = (1 + 3ξ2)2
(1 − ξ)3(1 + 3ξ)
[ 2
π K(k3)
] 2
;
where
k2
3 = 16ξ3
(1 − ξ)3(1 + 3ξ) ;
and
ξ = (1 +
√
1 − z)−1(− 1 +
√
1 + 3z).
Finally, for the diamond lattice one has:
P (⃗0; z) = 1
(π)3
∫ π
0
∫ π
0
∫ π
0
dk1 dk2 dk3
1 − z2
4 (1 + c1c2 + c1c3 + c2c3)
,
5
which Joyce [31] pointed out gives
P (⃗0; z) = 4
π2 K(k+)K(k−); (12)
where
k2
± = 1
2 ± 1
4 z2(4 − z2)(1/ 2) − 1
4 (2 − z2)(1 − z2)(1/ 2).
The derivation of these results and some history and erudite discus sion can be
conveniently found in the book by Hughes [30]. Note too that as the L GFs can be
expressed as the square of a complete elliptic integral, they can also be expressed as
the square of a 2F1 hypergeometric function. Then by a Clausen type formula they
can be expressed as 3F2 hypergeometric functions, as shown by Joyce [32]. We give a
slightly simpler representation for the diamond and f.c.c. lattices in Se ction 3.1
As discussed above for the two dimensional lattices, it is informative to consider
the coeﬃcients in the expansion of the LGFs, as these give the numb er of returns to
the origin with a given number of steps. We have:
P (⃗0; z) =
∑
n≥0
an( z
q )n (13)
where q is the co-ordination number of the lattice. Thus q = 4 for the diamond lattice,
q = 6 for the simple-cubic lattice, q = 8 for the body-centred cubic lattice and q = 12
for the face-centred cubic lattice. For the diamond lattice,
a(d)
2n =
∑
j+k+l+m=n
( n!
j!k!l!m!
) 2
=
n∑
j=0
( n
j
) 2( 2j
j
)( 2n − 2j
n − j
)
. (14)
For the simple cubic lattice,
a(sc)
2n =
( 2n
n
) ∑
j+k+l=n
( n!
j!k!l!
) 2
=
( 2n
n
) n∑
j=0
( n
j
) 2( 2j
j
)
. (15)
For the body-centred cubic lattice,
a(bcc)
2n =
( 2n
n
) 3
(16)
while for the face-centred cubic lattice, it was recently pointed out in [13] that
a(f cc)
n =
n∑
j=0
( n
j
)
(− 4)n−jbj, (17)
where bj = a(d)
2j , given in eqn (14).
The results presented to date are generally well-known, apart fro m (11) which is
new as far as we know, and the analogous result (17) which has only r ecently been
obtained. In the next sub-section we discuss the form common to 3 -dimensional LGFs,
and in the following sections we discuss higher dimensional LGFs which t hen allows us
to consider them in a more general setting, with dimensionality as a pa rameter.
6
