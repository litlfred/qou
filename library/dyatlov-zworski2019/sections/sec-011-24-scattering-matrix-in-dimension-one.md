---
doc_id: dyatlov-zworski2019
doc_title: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley"
section_id: sec-011-24-scattering-matrix-in-dimension-one
section_title: "Scattering matrix in dimension one"
section_number: 2.4
pages: 55-62
source_pdf: dyatlov-zworski2019.pdf
source_sha256: 694d0542c6e2ce66
toc_source: outline
doc_brief: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley — 107 sections: Front matter; PREFACE; Chapter 1. Introductio"
---
55
For that we use (2.3.5) with j = 2 and |λ| > R, and the assumption that
there are no poles of RV (λ) near Γ in a compact set. Thus we obtain:
∥EΓ(t)w1∥H2 ≤Ce−At
Z
R
e−tδ log(1+|λ|)eδT log(1+|λ|)(1 + |λ|)∥w1∥L2dλ
≤Ce−At
Z
R
(1 + |λ|)−δ(t−T)+1∥w1∥L2dλ
≤C′e−At∥w1∥L2 ,
t > T + 3/δ .
Since C∞
c ((−K, K))) ⊂H2 is dense in L2([−K, K]) the decomposition
(2.3.16) and the estimate (2.3.17) are valid for w1 ∈L2, supp w1 ⊂[−K, K]
proving theorem for w0 = 0.
The case of arbitrary w0 ∈H1
comp and w1 ≡0 follows by replacing
sin tλ/λ by cos tλ in the formula for w(t, x).
□
2.4. SCATTERING MATRIX IN DIMENSION ONE
Outside of the support of V , a solution of
(2.4.1)
(PV −λ2)u = 0
can be written as a sum of outgoing and incoming terms
u(x) = uin(x) + uout(x) ,
|x| ≥R .
Following the conventions described in the beginning of this chapter,
uin(x) = bsgn(x)e−iλ|x| ,
uout(x) = asgn(x)eiλ|x| ,
|x| ≥R .
In scattering we compare the incoming waves with the outgoing ones and
mathematically that is captured by the scattering matrix which is deﬁned
as follows
(2.4.2)
S :
b−
b+

7−→
a+
a−

.
To describe S = S(λ) at frequency λ we need to ﬁnd solutions to (2.4.1)
of the following form:
(2.4.3)
u±(x) = e±iλx + v±(x, λ)
where v±(x, λ) is outgoing. The functions v± are easily found using the
outgoing resolvent RV (λ):
(2.4.4)
v±(x, λ) = −RV (λ)

V e±iλx
.
This is well deﬁned away from the poles of RV (λ). In particular, in the
self-adjoint case that means that u± exist for λ ∈R \ 0.
56
2. SCATTERING MATRIX IN DIMENSION ONE
REMARK. The strange ± notation (which is diﬀerent than the ± notation
of (2.4.2)) is motivated by the higher dimensional setting in which ± is
replace by ω ∈Sn−1. When n = 1, S0 = {+, −}.
If we write
(2.4.5)
v±
sgn(x)(λ) := e−iλ|x|v±(x, λ) ,
|x| > R ,
then (2.4.2) shows that
S(λ) :
1
0

7−→
1 + v+
+(λ)
v+
−(λ)

,
S(λ) :
0
1

7−→

v−
+(λ)
1 + v−
−(λ)

,
(2.4.6)
which means that
(2.4.7)
S(λ) = I + A(λ) ,
A(λ) =


v+
+(λ)
v−
+(λ)
v+
−(λ)
v−
−(λ)

.
THEOREM 2.11 (Scattering matrix in terms of the resolvent).
1) The coeﬃcients of A(λ) are meromorphic functions of λ given by the
following formulæ:
(2.4.8)
vω
θ (λ) =
1
2iλ
Z
R
eiλ(ω−θ)xV (x)(1 −e−iλωxRV (λ)(eiλω•V )(x))dx ,
where θ, ω ∈{+, −}.
2) If we put Eρ(λ) : L2(R) −→C2,
(2.4.9)
Eρ(λ)u :=
Z
R
e−iλxu(x)ρ(x)dx,
Z
R
eiλxu(x)ρ(x)dx

