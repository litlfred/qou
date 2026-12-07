---
doc_id: arxiv-1601.08181v3
doc_title: "LOCAL MIRROR SYMMETRY AND THE SUNSET FEYNMAN INTEGRAL"
section_id: sec-006-32-derivation-of-the-picard-fuchs-equation
section_title: "Derivation of the Picard-Fuchs equation"
section_number: 3.2
pages: 11-15
source_pdf: arxiv-1601.08181v3.pdf
source_sha256: 85aaa63b54897a5c
toc_source: outline
doc_brief: "LOCAL MIRROR SYMMETRY AND THE SUNSET FEYNMAN INTEGRAL — — We study the sunset Feynman integral deﬁned as the scalar two-point self-energy at two-loop order in a two dimensional space-time."
---
short and explicit derivation of the diﬀerential equation satisﬁed by the sunset integral
L⊖
(
−1
sI⊖(s)
)
=S⊖(s) (3.29)
where L⊖ is the Picard-Fuchs operator (withδs :=sd/ds)
L⊖ =δ2
s +q1(s)δs +q0(s) (3.30)
and S⊖(s) is the inhomogeneous term composed by the sum of the Yukawa coupling
Y⊖(s) and logarithmic contributions in the masses
S⊖(s) =Y⊖(s) +
3∑
i=1
ci(s) log(ξ2
i ). (3.31)
The logarithms terms arises from the Kummer quotient extension of the motive de-
scribed in section 4 and in proposition 7.2.
This diﬀerential equation has already been derived in [RT, MSWZ]. We follow
Griﬃths’approachin[Gri]forderivingthePicard-Fuchsequationfromthecohomology
of smooth projective hyperspace deﬁned by rational form inP2.
The action of the Picard-Fuchs operator onΩ⊖(s) is
L⊖ Ω⊖(s) =
(2(xyz)2
Φ3
⊖
− (3−q1(s))xyz
Φ2
⊖
+ 1−q1(s) +q0(s)
Φ⊖
)
Ω (3.32)
with Ω = xdy∧ dz + ydz ∧ dx + zdx∧ dy and where we have set Φ⊖ =
xyz(1−sφ⊖).
12 SPENCER BLOCH, MATT KERR & PIERRE V ANHOVE
ForCx,Cy,Cz homogeneous polynomials of degree 4 in(x,y,z ) the one-form
β1 = yCz−zCy
Φ2
⊖
dx + zCx−xCz
Φ2
⊖
dy + xCy−yCx
Φ2
⊖
dz (3.33)
satisﬁes(4)
dβ1 =−2(Cx∂x +Cy∂y +Cz∂z)Φ⊖
Φ3
⊖
Ω +∂xCx +∂yCy +∂zCz
Φ2
⊖
Ω. (3.36)
By choosing the polynomialsCx, Cy and Cz such that
(xyz)2 =−(Cx∂x +Cy∂y +Cz∂z)Φ⊖ (3.37)
then
2(xyz)2
Φ3
⊖
Ω =−∂xCx +∂yCy +∂zCz
Φ2
⊖
Ω +dβ1. (3.38)
The expressions of the polynomialsCx,Cy,Cz are given in Appendix B. We choose the
coeﬃcientq1(s) so that
(∂xCx +∂yCy +∂zCz) + (3−q1(s))xyz = ( ˜Cx∂x + ˜Cy∂y + ˜Cz∂z) Φ⊖ (3.39)
where ˜Cx, ˜Cy, ˜Cz are at homogeneous polynomial of degree one in(x,y,z ), which de-
tailed expressions are given in Appendix B. We ﬁnd thatq1(s) is given by
q1(s) = 2 +
4∑
i=1
1
µ2
is− 1− 2sM2− 6
s2∏4
i=1µi− 2sM2 + 3
. (3.40)
The one-form
β2 = y ˜Cz−z ˜Cy
Φ⊖
dx + z ˜Cx−x ˜Cz
Φ⊖
dy + x ˜Cy−y ˜Cx
Φ⊖
dz, (3.41)
satisﬁes
dβ2 =−∂xCx +∂yCy +∂zCz + (3−q1(s))xyz
Φ2
⊖
Ω (3.42)
+ ∂x ˜Cx +∂y ˜Cy +∂z ˜Cz
Φ⊖
Ω.
Finally choosingq0(s) such that
q0(s) =−1 +q1(s) +∂x ˜Cx +∂y ˜Cy +∂z ˜Cz (3.43)
(4)In general if deg(Ci) = 3k− 2 with i =x,y,z the one-form
β = yCz−zCy
Φk
⊖
dx + zCx−xCz
Φk
⊖
dy + xCy−yCx
Φk
⊖
dz (3.34)
satisﬁes
dβ =−k (Cx∂x +Cy∂y +Cz∂z)Φ⊖
Φk+1
⊖
Ω +∂xCx +∂yCy +∂zCz
Φk
⊖
Ω. (3.35)
13
leads to
L⊖ Ω⊖(s) =d(β1 +β2). (3.44)
The expression forq0(s) is (see (3.9) for the deﬁnitions ofM2, M4 and M6)
q0(s) =− n0
(s2∏4
i=1µi− 2sM2 + 3)∏4
i=1(µ2
is− 1)
n0 =−µ3
1µ3
2µ3
3µ3
4s6 (3.45)
+s5µ1µ2µ3µ4
(
−3M 3
2 + 12M2M4 + 12M6
)
+s4(
−18M 4
2 + 108M 2
2M4− 120M2M6− 144M 2
4
)
+s3(
26M 3
2− 96M2M4 + 324M6
)
+s2(
24M4− 15M 2
2
)
+ 3M2s.
Acting with the Picard-Fuchs operator on the sunset integral gives
S⊖(s) =
ˆ
∆
L⊖ Ω⊖ =
ˆ
∆
dβ, (3.46)
with β =β1 +β2 =βxdx +βydy +βzdz.
For evaluating this integral we consider the blow-up˜∆ of the domain of integration
∆ ={[x : y : z]∈ P2|x,y,z ≥ 0}, by putting a sphere of radiusϵ >0 around each of
the points [1 : 0 : 0], [0 : 1 : 0] and [0 : 0 : 1].
Integration by part gives the boundary contributions
S⊖(s) = lim
ϵ→0
ˆ
∂ ˜∆|x=0
(βydy +βzdz) (3.47)
+ lim
ϵ→0
ˆ
∂ ˜∆|y=0
(βxdx +βzdz)
+ lim
ϵ→0
ˆ
∂ ˜∆|z=0
(βxdx +βydy) .
Where∂ ˜∆|x=0 denote the boundary of the blown-up domain˜∆ restricted to the plane
x = 0. Settingζ =y/z in the ﬁrst integral, settingζ =z/x in the second integral and
ζ =x/y in the last integral we obtain
S⊖(s) = lim
ϵ→0
ˆ 1
ϵ
ϵ
(zβy +xβz +yβx)dζ. (3.48)
14 SPENCER BLOCH, MATT KERR & PIERRE V ANHOVE
With zβy = (a1 +b1ζ)/(ζ (ξ2
3 +ξ2
2ζ)) and yβx =−(b1 +b2ζ)/(ζ(ξ2
2 +ξ2
1ζ)) and xβz =
(−ξ2
1b2/2+b3ζ−ξ2
3a1/2ζ2)/(ζ(ξ2
1 +ξ2
3ζ)2) wherea1,b 1,b 2,b 3 are polynomials ins reading
a1 = 4(ξ2
1−ξ2
2)ξ2
3s
(
3− 3s
(
3ξ2
1 + 3ξ2
2− 7ξ2
3
)
+s2(
9ξ4
1− 10ξ2
1ξ2
2− 14ξ2
1ξ2
3 + 9ξ4
2− 14ξ2
2ξ2
3 + 5ξ4
3
)
− 3s3µ1µ2µ3µ4
(
ξ2
1 +ξ2
2−ξ2
3
))
,
and b1 is obtained froma1 by exchangingξ2 and ξ3, the coeﬃcientb2 is obtained from
a1 by exchangingξ1 and ξ3, and ﬁnally
b3 = 6ξ2
1ξ2
3
(
9−s
(
13ξ2
1 + 10ξ2
2 + 13ξ2
3
)
+s2(
ξ4
1 + 27ξ2
1ξ2
2 + 6ξ2
1ξ2
3− 8ξ4
2 + 27ξ2
2ξ2
3 +ξ4
3
)
+s3(ξ6
1 + 4ξ4
1ξ2
2−ξ4
1ξ2
3− 15ξ2
1ξ4
2− 24ξ2
1ξ2
2ξ2
3
−ξ2
1ξ4
3 + 10ξ6
2− 15ξ4
2ξ2
3 + 4ξ2
2ξ4
3 +ξ6
3)
+s4µ1µ2µ3µ4
(
2ξ4
1−ξ2
1ξ2
2− 4ξ2
1ξ2
3−ξ4
2−ξ2
2ξ2
3 + 2ξ4
3
))
.
The integral has a ﬁnite limit whenϵ→ 0 given by
S⊖(s) =Y⊖(s)− 2s∑3
i=1 log(ξ2
i )ci(s)∏4
i=1(sµ2
i− 1)(s2∏4
i=1µi + 2sM2− 3)
(3.49)
where the Yukawa coupling is given by(5)
Y⊖(s) = 2s2∏4
i=1µi− 2sM2 + 3∏4
i=1(µ2
is− 1)
. (3.50)
The coeﬃcients satisfyc1(s) +c2(u) +c3(s) = 0 and are given by
c1(s) =−2ξ2
1 +ξ2
2 +ξ2
3 (3.51)
+s
(
6ξ4
1− 7ξ2
1ξ2
2− 3ξ4
2− 7ξ2
1ξ2
3 + 14ξ2
2ξ2
3− 3ξ4
3
)
+s2(
−6ξ6
1 + 11ξ4
1ξ2
2− 8ξ2
1xi4
2 + 3ξ6
2 + 11ξ4
1ξ2
3− 3ξ4
2ξ2
3− 8ξ2
1ξ4
3− 3ξ2
2ξ4
3 + 3ξ6
3
)
−s3µ1µ2µ3µ4(2ξ4
1−ξ2
1ξ2
2−ξ4
2−ξ2
1ξ2
3 + 2ξ2
2ξ2
3−ξ4
3)
(5) By construction the Wronskian of the Picard-Fuchs operator isW⊖(s) =s−1Y⊖.
15
and c2(s) is obtained fromc1(s) by exchangingξ1 and ξ2
c2(s) =ξ2
1− 2ξ2
2 +ξ2
3
+s
(
6ξ4
2− 7ξ2
1ξ2
2− 3ξ4
1− 7ξ2
2ξ2
3 + 14ξ2
1ξ2
3− 3ξ4
3
)
(3.52)
+s2(
−6ξ6
2 + 11ξ4
2ξ2
1− 8ξ2
2xi4
1 + 3ξ6
1 + 11ξ4
2ξ2
3− 3ξ4
1ξ2
3− 8ξ2
2ξ4
3− 3ξ2
1ξ4
3 + 3ξ6
3
)
−s3µ1µ2µ3µ4(2ξ4
2−ξ2
1ξ2
2−ξ4
1−ξ2
2ξ2
3 + 2ξ2
1ξ2
3−ξ4
3).
Remark 3.1. — In the all equal masses caseξ1 = ξ2 = ξ3 = 1 we immediately have
that yβz = 0 and yβx = 0 and
xβy = 36
(s− 1)(9s− 1)(1 +ζ)2 (3.53)
leading to S⊖(s) = 6 /((9s− 1)(s− 1)) which is the Yukawa couplingY⊖(s). The
Picard-Fuchs operator reads (withδs :=sd/ds)
L⊖ =δ2
s + 2s(9s− 5)
(s− 1)(9s− 1)δs + 3s(3s− 1)
(s− 1)(9s− 1). (3.54)
The sunset integral satisﬁes the diﬀerential equation
L⊖
(
−1
sI⊖(s)
)
= 6
(9s− 1)(s− 1), (3.55)
which is equivalent to
s(9s− 1)(s− 1)d2I⊖(s)
ds2 + (9s2− 1)dI⊖(s)
ds + 1− 3s
s I⊖(s) =−6. (3.56)
This diﬀerential equation has been presented in the following matrix form in [Hennb,
eq. (4.13)]
d
ds
⃗f(s) = A0
s + A1
s− 1 + A9
9s− 1. (3.57)
The poles are located at the singular ﬁbers of the sunset elliptic curves family. The
residues are the monodromy matrices A0, A1 and A9 which are independent of s.
These squared matrices have size three which equal the (generic) rank of the all equal
masses sunset motive [BV]. This ﬁrst order equation arises from the ﬂat Gauß-Manin
connection for the coherent analytic sheaf for which the section ˜σ leads to sunset
Feynman integral according (4.2) as proven in lemma 6.21 of [BV] for the all equal
masses case.
