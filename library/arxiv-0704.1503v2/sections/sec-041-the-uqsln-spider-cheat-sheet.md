---
doc_id: arxiv-0704.1503v2
doc_title: "A Diagrammatic Category for the Representation Theory of Uq(sln)"
section_id: sec-041-the-uqsln-spider-cheat-sheet
section_title: "The Uq(sln) spider cheat sheet."
section_number: null
pages: 85-91
source_pdf: arxiv-0704.1503v2.pdf
source_sha256: 47347b0245fb35c7
toc_source: outline
---
The Uq(sln) spider cheat sheet.
A.2.1
The diagrammatic category, §2.2.
Generators.
,
,
,
for each a = 1, . . . , n −1,
,
,
,
and
80
for each a = 1, . . . , n −1, and
and
for 0 ≤a, b, c ≤n, with a + b + c = n.
Relations: planar isotopy.
=
=
=
=
=
=
=
=
Relations: (anti-)symmetric duality.
= (−1)(n+1)a
= (−1)(n+1)a
Relations: degeneration.
=
=
81
A.2.2
The map from diagrams to representation theory, §3.6.
Rep



=
Rep



=
Rep
 
!
=
Rep
 
!
=
Rep
 
!
= (−1)(n+1)a
Rep
 
!
= (−1)(n+1)a
Rep


=
Rep


=
Rep


=
Rep


=
A.2.3
The diagrammatic Gel‘fand-Tsetlin functor, §4.
Pairings and copairings.
dGT ′


=
+
dGT ′


= qn−a
+ q−a
dGT ′


=
+
dGT ′


= qa−n
+ qa
,
(4.1.2)
Identiﬁcations with duals.
dGT ′
 
!
=
+ (−1)aq−a
dGT ′
 
!
= (−1)n+a
+ q−a
82
dGT ′
 
!
= qa
+ (−1)n+a
dGT ′
 
!
= (−1)aqa
+
.
(4.1.3)
Curls.
dGT


= qn−a
+ q−a
dGT


= qa−n
+ qa
Trivalent vertices.
dGT ′



= (−1)cqb+c
+ (−1)aqc
+ (−1)b
,
dGT ′



= (−1)c
+ (−1)aq−a
+ (−1)bq−a−b
dGT



= (−1)a


+ (−1)n+b
+ q−a


dGT



= (−1)a



+ (−1)n+bqb
+



dGT





= (−1)a



+ (−1)n+bqb
+



dGT





= (−1)a


qa
+
+ (−1)n+bqa−n



83
Larger webs.
dGT



=
+
+ q−a
+
+
+ q−a
+ (−1)b+cqb
(4.3.1)
dGT







= qb
+
+
+
+
+ qb
+ (−1)a+cqb+c−n
(4.3.2)
P’s and Q’s, §2.4.
dGT a′,b′(Pn
a,b;l) = (−1)b′·(a+rotl a)ql(Σb′−Σa′+1)qrotl a′·b−b′·a−a1−na′
1Pn−1
a+a′,b+b′;l
dGT a′,b′(Qn
a,b;l) = (−1)b′·(a+rotl a)ql(Σa′−Σb′−|∂|
2 +1)qΣb+nΣb′+b′·rotl a−a′·b−a1−na′
1Qn−1
a+a′,b+b′;l
and
dGT ∅(Pn
a,b;l) = dGT −
→0 ,−
→
0 (Pn
a,b;l) + dGT −
→1 ,−
→
1 (Pn
a,b;l)
= ql−a1

Pn−1
a,b;l + q−n−Σa+ΣbPn−1
a,b;l−1

dGT ∅(Qn
a,b;l) = dGT −
→0 ,−
→
0 (Qn
a,b;l)
= ql−a1qΣb−l|∂|
2 Qn−1
a,b;l
84
dGT ∂(Pn
a,b;l) = dGT −
→1 ,−
→
0 (Pn
a,b;l)
= ql−a1qΣb−l|∂|
2 −nPn−1
a+−
→1 ,b;l
dGT ∂(Qn
a,b;l) = dGT −
→0 ,−→
−1(Qn
a,b;l) + dGT −
→
1 ,−
→0 (Qn
a,b;l)
= ql−a1

qΣb−Σa−n|∂|
2 Qn−1
a+−
→1 ,b;l+1 + q−nQn−1
a+−
→1 ,b;l

A.2.4
Conjectural complete set of relations, §5.
The I = H relations
= (−1)(n+1)a
,
= (−1)(n+1)a
.
The ‘square-switching’ relations
SSn
a,b =













spanA
(
Pn
a,b;l −
min b
X
m=max a
n + Σa −Σb
m + l −Σb

q
Qn
a,b;m
)min a+n
l=max b
if n + Σa −Σb ≥0
spanA
(
Qn
a,b;l −
n+min a
X
m=max b
 Σb −n −Σa
m + l −Σa −n

q
Pn
a,b;m
)min b
l=max a
if n + Σa −Σb ≤0
The Kekul´e relations
APRn
a,b = spanA


dP,n
a,b;j =
−Pa+1
X
k=−Pb
(−1)j+k
j + k −max b
j −Σb

q
×
×
min a + n −j −k
Σa + n −1 −j

q
Pn
a,b;j+k







Σa+n−1
j=Σb
(A.2.1)
85
AQRn
a,b = spanA





dP,n
a,b;j =
−Pb+ n|∂|
2 +1
X
k=−Pa
(−1)j+k
j + k −max a
j −Σa

q
×
×

min b −j −k
Σb −n(|∂|
2 −1) −1 −j

q
Qn
a,b;j+k







Σb−n( |∂|
2 −1)−1
j=Σa
(A.2.2)
with orthogonal complements
APRn
a,b
⊥= spanA
(
eP,n
a,b;j∗=
n+Σa
X
k∗=Σb
n + Σa −Σb
k∗−Σb

q
Pn
a,b;j∗+k∗
⊥
)−Pa
j∗=−Pb
AQRn
a,b
⊥= spanA





eQ,n
a,b;j∗=
Σb−n

|∂|
2 −1

X
k∗=Σa
Σb −Σa −n

|∂|
2 −1

k∗−Σa

q
×
×Qn
a,b;j∗+k∗
⊥







−Pb+n

|∂|
2 −1

j∗=−Pa
(A.2.3)