,
where ρ ∈L∞
comp, ρV = V , then
(2.4.10)
S(λ) = I + 1
2iλEρ(λ)(I + V R0(λ)ρ)−1V Eρ(¯λ)∗.
Proof. 1. Since RV (λ) = R0(λ)(I −V RV (λ)), we have
vω
θ (λ) = −e−iλθyR0(λ)(I −V RV (λ))(V eiωλ•)(y) ,
θy > R ,
where supp V ⊂[−R, R].
Using the explicit formula for R0(λ) we then notice that for f with
supp f ⊂[−R, R],
R0(λ)f(y) = −1
2iλeiθλy
Z
R
e−iθλxf(x)dx ,
θy > R .
2.4. SCATTERING MATRIX IN DIMENSION ONE
57
Combining the two expressions we obtain (2.4.8).
2. Now we use RV (λ)V = R0(λ)(I + V R0(λ)ρ)−1V (see (2.2.9)) and (I +
V R0(λ)ρ)−1V = ρ(I + V R0(λ)ρ)−1V , so that
(2.4.11)
vω
θ (λ) = −e−iλθyR0(λ)ρ(I + V R0(λ)ρ)−1(V eiωλ•) ,
θy > R ,
and (2.4.10) follows.
□
INTERPRETATION. 1. We have v+
+(λ) = v−
−(λ). This can be seen by
comparing the values of the Wronskian:
W(u+, u−) :=

u+
u−
∂xu+
∂xu−

 =
 −2iλ(1 + v−
−) ,
x < −R ,
−2iλ(1 + v+
+) ,
x > R .
Since W is constant, it follows that for λ̸ = 0, v+
+(λ) = v−
−(λ).
2. The coeﬃcients vω
θ (λ) have important physical interpretations:
t(λ) = 1 + v±
±(λ) is the transmission coeﬃcient,
r+(λ) = v−
+(λ) is the right reﬂection coeﬃcient,
r−(λ) = v+
−(λ) is the left reﬂection coeﬃcient.
(2.4.12)
This interpretation follows from comparing (2.4.2) and (2.4.6).
3. Changing λ to −λ in the deﬁnition of S(λ) shows that when S(λ) and
S(−λ) both exist then
(2.4.13)
S(−λ) = JS(λ)−1J,
J :=
0
1
1
0

.
4. When V is real and λ ∈R \ {0} and u solves (2.4.1) we can also take
Wronskians of u and ¯u:
W(u, ¯u) =
 iλ(|a−|2 −|b+|2),
x < −R
iλ(|b−|2 −|a+|2),
x > R ,
which means S given by (2.4.2) is unitary. Hence we obtain unitarity of
the scattering matrix: S(λ)∗= S(λ)−1. A meromorphic continuation of this
equality gives
(2.4.14)
V ∈L∞
comp(R; R) =⇒S(¯λ)∗= S(λ)−1 ,
λ ∈C .
This implies that vω
θ (λ) are holomorphic for λ ∈R.
REMARK. As already remarked above we should think of ± as the element
of the “sphere”, S0, in one dimensional space.
As we will see the same
formula is valid in dimension n with θ, ω ∈Sn−1. The scattering “matrix” is
then given as the sum of the idenity and an operator deﬁned by an integral
kernel (2.4.8) in Sn−1 × Sn−1. Of course the interpretation of reﬂected and
transmited waves is then less clear.
58
2. SCATTERING MATRIX IN DIMENSION ONE
The representation given in Theorem 2.11 gives us important estimates
for the coeﬃcients of the scattering matrix in the physical half plane, Im λ ≥
0:
THEOREM 2.12 (Estimates on the scattering matrix). For
Im λ ≥0 ,
|λ| ≥C0 ,
we have
(2.4.15)
∥e∓iλxRV (λ)V e±iλ•∥L2→L∞≤C1
|λ|.
Consequently, (2.4.8) implies that for Im λ ≥0, |λ| ≥C0,
v+
+(λ) =
1
2iλ

bV (0) + O(1/|λ|)

