---
doc_id: arxiv-1108.2164v2
doc_title: "Lattice Green’s Functions of the Higher-Dimensional Face-Centered Cubic Lattices"
section_id: sec-004-14-the-diﬀerential-equation-detour
section_title: "The Diﬀerential Equation Detour"
section_number: 1.4
pages: 5-6
source_pdf: arxiv-1108.2164v2.pdf
source_sha256: 7d04e08c5129d37a
toc_source: inferred
doc_brief: "Lattice Green’s Functions of the Higher-Dimensional Face-Centered Cubic Lattices — We study the face-centered cubic lattice (fcc) in up to six di mensions."
---
The return probability in the fcc lattice in three dimensions was ﬁrst c omputed by
Watson [7] as one of the three integrals which were later named afte r him, and
which give the return probabilities in diﬀerent three-dimensional latt ices. These
probabilities can be expressed in terms of algebraic numbers, π , and values of the
Gamma function at rational arguments. For example, the probabilit y of returning to
the origin in the 3D fcc lattice is given by
1 − 16
3√
4π 4
9
(
Γ( 1
3 )
) 6 .
For the three-dimensional fcc lattice, Joyce expressed the lattic e Green’s function also
in terms of complete elliptic integrals [1], but the expression is fairly com plicated and
for the higher-dimensionsal fcc lattices no such evaluation is known at all. Similarly
we don’t know of any closed-form representation of the return pr obabilities in higher
dimensions.
Instead we will derive diﬀerential equations for the corresponding LGFs. Although
less explicit than the previously mentioned closed-form results, suc h an implicit rep-
resentation of the LGF provides considerable insight. It allows one t o compute the
number of excursions eﬃciently for any ﬁxed number of steps, as w ell as the re-
turn probability with very high precision (see Section 3). But also the diﬀerential
equations themselves reveal very interesting properties that ar e worth investigation.
To motivate our approach and to illuminate the origin of Equation (3), consider
an arbitrary lattice in /CI
d with some ﬁnite set S ⊂ /CI
d of permitted steps. Then
clearly the probability function pn(x) satisﬁes the constant-coeﬃcient recurrence
pn+1(x) = 1
|S|
∑
s∈S
pn(x − s). (6)
5
Let F (y; z) denote the multivariate generating function
F (y; z) =
∞∑
n=0
∑
x∈ /CI
d
pn(x)yxzn.
Multiplying both sides of (6) by yxzn and summing with respect to n and x gives
∞∑
n=0
∑
x∈ /CI
d
pn+1(x)yxzn = 1
|S|
∞∑
n=0
∑
x∈ /CI
d
∑
s∈S
pn(x − s)yxzn
1
z
∞∑
n=1
∑
x∈ /CI
d
pn(x)yxzn = 1
|S|
∑
s∈S
∞∑
n=0
∑
x∈ /CI
d
pn(x)yx+szn
1
z (F (y; z) − 1) = 1
|S|
∑
s∈S
ysF (y; z)
Thus we obtain
F (y; z) = 1
1 − z
|S|
∑
s∈S ys
and the LGF P (0; z) is nothing else but the constant term ⟨y0⟩F (y; z). A diﬀerential
equation for this expression can be derived from an operator of th e form
A(z, D z) + Dy1B1 + · · · + DydBd (7)
that annihilates the expression F (y; z)/ (y1 · · · yd). Here the symbol Dx denotes the
partial derivative w.r.t. x and the Bj are diﬀerential operators that may involve
y1, . . . , y d, z as well as Dy1, . . . , D yd, D z. The fact that A may only depend on z and
Dz is crucial and therefore explicitly indicated. In Section 3 we will discus s how to
ﬁnd such an operator. From
⟨
y−1
1 · · ·y−1
d
⟩
A(z, D z) F (y, z )
y1 · · ·yd
+
d∑
j=1
⟨
y−1
1 · · ·y−1
d
⟩
Dyj Bj
F (y; z)
y1 · · · yd
= 0
and the fact that the coeﬃcient of y−1 in an expression of the form Dy
∑ ∞
n=−∞ anyn
is always zero, it follows that A
(
⟨y0⟩F (y; z)
)
= A
(
P (0; z)
)
= 0. Also in Section 3
we will demonstrate how the operator (7) is used to derive a diﬀeren tial equation for
the d-fold integral
∫
· · ·
∫ dy
(y1 · · · yd)(1 − z
|S|
∑
s∈S ys) =
∫
· · ·
∫ dk
1 − zλ (k) .
