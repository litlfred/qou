---
doc_id: arxiv-solv-int-9801015v1
doc_title: "arXiv:solv-int/9801015v1 13 Jan 1998"
section_id: sec-005-3-one-parametric-solutions-to-the-fte
section_title: "One-parametric solutions to the FTE"
section_number: 3
pages: 10-13
source_pdf: arxiv-solv-int-9801015v1.pdf
source_sha256: ed1394c48ff1e0d0
toc_source: inferred
doc_brief: "arXiv:solv-int/9801015v1 13 Jan 1998 — We describe a scheme of constructing classical integrable m odels in 2 + 1-dimen- sional discrete space-time, based on the functional tetrah edron"
---
The simplest case of the “re-factorizing equation” (5) is when the b locks in matrices are
just numbers. For numbers, we will use small letters, i.e. let
X12 =


a1 b1 0
c1 d1 0
0 0 1

, X ′
12 =


a′
1 b′
1 0
c′
1 d′
1 0
0 0 1

,
X13 =


a2 0 b2
0 1 0
c2 0 d2

, X ′
13 =


a′
2 0 b′
2
0 1 0
c′
2 0 d′
2

,
X23 =


1 0 0
0 a3 b3
0 c3 d3

, X ′
23 =


1 0 0
0 a′
3 b′
3
0 c′
3 d′
3

,
and let us search for solutions of equation
X12X13X23 =X ′
23X ′
13X ′
12. (6)
The (nontrivial) one-parametric solutions of (6) were classiﬁed in [2]. The word ‘one-
parametric’ means here that ak, bk, ck and dk, as well as a′
k, b′
k, c′
k and d′
k, are supposed
to be algebraic functions of one complex parameter x in such way that
ak =a(xk), b k =b(xk), c k =c(xk), d k =d(xk),
a′
k =a(x′
k), b ′
k =b(x′
k), c ′
k =c(x′
k), d ′
k =d(x′
k), k = 1, 2, 3,
and the operator R can be regarded as a transformation
R : ( x1,x 2,x 3) → (x′
1,x ′
2,x ′
3).
It turns out that there are, essentially, six diﬀerent cases for th e matrix
X(x) =
( a(x) b(x)
c(x) d(x)
)
.
3.1 Case (α)
X(x) =
( 1 x
0 k
)
,
k being a constant; this gives
R : x1,x 2,x 3 →x1, kx2 +x1x3, x3.
Inverse map:
R−1 : x1,x 2,x 3 →x1, x2 −x1x3
k , x3.
3.2 Case (β)
X(x) =
( 1 x
k/x 0
)
,
this gives
R : x1,x 2,x 3 → kx2 +x1x3
x3
, x1x3, kx2x3
kx2 +x1x3
.
Inverse map:
R−1 : x1,x 2,x 3 → x1x2
x2 +x1x3
, x1x3
k , x2 +x1x3
x1
.
3.3 Case (γ)
X(x) =
( x 0
1 −x 1
)
,
then
R : x1,x 2,x 3 → x3 −x2 +x1x2
x3
, x1x2x3
x3 −x2 +x1x2
, x3.
Inverse map:
R−1 : x1,x 2,x 3 → x1x2
x3 −x1x3 +x1x2
, x3 −x1x3 +x1x2, x3.
3.4 Case (δ)
X(x) =
( x 1
1 −x 0
)
.
Then
R : x1,x 2,x 3 → x1x2
x1 +x3 −x1x3
, x1 +x3 −x1x3, (1 −x1)x2x3
x1 +x3 −x1x2 −x1x3
.
Here
R2 = 1.
This transformation is connected with the pentagon equation and w as described in [3].
3.5 Case (ǫ)
X(x) =
( x 1 +ix
1 −ix x
)
,
then
R : x1,x 2,x 3 → x1x2
x1 +x3 +x1x2x3
, x1 +x3 +x1x2x3, x2x3
x1 +x3 +x1x2x3
, (7)
again with
R2 = 1.
This is the electric network transformation, considered in [1]. The va riablesxj andx′
j are
connected with the resistances rj and r′
j in the Introduction as follows:
x1 = 1
r1
, x 2 =r2, x 3 = 1
r3
, x ′
1 =r′
1, x ′
2 = 1
r′
2
, x ′
3 =r′
3.
The reader can verify that the equalness of results of two transf ormation sequences in
Figure 3 means exactly the same that the FTE for x’s, if all the resistances attached to
the edges of graphs in Figure 3 are replaced by x±1
j , where the proper choice of signs is
an easy exercise.
Note also that in [1] this transformation was realized in terms of a “fr ee-bosonic local
Yang–Baxter equation”, while our case here is a fermionic one, as ex plained in [4, 2].
3.6 Case (ζ)
X(x) =
( x −s(x)
s(x) x
)
,
wheres(x)2 = 1 −x2. This case is equivalent to Onsager star–triangle transform, and c an
also be interpreted as the Euler decomposition of an element of the g roup SO(3) into a
product of two-dimensional rotations, if we put x = cos φ, s(x) = sin φ. This case was
also considered in [1].
ForR, this gives
R : x1,x 2,x 3 → x1x2
F (x1,x 2,x 3), F(x1,x 2,x 3), x2x3
F (x1,x 2,x 3),
where F can be found from
s(F ) = s(x2)x1x3 −s(x1)s(x3),
and so this is a two-foiled transformation.
Inverse map:
R−1 =IRI,
where I transforms a pair ( x,s (x)) into (x, −s(x)).