,
v−
−(λ) =
1
2iλ

bV (0) + O(1/|λ|)

.
(2.4.16)
REMARK. The estimate (2.4.15) implies that ∥e∓iλxRV (λ)(V e±iλ•)∥L∞≤
C1/|λ| for Im λ ≥0, |λ| ≥C0: we simply apply the operator to 1lsupp V . That
particular estimate will be used to obtain (2.4.16).
Proof. 1. Let
Rω
0 (λ) := e−iλωxR0(λ)eiλω•.
Its Schwartz kernel given by
(2.4.17)
Rω
0 (λ, x, y) := e−iλωxR0(λ, x, y)eiλωy = i
2λeiλ(|x−y|−ω(x−y)).
As |x −y| −ω(x −y) ≥0, (2.4.17) shows that for Im λ ≥0 we have
∥V Rω
0 (λ)ρ∥L2→L2 ≤C/|λ|.
Hence the Neumann series for (I + V Rω
0 (λ)ρ)−1 converges for Im λ ≥0,
|λ| > C0. Similarly,
Rω
0 (λ)ρ = O(1/|λ|) : L2 →L∞,
Im λ ≥0 .
2. Recalling (2.2.9),
RV (λ)V = R0(λ)(I + V R0(λ)ρ)−1V
we see
e−iωλxRV (λ)V eiωλ• = e−iωλxR0(λ)eiωλ• 
e−iωλ•(I + V R0(λ)ρ)−1eiωλ•
V
= Rω
0 (λ)(I + V Rω
0 (λ)ρ)−1V,
where for Im λ > 0 and |λ| > C0 the convergence is guaranteed by estimates
in Step 1. The same estimates then imply (2.4.15). The asymptotic formulas
(2.4.16) then follow from the expression for vω
ω in (2.4.8).
□
2.4. SCATTERING MATRIX IN DIMENSION ONE
59
REMARKS. 1. We should stress that unlike many results in this chapter
the statements about the scattering matrix for λ real remain valid for real-
valued potentials satisfying very weak decay conditions – see [Me85] for one
account of that and for references.
2. The scattering matrix can also be described in the following way:
(2.4.18)
S(λ) =


iλ
b
X(λ)
bY (λ)
b
X(λ)
bY (−λ)
b
X(λ)
iλ
b
X(λ)

,
where X and Y are naturally deﬁned distributions, compactly supported in
the case when V is compactly supported – see Fig. 2.5. We do not use this
representation here but it can be very helpful in the study of resonances
(which are then the zeros of b
X) and also of inverse problems – see Melin
[Me85] and [TZ01],[Zw87],[Zw01].
The determinant of the scattering matrix is related to the determinant
deﬁned by (2.2.28):
THEOREM 2.13 (A determinant identity). For V, ρ ∈L∞
comp satifying
ρ V = V , let
D(λ) := det(I + V R0(λ)ρ) .
Then
(2.4.19)
D(−λ)
D(λ) = det S(λ) ,
where S(λ) is the scattering matrix.
Proof. 1. In the notation of (2.4.9) we write
(2.4.20)
ρ(R0(λ) −R0(−λ))ρ = i
2λEρ(¯λ)∗Eρ(λ) ,
that is
(2.4.21)
Eρ(¯λ)∗Eρ(λ) = ρ(x)eiλx ⊗ρ(y)e−iλy + ρ(x)e−iλx ⊗ρ(y)eiλy .
2. We now write
(I + V R0(−λ)ρ) =
(I + V R0(λ)ρ)
 I −(I + V R0(λ)ρ)−1V (R0(λ) −R0(−λ)) ρ

