---
doc_id: arxiv-1108.2164v2
doc_title: "Lattice Green’s Functions of the Higher-Dimensional Face-Centered Cubic Lattices"
section_id: sec-011-32-results
section_title: "Results"
section_number: 3.2
pages: 11-14
source_pdf: arxiv-1108.2164v2.pdf
source_sha256: 7d04e08c5129d37a
toc_source: inferred
doc_brief: "Lattice Green’s Functions of the Higher-Dimensional Face-Centered Cubic Lattices — We study the face-centered cubic lattice (fcc) in up to six di mensions."
---
Using the above methodology and software, we have computed diﬀe rential equations
for the LGFs of the fcc lattices in four, ﬁve, and six dimensions, and rigorously
proved their correctness. Additionally, this allows the computation of the return
probabilities in the respective lattices up to very high precision.
Theorem 1. The lattice Green’s function of the four-dimensional face- centered cubic
lattice
P (z) = 1
π 4
∫ π
0
∫ π
0
∫ π
0
∫ π
0
dk1 dk2 dk3 dk4
1 − z
6
(
cos k1 cos k2 + cos k1 cos k3 + · · · + cos k3 cos k4
)
satisﬁes the diﬀerential equation
(z − 1)(z + 2)(z + 3)(z + 6)(z + 8)(3z + 4)2z3P (4)(z) +
2(3z + 4)(21z6 + 356z5 + 2079z4 + 4920z3 + 3676z2 − 2304z − 3456)z2P (3)(z) +
6(81z7 + 1286z6 + 7432z5 + 19898z4 + 25286z3 + 11080z2− 5248z − 5376)zP ′′(z) +
12(45z7 + 604z6 + 2939z5 + 6734z4 + 7633z3 + 3716z2 + 224z − 384)P ′(z) +
12(9z5 + 98z4 + 382z3 + 702z2 + 632z + 256)zP (z) = 0 .
Proof. Here we give only an outline of the proof. The calculations in extenso a re
provided as a Mathematica notebook in the electronic supplementar y material [14]
(to be downloaded from http:/ /www.koutschan.de/data/fcc/).
The substitutions cos kj → xj transform the integrand of the four-fold integral to
f (x1, . . . , x 4, z ) = 1
(
1 − z
6 (x1x2 + x1x3 + · · · + x3x4)
)
· ∏ 4
j=1
√
1 − x2
j
. (11)
This expression is ∂-ﬁnite and thus a Gr¨ obner basis of the zero-dimensional an-
nihilating left ideal can be computed ( ann0 in the notebook). Next, operators
Aj(x2, x 3, x 4, z, D x2, D x3, D x4, D z) and Bj(x1, x 2, x 3, x 4, z, D x1, D x2, D x3, D x4, D z) for
1 ⩽ j ⩽ 4 are computed, such that Aj + Dx1Bj is an element in the left ideal gener-
ated by ann0. This fact can be easily tested by reducing it with the Gr¨ obner basis :
the remainder being 0 answers the membership question in an aﬃrmat ive way. In
the notebook, the Aj ’s are collected in the variable ann0, and the Bj’s in the variable
delta1. We conclude that A1, A2, A3, and A4 generate an annihilating left ideal
for the integral
∫ π
0 f (x1, x 2, x 3, x 4, z ) dx1. In a similar fashion, the integrations with
respect to x2, x3, and x4 are performed, yielding a single ODE in z that annihi-
lates P (z).
11
Note that this theorem conﬁrms the conjectured result given in [2]. Guttmann
also observed that the diﬀerential equation given in Theorem 1 has maximal unipotent
monodromy (MUM), i.e., its indicial equation is of the form λ n and hence has only 0
as a root, and additionally satisﬁes the Calabi-Yau condition. Many LGFs of other
lattices fall into this class, too, and therefore this fact may not se em too surprising.
In order to receive the return probability in the four-dimensional f cc lattice, holo-
nomic closure properties are applied to compute a diﬀerential equat ion for
P (z)
1 − z =
∞∑
n=0
( n∑
k=0
pk(0)
)
zn,
which in turn gives a recurrence for f (n) = ∑ n
k=0 pk(0):
(n + 2)(n + 3)2(n + 4)(35n2 + 420n + 1252)f (n) +
(n + 3)(n + 4)(595n4 + 11375n3 + 79874n2 + 244384n + 276024)f (n + 1) +
3(n + 4)(1015n5 + 24780n4 + 240253n3 + 1156976n2 +
2769392n + 2638272)f (n + 2) +
(3325n6 + 107100n5 + 1427695n4 + 10080600n3 + 39767416n2 +
83134488n + 71984160)f (n + 3) −
4(2065n6 + 62580n5 + 788848n4 + 5295615n3 + 19973086n2 +
40139838n + 33590844)f (n + 4) −
12(735n6 + 25200n5 + 359282n4 + 2725632n3 + 11601091n2 +
26259960n + 24690708)f (n + 5) +
288(35n2 + 350n + 867)(n + 6)4f (n + 6) = 0 .
The initial values
f (0) = 1 , f (1) = 1 , f (2) = 25
24 , f (3) = 19
18 , f (4) = 1637
1536 , f (5) = 549
512
are easily (of course, not by hand!) computed by counting the numb er of excursions
of length up to 5. For the return probability
R = 1 −
(
lim
n→∞
f (n)
) −1
we need to evaluate the limit of the sequence f (n). This can be done very accurately
when knowing the asymptotics of the sequence. We apply the metho d described
in [15], which has been implemented in Mathematica [16], and obtain the fo llowing
basis of asymptotic solutions:
s1(n) = 1
n2
(
− 1
2
) n (
1 − 5
6n + 67
24n2 + 1459
144n3 + O
( 1
n4
) )
,
s2(n) = 1
n2
(
− 1
3
) n (
1 − 5
2n + 51
8n2 − 143
8n3 + O
( 1
n4
) )
,
s3(n) = 1
n2
(
− 1
6
) n (
1 − 45
14n + 4633
392n2 − 112407
5488n3 + O
( 1
n4
) )
,
s4(n) = 1
n2
(
− 1
8
) n (
1 − 52
9n + 812
27n2 − 45820
243n3 + O
( 1
n4
) )
,
12
s5(n) = 1
n
(
1 − 1
n + 7
9n2 − 7
18n3 + O
( 1
n4
) )
,
s6(n) = 1 .
Obviously, the ﬁrst four solutions do not signiﬁcantly contribute as they tend to 0
very rapidly. Thus by taking into account s5(n) and s6(n) only, and computing the
asymptotic expansion to a higher order (e.g., 30), allows us to obtain (at least) 100
correct digits of the limit.
Corollary 2. The LGF of the four-dimensional fcc lattice, evaluated at z = 1 is
P (1) ≈ 1. 10584379792120476018299547088585107443954623663875285836499,
and therefore the return probability is
R ≈ 0. 09571315417256289673531676490121018570070881963801735768774.
Note: Corollaries 2 and 4 have been conﬁrmed independently by emplo ying the cer-
tiﬁed numerics implemented in the Maple package NumGfun [17].
Theorem 3. The lattice Green’s function of the ﬁve-dimensional fcc lat tice
P (z) = 1
π 5
∫ π
0
· · ·
∫ π
0
dk1 dk2 dk3 dk4 dk5
1 − z
10
(
cos k1 cos k2 + cos k1 cos k3 + · · · + cos k4 cos k5
)
satisﬁes the diﬀerential equation
16(z − 5)(z − 1)(z + 5)2(z + 10)(z + 15)(3z + 5)(15678z6 + 144776z5 +
449735z4 + 933650z3 − 1053375z2 + 3465000z − 675000)z4P (6)(z) +
8(z + 5)(3057210z12 + 97471734z11 + 1048560285z10 + 3939663705z9 −
4878146975z8 − 87265479875z7 − 304623830625z6 − 266627903125z5 +
254876515625z4 − 1289447109375z3 − 503550000000z2 +
1774828125000z − 354375000000)z3P (5)(z) +
10(27279720z13 + 923795772z12 + 11725276842z11 + 68439921540z10 +
148313757125z9 − 382134335775z8 − 3351125770500z7 − 7801785421250z6 −
3779011321875z5 − 7716298734375z4 − 39702348750000z3 +
3393646875000z2 + 23905125000000z − 5568750000000)z2P (4)(z) +
5(255864960z13 + 7892060544z12 + 92744995638z11 + 524857986060z10 +
1350059072325z9− 465440555100z8− 13545524756500z7− 26918293320000z6 −
3649915059375z5 − 77498059625000z4 − 190176960000000z3 +
40530375000000z2 + 45343125000000z − 13162500000000)zP (3)(z) +
5(496679040z13 + 13819981248z12 + 149186684934z11 + 810956145330z10 +
2287368823475z9 + 1646226060075z8 − 8282515456375z7 − 6199228765625z6 +
13367806743750z5 − 110925736437500z4 − 133825053750000z3 +
44457862500000z2 + 5055750000000z − 3240000000000)P ′′(z) +
10(167064768z12 + 4143853440z11 + 40678130502z10 + 209673119160z9 +
607021304825z8 + 689643286650z7 − 135661728250z6 + 3711617481250z5 +
2664478321875z4 − 21210430812500z3 − 7268326875000z2 +
4816462500000z − 189000000000)P ′(z) +
30(7525440z11 + 163913184z10 + 1443544710z9 + 6925739310z8 +
19123388575z7 + 21336230625z6 + 36477006875z5 + 187923165625z4 −
55567000000z3 − 346865625000z2 + 84037500000z + 27000000000)P (z) = 0 .
13
Proof. The proof is very analogous to that of Theorem 1 and is given in detail in the
supplementary material [14].
Again, we are happy to report that our proof conﬁrms the conjec tured ODE of [3].
Remarkably enough, the indicial equation of the diﬀerential equatio n presented in
Theorem 3 is λ 5(λ − 1) and hence the ODE lacks MUM. For the same reason it is
not a Calabi-Yau diﬀerential equation.
Corollary 4. The LGF of the ﬁve-dimensional fcc lattice, evaluated at z = 1 is
P (1) ≈ 1. 04885235135491485162956376369999275945402550465206640313845,
and therefore the return probability is
R ≈ 0. 04657695746384802419337442059480329107640239774632112930532.
Theorem 5. The lattice Green’s function of the six-dimensional face-c entered cubic
lattice
P (z) = 1
π 6
∫ π
0
· · ·
∫ π
0
dk1 dk2 dk3 dk4 dk5 dk6
1 − z
15
(
cos k1 cos k2 + cos k1 cos k3 + · · · + cos k5 cos k6
)
satisﬁes a diﬀerential equation of order 8 and with polynomials coeﬃcients of de-
gree 43. Its leading coeﬃcient is
z6(z − 3)(z − 1)(z + 4)(z + 5)(z + 9)(z + 15)2(z + 24)(2z + 3)(2z + 15)
×(4z + 15)(7z + 60)q(z)
where q(z) stands for a certain irreducible polynomial of degree 25, and its indicial
