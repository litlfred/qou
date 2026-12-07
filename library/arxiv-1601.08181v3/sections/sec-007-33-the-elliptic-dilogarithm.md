---
doc_id: arxiv-1601.08181v3
doc_title: "LOCAL MIRROR SYMMETRY AND THE SUNSET FEYNMAN INTEGRAL"
section_id: sec-007-33-the-elliptic-dilogarithm
section_title: "The elliptic dilogarithm"
section_number: 3.3
pages: 15-20
source_pdf: arxiv-1601.08181v3.pdf
source_sha256: 85aaa63b54897a5c
toc_source: outline
doc_brief: "LOCAL MIRROR SYMMETRY AND THE SUNSET FEYNMAN INTEGRAL — — We study the sunset Feynman integral deﬁned as the scalar two-point self-energy at two-loop order in a two dimensional space-time."
---
expression of the sunset integralI⊖(s) in (3.1) in term of the elliptic dilogarithms. A
derivation via motives will given in section 4.
16 SPENCER BLOCH, MATT KERR & PIERRE V ANHOVE
We start by considering the ratio of the coordinates on the sunset cubic curve as
functions on C×/qZ
X
Z (x) = θ1(x/x(Q1))θ1(x/x(P3))
θ1(x/x(P1))θ1(x/x(Q3))
Y
Z (x) = θ1(x/x(Q2))θ1(x/x(P3))
θ1(x/x(P2))θ1(x/x(Q3)). (3.58)
where x(P ) is the representation of the pointP inE⊖ ≃ C×/qZ using the map of
section 3.1.1, andθ1(x) is the Jacobi theta function
θ1(x) =q
1
8
x1/2−x−1/2
i
∏
n≥1
(1−qn)(1−qnx)(1−qn/x). (3.59)
We evaluate the integral
F (x) =−
ˆ x
x0
log
(X
Z (y)
)
d logy (3.60)
where x0 is an arbitrary origin that will cancel in the ﬁnal answer. We ﬁnd
F (x) =F (x0) +E2(x/x(P1)) +E2(x/x(Q3)) (3.61)
−E2(x/x(P3))−E2(x/x(Q1))
where E2(x) is the elliptic dilogarithm
E2(x) =
∑
n≥0
Li2 (qnx)−
∑
n≥1
Li2 (qn/x) + 1
4 (log(x))2− iπ log(x) (3.62)
Using the 2-torsion relationsx(Qi) =−x(Pi) for i = 1, 2, 3 we can rewriteF (x) as
F (x) = ˆE2(x/x(P1))− ˆE2(x/x(P3)) + iπ
2 log
(x(P1)
x(P3)
)
+F (x0), (3.63)
where
ˆE2(x) =
∑
n≥0
(Li2 (qnx)−Li2 (−qnx)) (3.64)
−
∑
n≥1
(Li2 (qn/x)−Li2 (−qn/x)) .
With this we can evaluate on the zero or poles ofY/Z
L2
{X
Z,Y
Z
}
=F (x(P3)) +F (x(Q2))−F (x(P2))−F (x(Q3)). (3.65)
17
The origin of the integralF (x0) has cancelled in the expression. Using the expression
for F (x) in (3.63) one gets
L2
{X
Z,Y
Z
}
= ˆE2
(−x(P2)
x(P1)
)
− ˆE2
(x(P2)
x(P1)
)
+ ˆE2
(x(P2)
x(P3)
)
(3.66)
− ˆE2
(−x(P2)
x(P3)
)
+ ˆE2
(x(P3)
x(P1)
)
− ˆE2
(−x(P3)
x(P1)
)
+ ˆE2(−1)− ˆE2(1).
Noticing the following properties of the functionˆE2(x)
ˆE2(−x) =− ˆE2(x) (3.67)
ˆE2(1/x) =− ˆE2(x) +Li2 (x)−Li2 (−x) +Li2
(1
x
)
−Li2
(
−1
x
)
together with the dilogarithm functional equation
Li2 (x) +Li2 (1/x) =−π2
6 − 1
2 log(−x)2 (3.68)
we can reduce the expression forL2{X/Z,Y/Z} to
L2
{X
Z,Y
Z
}
= 2 ˆE2
(x(P1)
x(P2)
)
+ 2 ˆE2
(x(P2)
x(P3)
)
+ 2 ˆE2
(x(P3)
x(P1)
)
(3.69)
+ π2
4 − iπ log
(x(P1)
x(P2)
)
.
The elliptic dilogarithm ˆE2(x) is not invariant underq-translation and transforms ac-
cording
ˆE2(qx) = ˆE2(x)− π2
2 + iπ log(x) (3.70)
ˆE2(x/q) = ˆE2(x) +π2
2 − iπ log(x/q). (3.71)
This is because the Feynman integral we are studying is a multivalued function.
Shifting the representativex(P ) of the pointP in C×/qZ changes the expression for
L2
{X
Z, Y
Z
}
modulo iπ logq, iπ log(x(P1)), iπ log(x(P2)) or iπ log(x(P3)).
In order to ﬁx this ambiguity we symmetrize the computation by summing other all
the other choices to get
L2 :=L2
{X
Z,Y
Z
}
+L2
{X
Y ,Z
Y
}
+L2
{Y
X, Z
X
}
(3.72)
= 6 ˆE2
(x(P1)
x(P2)
)
+ 6 ˆE2
(x(P2)
x(P3)
)
+ 6 ˆE2
(x(P3)
x(P1)
)
+ 3π2
4 .
18 SPENCER BLOCH, MATT KERR & PIERRE V ANHOVE
3.3.1. The all equal masses case. — It was shown in [BV] that the all equal masses
case ξ1 =ξ2 =ξ3 = 1 sunset integral is given by
I⊖(s⊖(q)) = ϖr
π
(
iπ2 (1− 2τ) + E⊖(q)
)
(3.73)
where q = exp(2πiτ) with τ =ϖc/ϖr the period ratio ands⊖ is the Hauptmodul
s⊖(q)−1 = 9 + 72η(q2)
η(q3)
(η(q6)
η(q)
)5
(3.74)
and E⊖(q) is the elliptic dilogarithm evaluated that the sixth root of unityζ6 =e
iπ
3
E⊖(q) = 1
2i
∑
n≥1
(
Li2 (qnζ6) +Li2
(
qnζ2
6
)
−Li2(qnζ4
6)−Li2
(
qnζ5
6
))
(3.75)
+ 1
4i
(
Li2 (ζ6) +Li2(ζ2
6)−Li2
(
ζ4
6
)
−Li2
(
ζ5
6
))
.
Noticing that
2iE⊖(q) = ˆE2(ζ2
6) +ζ(2) (3.76)
and since when all the masses are equal the image inC×/qZ of the pointsx(Pi) = ζi
6
with i = 1, 2, 3, we have
L2
{X
Z,Y
Z
}
= 2iE⊖(q) + 11π2
3 . (3.77)
Showingthattheallequalmassessunsetintegralisequaltotheregulator(3.77)modulo
periods of the elliptic curves
I⊖≡ ϖr
2πiL2
{X
Z,Y
Z
}
mod periods. (3.78)
3.3.2. Three masses case. — In the three masses case the sunset integral in (3.1) is
given by
I⊖(s)≡ iϖr
π
(
ˆE2
(x(P1)
x(P2)
)
+ ˆE2
(x(P2)
x(P3)
)
+ ˆE2
(x(P3)
x(P1)
))
mod periods (3.79)
An expression in terms of multiple polylogarithms has been presented in [ABW2,
ABW3, ABW4, ABW5]. It would be interesting to relate these results.
A proof is given in section 4 using a motivic approach. In this section we present
numerical veriﬁcation of this expression for the sunset integral.
According (3.70) the elliptic dilogarithm ˆE2(x) is not invariant under the change
x(Pi) → qx(Pi) therefore the expression in (3.79) shifts by iπ logq. Therefore by
changing the representative ofP1, P2 and P3 in C×/qZ one can change the coeﬃcients
of the periods of the elliptic curve freely.
19
3.3.3. Numerical checks. — We have made some numerical checks (see table 1 on
page 19) of this relation usingPARI/GP [Pari]. For given values of the masses ands
we have searched for an integer linear dependence of the vector
v =
[
I⊖(s)− iϖr
π L2
{X
Z,Y
Z
}
, iπϖr, iπϖc
]
(3.80)
using the lindep command of PARI/GP. The vector is composed of the sunset integral
evaluated using the Bessel integral representation [GKPa, BBDG, GKPb, Va]
I⊖(s) =
ˆ ∞
0
4xI0(
√
s−1x)
3∏
i=1
K0(ξix)dx, (3.81)
the regulator evaluated as
L2
{X
Z,Y
Z
}
= ˆE2 (x12) + ˆE2 (x23) + ˆE2 (x31) (3.82)
where xij = x(Pi)/x(Pj) in C×/qZ. Since we can easily follow the change of the
expression under aq-translation of the points, we have made some choices such that
the relation between the sunset integral and the regulator is modulo periods of the
elliptic curves with simple rational coeﬃcients, keeping the relationx12x23x31 = 1.
For instance in table 1 for the case(ξ1,ξ 2,ξ 3,s−1) = (1, 2, 3, 3), we show how theq-
translations (x12,x 31)→ (qx12,x 31/q) aﬀect the result modulo periods of the elliptic
curve.
ξ1,ξ 2,ξ 3,s−1 x21 x32 q lindep(v) prec
1, 2, 8, 2 −0.00931124 + 0.0160094i 4.87147− 5.50124i 0.136089 [4, 3,−8] 2 10−36
1, 2, 8, 6 −0.00640431 + 0.00671999i 6.17736− 8.34052i 0.0963482 [4, 3,−8] 2 10−36
1, 2, 3, 2 0.0733690− 0.108597i 0.797236− 0.603668i −0.131059 [4, 1, 0] 6 10−37
1, 2, 3, 2 −0.00961565 + 0.0142326i −6.08304 + 4.60608i −0.131059 [4,−5, 8] 6 10−37
1, 2, 3, 3 −0.723282− 0.690553i −0.145143− 0.107284i −0.180489 [4, 3,−8] 5 10−37
1, 5, 7, 3 −0.481821 + 0.876270i −0.0416592 + 0.0163910i −0.0447678 [4,−5, 8] 10−37
1, 5, 7, 7 −0.766655 + 0.642059i −7.08429 + 2.58610i −0.132599 [4,−5, 8] 7 10−38
3, 5, 7, 3 0.199999 + 0.979796i −6.29720 + 3.35123i −0.140185 [4,−5, 8] 7 10−38
3, 5, 7, 7 −0.199528 + 0.979892i −5.76891 + 4.08260i −0.141495 [4,−5, 8] 5 10−38
Table 1. Results of linear dependence of vectorv deﬁned in (3.80) using the
PARI/GP command lindep(v). The last column gives the absolute value for
the numerical evaluation linear relations.
20 SPENCER BLOCH, MATT KERR & PIERRE V ANHOVE