=
(I + V R0(λ)ρ)(I −(I + V R0(λ)ρ)−1(iV Eρ(¯λ)∗Eρ(λ)/2λ)) =
(I + V R0(λ)ρ) (I + T(λ)) ,
where we deﬁned
(2.4.22)
T(λ) :=
1
2iλ(I + V R0(λ)ρ)−1V Eρ(¯λ)∗Eρ(λ) .
60
2. SCATTERING MATRIX IN DIMENSION ONE
x
y
0
a
b
x = y
(b, b)
(b, 2a −b)
supp Y ⊂[2a, 2b]
supp X ⊂[−2(b −a), 0]
ch supp V = [a, b]
Figure 2.5. The distributions X and Y appearing in (2.4.18) are de-
ﬁned as follows: suppose that the convex hull of supp V is given by
[a, b] and solve (∂2
y −∂2
x + V (x))A−(x, y) = 0 with A−(x, y) = δ(x −y),
x < a.
The support of ∂yA−(x, y) is shaded in the ﬁgure (A−(x, y)
could be equal to a non-zero constant in the cone on the left.)
For
x > b, ∂yA−(x, y) solves the free wave equation and hence ∂yA−(x, y) =
X(x −y) + Y (x + y) where X, Y ∈D′(R) and supp X ⊂[−2(b −a), 0],
supp Y ⊂[2a, 2b]. The original proof of Theorem 2.16 in [Zw87] pro-
ceeded by showing that the convex hull of supp X is [−2(b −a), 0] and
then applying a theorem of Titchmarsh [H¨oII, Theorem 16.1.9] on the
counting of zeros of Fourier transforms. In Melin’s treatment [Me85]
(inspired by Faddeev, Gelfand–Levitan and Deift–Trubowitz) of the in-
verse problem on the line, A−(x, y) is the Schwartz kernel of an operator
intertwining −∂2
x + V (x) and −∂2
x.
We note that T(λ) : L2 →L2 is a ﬁnite rank operator.
3. Hence to prove (2.4.19) we need to show that
(2.4.23)
detC2S(λ) = detL2(I + T(λ)) ,
Putting
A := (2iλ)−1(I + V R0(λ)ρ)−1)V E(¯λ)∗,
B = E(λ)
we have T(λ) = AB. On the hand (2.4.10) shows that S(λ) = I + BA.
Hence (2.4.23) follows from (B.5.18): det(I + AB) = det(I + BA).
□
2.4. SCATTERING MATRIX IN DIMENSION ONE
61
The multiplicity of a pole of S(λ) and S(λ)−1 is deﬁned using the de-
terminant of the scattering matrix. The poles of the scattering matrix are
sometimes called scattering poles. Theorem 2.13 combined with Theorem
2.8 gives
THEOREM 2.14 (Multiplicities of scattering poles in one dimen-
sion). The multiplicity of a scattering pole deﬁned by
(2.4.24)
mS(λ) = −1
2πi tr
I
λ
S(ζ)−1∂ζS(ζ)dζ ,
where the integral is over a positively oriented circle which includes λ and
no other pole or zero of det S(λ), is related to the multiplicity of a scattering
resonance (2.2.11) as follows:
(2.4.25)
mS(λ) = mR(λ) −mR(−λ) .
The scattering matrix is always holomorphic and unitary at zero, and
thus does not ‘see’ the resonance at zero directly. However, we have the
following
THEOREM 2.15 (Scattering matrix at zero). For V ∈L∞
comp(R; R)
we have
1) If 0 is not a pole of RV , then S(0) = −J, where J is deﬁned in (2.4.13).
2) If 0 is a pole of RV and c± ∈R\0, c2
++c2
−= 1, are deﬁned in Theorem 2.7,
then
S(0) =
 2c−c+
c2
+ −c2
−
c2
−−c2
+
2c−c+

.
Proof. 1. Suppose ﬁrst that 0 is not a resonance. Then v±(x, 0), as deﬁned
by (2.4.4), is outgoing by Theorem 2.4.
However, the function 1 is also
outgoing at λ = 0, which means that u±(x, 0) are outgoing solutions to the
equation PV u = 0. By another application of Theorem 2.4, we see that
u± = 0. Then v± = −1, and it remains to use (2.4.5).
2. Suppose now that 0 is a resonance. By Theorem 2.7,
RV (λ) = A(λ) + i
λu1 ⊗u1,
where A(λ) is holomorphic near 0, PV u1 = 0, and u1(x) = c± for ±x ≫1.
We have
Z
u1(x)V (x) dx =
Z
u′′
1(x) dx = 0
