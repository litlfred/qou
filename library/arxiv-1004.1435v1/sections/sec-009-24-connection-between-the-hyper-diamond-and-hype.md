---
doc_id: arxiv-1004.1435v1
doc_title: "Lattice Green functions in all dimensions-version 9/4"
section_id: sec-009-24-connection-between-the-hyper-diamond-and-hype
section_title: "Connection between the hyper diamond and hyper cubic lattices"
section_number: 2.4
pages: 17-18
source_pdf: arxiv-1004.1435v1.pdf
source_sha256: 64563939c4b47f4a
toc_source: outline
doc_brief: "Lattice Green functions in all dimensions-version 9/4 — We give a systematic treatment of lattice Green functions (LGF) on the d-dimensional diamond, simple cubic, body-centred cubic and face-centred"
---
lattices
We have seen that the d-dimensional hyper-diamond lattice LGF has coeﬃcients (40)
given by the sum of the squares of the ( d + 1)-dimensional multinomial coeﬃcients.
The d-dimensional hyper cubic lattice has LGF coeﬃcients (35) given by
( 2n
n
)
times the
sum of the squares of the d-dimensional multinomial coeﬃcients. Thus there appears
to be a simple relationship between the LGFs of the two lattices.
As it happens, this has been formalised in another context by Guttm ann and Prell-
berg [29] and Glasser and Montaldi [25]. In [29] a study was made of th e generating
functions whose coeﬃcients were the squares of the d-dimensional multinomial coeﬃ-
cients, as part of a study of d-dimensional staircase polygons. For d = 4 this generating
function was shown to be connected to the LGF of both the (three dimensional) f.c.c.
and diamond lattices.
In [25] this was clariﬁed, as Glasser and Montaldi showed that the ge nerating func-
tion for the d-dimensional multinomial coeﬃcients,
Zd(x2) =
∞∑
k1,...,k d=0
( k1 + . . . + kd
k1, . . . , kd
) 2
x2(k1+... +kd) (42)
is equivalent to the generating function for the d-dimensional hyper cubic LGF
Pd(z) = 1
πd
∫ ∞
0
· · ·
∫ ∞
0
dθ1 · · ·dθd
1 − z
d [cos(θ1) + · · ·+ cos(θd)] (43)
through an Abel transform. In particular, they showed that
Pd(z) = 2
π
∫ 1
0
Zd(t2z2/d2)√
1 − t2 dt (44)
and
Zd(x2) = d
dx
(
x
∫ 1
0
tPd(dxt)√
1 − t2 dt
)
. (45)
Here we capitalise on this result by pointing out that Zd+1(x2) is the LGF for the
d-dimensional hyper diamond lattice, with coeﬃcients given by eqn (40 ).
Invoking this connection at the coeﬃcient level, implementing eqn (44 ) only requires
the calculation of the integral
2
π
∫ 1
0
t2n
√
1 − t2 dt = 1
4n
( 2n
n
)
,
17
which reveals the origin of the prefactor
( 2n
n
)
in the expression for the coeﬃcients of
the hyper cubic LGF.
Finally, comparison of eqns (41, 38, 44) yields the Bessel function r elation
∫ ∞
0
e−tI d
0 (zt/d) dt = 2
π
∫ 1
0
du√
1 − u2
∫ ∞
0
tI d
0 (ztu/d)K0(t)dt. (46)
Other Bessel function identities discovered through their connec tion with LGFs can be
found in Broadhurst [15].
