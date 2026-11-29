---
doc_id: jensen-nenciu2006a
doc_title: "The Fermi Golden Rule and its Form at Thresholds in Odd Dimensions"
section_id: sec-002-3-threshold-eigenvalues-in-the-case-of-odd-dimen
section_title: "Threshold eigenvalues in the case of odd dimensions"
section_number: 3
pages: 7-15
source_pdf: jensen-nenciu2006a.pdf
source_sha256: e99a95b9c1173bf1
toc_source: inferred
doc_brief: "The Fermi Golden Rule and its Form at Thresholds in Odd Dimensions — Let H be a Schr¨odinger operator on a Hilbert space H, such that zero is a non- degenerate threshold eigenvalue of H with"
---
Threshold eigenvalues in the case of odd dimensions
In this case the ingredient is the expansion of G(z) around z = 0.
For the examples
considered here, the corresponding expansions are provided by the results or methods in
[18, 17, 25, 19]. In this section we shall use this expansion in a somewhat abstract setting,
having in mind Schr¨odinger and Dirac operators in odd dimensions. More precisely, we
assume H and W to satisfy the following conditions (A1)–(A5). Here ρ(H) denotes the
resolvent set, and σ(H) the spectrum, with standard notation for the components of the
spectrum.
7
Assumption 3.1. (A1) There exists a > 0, such that (−a, 0) ⊂ρ(H) and [0, a] ⊂σess(H).
(A2) Assume that zero is a nondegenerate eigenvalue of H: HΨ0 = 0, with ∥Ψ0∥= 1,
and there are no other eigenvalues in [0, a]. Let P0 = |Ψ0⟩⟨Ψ0| be the orthogonal
projection onto the one-dimensional eigenspace.
(A3) Assume
⟨Ψ0, WΨ0⟩= b > 0.
(3.1)
(A4) For Re κ ≥0 and z ∈C \ [0, ∞) we let
κ = −i√z,
z = −κ2.
(3.2)
There exist N ∈N and δ0 > 0, such that for κ ∈{κ ∈C | 0 < |κ| < δ0, Re κ ≥0} we
have
A(H + κ2)−1A∗= 1
κ2 eP0 +
N
X
j=−1
eGjκj + κN+1 eGN(κ),
(3.3)
where
eP0 = AP0A∗,
(3.4)
eGj
are bounded and self-adjoint,
(3.5)
eG−1
is of ﬁnite rank and self-adjoint,
(3.6)
eGN(κ)
is uniformly bounded in κ.
(3.7)
Taking into account that (remember that Q0 = 1 −P0)
(H + κ2)−1 = 1
κ2P0 + Q0(H + κ2)−1Q0,
(3.8)
one has from (3.3), (3.4), and (3.8) that
G(z) =
N
X
j=−1
eGjκj + κN+1 eGN(κ).
(3.9)
From (3.9) we get
⟨Ψ0, A∗DG(z)DAΨ0⟩=
N
X
j=−1
gjκj + κN+1gN(κ),
(3.10)
where
gj = ⟨Ψ0, A∗D eGjDAΨ0⟩,
(3.11)
gN(κ) = ⟨Ψ0, A∗D eGN(κ)DAΨ0⟩.
(3.12)
Notice that due to (3.5) we have
gj = gj.
(3.13)
Finally, we need one further assumption.
8
Assumption 3.2. (A5) There exists an odd integer, −1 ≤ν ≤N, such that
gν̸ = 0,
eGj = 0
for j = −1, 1, . . . , ν −2.
(3.14)
A few remarks about the above assumptions: (A1) is nothing but the fact that we
consider the perturbation of eigenvalues lying at a threshold, and that the threshold is not
embedded in the essential spectrum. Assumptions (A2) is a simplifying “nondegeneracy”
condition. There are many interesting cases from a physical point of view, where these two
assumptions do not hold. The assumption (A3) is essential. It assures that the perturbation
“pushes” the eigenvalue into the positive continuum at a rate of order ε, while (A5) implies
(see below) that the “width” Γ(ε) behaves as ε2+(ν/2), as ε →0. If (A3) does not hold,
and the perturbation pushes the eigenvalue into the continuum at a rate as say ε2, then
an exponential decay law may not exist. Let us note that for every odd ν ≥−1 there are
examples where (A5) holds with that choice of ν. See Section 5.3. We shall consider the
problem of relaxing these assumptions in subsequent work. Assumption (A4) is our main
tool. In particular, it implies that on (0, δ2
0] the spectrum of H is absolutely continuous.
We also notice that from (2.13), (3.10), and the ﬁrst resolvent equation, it follows that
iν−1gν < 0.
(3.15)
By the heuristics of naive perturbation theory, one expects that the perturbation turns
the zero eigenvalue into a “resonance”, whose real part, up to errors of order ε2, equals bε.
(Note that if (3.1) does not hold, then the eigenvalue may turn into an isolated eigenvalue
of H(ε).)
This suggests to take the interval of “relevant energies” to be contained in
( 1
2bε, 3
2bε):
Iε ⊂( 1
2bε, 3
2bε).
(3.16)
Now the idea of the proof that Agε(t) has the form of the right-hand side of (2.3), is
very simple: On the interval Iε the function Im(F(x + i0, ε)−1) can be approximated by a
Lorentzian function, whose parameters give λ(ε). There are two error terms to be taken
into account. The ﬁrst one is coming from approximating Im(F(x + i0, ε)−1) on Iε by a
Lorentzian function, and the second one from the Lorentzian integral on R \ Iε. While the
ﬁrst one is increasing with the length of Iε, the second one is decreasing. The length of Iε
will be chosen as to balance between the two.
In what follows for ε suﬃciently small is a shorthand expression for there exists ε0 such
that for 0 < ε ≤ε0 the given statement holds. All the constants appearing below are ﬁnite
and strictly positive. Consider
Dε = {z = x + iη | x ∈( 1
2bε, 3
2bε), 0 < |η| < (εb)2+ ν+1
2 }.
(3.17)
Lemma 3.3. Let
p(ν) = min{2, 2 + ν
2
}.
(3.18)
Then for ε suﬃciently small, and for z ∈Dε, we have
F(z, ε) = H(z, ε) + r(z, ε),
(3.19)
9
with
sup
0<ε<ε0
z∈Dε
ε−(2+p(ν)+ ν
2 )|r(z, ε)| < ∞,
(3.20)
and for ν = −1
H(z, ε) = εb −z −ε2g−1κ−1,
(3.21)
while for ν ≥1
H(z, ε) = εb −z −ε2
aν(ε)κν + gν+2κν+2 +
ν+3
2
X
j=0
fj(ε)κ2j
.
(3.22)
Here (see (3.11) for gj)
aν(ε) = gν −ε⟨Ψ0, A∗D( eGν eG0 + eG0 eGν)DAΨ0⟩,
(3.23)
the fj(ε) are polynomials with real coeﬃcients of degree at most 2 + ν−1
2 , and
f0(ε) = g0 + O(ε).
(3.24)
Proof. The crucial point is that (and this is one of the reasons for our conditions on Iε),
since Dε is “far” from the origin,
sup
z∈Dε
ε∥G(z)∥≤
(
Cε1/2
for ν = −1,
Cε
for ν > −1.
Accordingly, for suﬃciently small ε we have
sup
z∈Dε
∥(D + εG(z))−1∥≤2,
(3.25)
and then from (2.14)
F(z, ε) = εb −z −ε2D
Ψ0, A∗ m
X
k=0
(−ε)k(DG(z)D)k+1
AΨ0
E
+ qm(z, ε).
(3.26)
By choosing m = 0 for ν = −1, m = 1 for ν = 1, and m = 1 + ν+3
2
for ν > 1, qm(z, ε)
satisﬁes (3.20), i.e.
sup
0<ε<ε0
z∈Dε
ε−(2+p(ν)+ ν
2 )|qm(z, ε)| < ∞.
(3.27)
Plug the expansion (3.10) into (3.26) with N = −1 for ν = −1, N = 3 for ν = 1, and
N = ν +5 for ν > 1, and then keep in H(z, ε) all the terms, which do not satisfy (3.27).
10
Consider now the function H(z, ε). From the deﬁnition of Dε, it follows that for z ∈Dε
one has | Im κν| ≥Cεν/2 and | Im κ2| ≤Cε2+ ν+1
2 . Since all the coeﬃcients appearing in the
deﬁnition of H(z, ε) are real, it follows that for suﬃciently small ε we have
inf
z∈Dε|Im H(z, ε)| ≥Cε2+ ν
2 .
(3.28)
Obviously, H(z, ε) has limits as η →0,
H±(x, ε) = lim
η↘0 H(x ± iη, ε).
(3.29)
Now (2.8) implies that η Im F(x + iη, ε) < 0, and then from (3.28) and Lemma 3.3, it
follows that
η Im H(x + iη, ε) < 0.
(3.30)
Notice also that
H+(x, ε) = H−(x, ε),
(3.31)
and on Iε we have
|H±(x, ε)| ≥|Im H±(x, ε)| ≥Cε2+ ν
2 .
(3.32)
Let R(x, ε) and I(x, ε) be the real and the imaginary parts of H+(x, ε), respectively,
such that
H±(x, ε) = R(x, ε) ± iI(x, ε).
(3.33)
From (3.22) one has
R(x, ε) = εb −x −ε2
ν+3
2
X
j=0
(−x)jfj(ε)
(3.34)
(for ν = −1 the sum in the right-hand side of (3.34) is zero, see (3.21)). For ε suﬃciently
small we have R( εb
2 , ε) > 0 and R( 3εb
2 , ε) < 0, and for x ∈[ εb
2 , 3εb
2 ],
−3
2 < d
dxR(x, ε) < −1
2.
(3.35)
This implies that for suﬃciently small ε the equation R(x, ε) = 0 has a unique solution
x0(ε), i.e.
R(x0(ε), ε) = 0.
(3.36)
In addition,
x0(ε) = εb + O(ε2).
(3.37)
Let now (see (3.33))
Γ(ε) = −I(x0(ε), ε).
(3.38)
Notice that for suﬃciently small ε (see (3.30) and (3.15)) we have Γ(ε) > 0.
At this
point we make the choice for Iε as follows (notice that for all ν and suﬃciently small ε,
Iε ⊂( εb
2 , 3εb
2 )):
11
Iε =
(
[x0(ε) −1
4bε, x0(ε) + 1
4bε]
for ν = −1, 1,
[x0(ε) −Γ(ε)
ε2 , x0(ε) + Γ(ε)
ε2 ]
for ν > 1.
(3.39)
The next lemma estimates the error, when F(z, ε) is replaced with H(z, ε).
Lemma 3.4. For suﬃciently small ε we have

Agε(t) −1
2πi
Z
Iε
e−ixt

1
H+(x, ε) −
1
H−(x, ε)

dx

 ≤Cεp(ν).
(3.40)
Proof. For suﬃciently small ε, and z ∈Dε, we have
|F(z, ε)| ≥1
2|H(z, ε)|.
(3.41)
Indeed, from Lemma 3.3 follows
|F(z, ε)| ≥|H(z, ε)| −Cε2+p(ν)+ ν
2 ,
which together with (3.28), and the fact that p(ν) ≥1
2, implies (3.41). Furthermore, from
Lemma 3.3 and (3.41) follows

 1
2πi
Z
Iε
e−ixt

1
F(x + iη, ε) −
1
H(x + iη, ε)

dx

 ≤Cε2+p(ν)+ ν
2
Z
Iε
1
|H(x + iη, ε)|2dx.
The estimate (3.28) implies that
1
|H(x+iη,ε)|2 is uniformly bounded for a ﬁxed ε. Take the
limit η ↘0 to get

lim
η↘0
1
2πi
Z
Iε
e−ixt

1
F(x ± iη, ε) −
1
H(x ± iη, ε)

dx

 ≤Cε2+p(ν)+ ν
2
Z
Iε
1
|H±(x, ε)|2dx.
(3.42)
Now due to (3.32), (3.35), and (3.36) we have
|H±(x, ε)| ≥C
p
(x −x0(ε))2 + ε4+ν,
(3.43)
and then
ε2+p(ν)+ ν
2
Z
Iε
1
|H±(x, ε)|2dx ≤εp(ν)
Z ∞
−∞
ε
4+ν
2
(x −x0(ε))2 + ε4+ν dx = εp(ν)
Z ∞
−∞
1
x2 + 1dx,
(3.44)
and the proof of the lemma is ﬁnished.
We want to replace H±(x, ε) with the following function
L±(x, ε) = −(x −x0(ε)) ± iI(x0(ε), ε).
(3.45)
Inserted into (3.40), L±(x, ε) leads to a Lorentzian function. The next lemma estimates
the error, when H±(x, ε) is replaced by L±(x, ε).
12
Lemma 3.5. For suﬃciently small ε we have

Z
Iε
e−ixt

1
H±(x, ε) −
1
L±(x, ε)

dx

 ≤Cεp(ν).
(3.46)
Proof. As in the proof of Lemma 3.3 we have to estimate H±(x, ε)−L±(x, ε). From (3.21),
(3.22), and (3.29) we have
sup
x∈Iε


 d2
dx2 R(x, ε)

 +

 d
dxR(x, ε) + 1


≤Cε2
(3.47)
and
sup
x∈Iε

 d
dxI(x, ε)

 ≤Cε1+ ν
2 ; sup
x∈Iε

 d2
dx2I(x, ε)

 ≤Cε
ν
2 .
(3.48)
Then from the Taylor expansion (with remainder) we get (see (3.47) and (3.48))
|H±(x, ε) −L±(x, ε) −(1 + d
dxH±(x0(ε), ε))(x −x0(ε))| ≤Cεmin{2, ν
2 }|x −x0(ε)|2,
(3.49)
|H±(x, ε) −L±(x, ε)| ≤Cεp(ν)|x −x0(ε)|.
(3.50)
Now
1
H±(x, ε) −
1
L±(x, ε) = L±(x, ε) −H±(x, ε)
L±(x, ε)2
+ (L±(x, ε) −H±(x, ε))2
L±(x, ε)2H±(x, ε)
(3.51)
From (3.51), (3.49), (3.50), and the fact that (see (3.43) or (3.47))
|H±(x, ε)| ≥|R(x, ε)| ≥C|x −x0(ε)|
(3.52)
we get:

Z
Iε
e−ixt

1
H±(x, ε) −
1
L±(x, ε)

dx

 ≤|1 + d
dxH±(x0(ε), ε)|

Z
Iε
e−ixt(x0(ε) −x)
L±(x, ε)2 dx

+ Cεmin{2, ν
2 }
Z
Iε
|x −x0(ε)|2
|L±(x, ε)|2 dx + Cε2p(ν)
Z
Iε
|x −x0(ε)|
|L±(x, ε)|2 dx.
(3.53)
With the notation l(ε) = 1
2length Iε we get (we always have l(ε) ≫Γ(ε), see (3.39))
Cεmin{2, ν
2 }
Z
Iε
|x −x0(ε)|2
|L±(x, ε)|2 dx + Cε2p(ν)
Z
Iε
|x −x0(ε)|2
|L±(x, ε)|3 dx
≤Cεmin{2, ν
2 }l(ε) + Cε2p(ν) ln l(ε)
Γ(ε) ≤Cεp(ν).
(3.54)
Furthermore, writing
(x0(ε) −x)
L±(x, ε)2
=
1
L±(x, ε) ±
iΓ(ε)
L±(x, ε)2,
13
and using that 1
π
R
R
Γ(ε)
x2+Γ(ε)2 dx = 1, one has

Z
Iε
e−ixt (x0(ε) −x)
L±(x, ε)2 dx

 ≤

Z
Iε
e−ixt
1
L±(x, ε)dx

 + π.
(3.55)
Finally,

Z
Iε
e−ixt
1
L±(x, ε)dx

 =

Z l(ε)/Γ(ε)
−l(ε)/Γ(ε)
e−itΓ(ε)y
1
y ∓idy

 ≤C,
(3.56)
where the last inequality is obtained by estimating the last integral using the residue
theorem. From (3.47) and (3.48) follows that
|1 + d
dxH±(x0(ε), ε)| ≤Cεp(ν),
which together with (3.51), (3.54), (3.55), and (3.56) ﬁnishes the proof.
We can now evaluate Agε(t).
Lemma 3.6. For suﬃciently small ε we have
|Agε(t) −e−it(x0(ε)−iΓ(ε))| ≤Cεp(ν).
(3.57)
Proof. By direct computation
1
2πi
Z
Iε
e−ixt

1
L+(x, ε) −
1
L−(x, ε)

dx = 1
π
Z
Iε
e−ixt
Γ(ε)
(x −x0(ε))2 + Γ(ε)2dx.
(3.58)
Due to (3.37), (3.23), and (2.2) we have
Γ(ε) = −iν−1gνb
ν
2 ε2+ ν
2 + O(ε3+ ν
2 ),
(3.59)
which together with (3.39) implies

Z
R
−
Z
Iε

e−ixt
Γ(ε)
(x −x0(ε))2 + Γ(ε)2dx

 ≤C
Z ∞
l(ε)
Γ(ε)
x2 + Γ(ε)2dx ≤Cεp(ν).
(3.60)
Since by the residue theorem
1
π
Z
R
e−ixt
Γ(ε)
(x −x0(ε))2 + Γ(ε)2dx = e−it(x0(ε)−iΓ(ε)),
(3.61)
(3.57) follows from Lemmas 3.4, 3.5, and the results (3.58) and (3.60).
We are now in a position to formulate the main result.
Theorem 3.7. Suppose (A1)–(A5) hold true. Then for suﬃciently small ε we have
|⟨Ψ0, e−itH(ε)Ψ0⟩−e−it(x0(ε)−iΓ(ε))| ≤Cεp(ν).
(3.62)
Here p(ν) = min{2, (2 + ν)/2}, and
Γ(ε) = −iν−1gνbν/2ε2+ν/2(1 + O(ε)),
(3.63)
x0(ε) = bε(1 + O(ε)).
(3.64)
14
Proof. The theorem follows from Lemma 3.6 by an argument due to Hunziker [15]. For
completeness we reproduce it. Taking t = 0 in (3.57) one gets
|⟨Ψ0, gε(H(ε))Ψ0⟩−1| ≤Cεp(ν),
which gives (recall that 0 ≤gε(x) ≤1)
∥(1 −gε(H(ε)))
1
2Ψ0∥2 ≤Cεp(ν).
(3.65)
Now
|⟨Ψ0, e−itH(ε)Ψ0⟩−Agε(t)| = |⟨(1 −gε(H(ε)))
1
2 Ψ0, e−itH(ε)(1 −gε(H(ε)))
1
2Ψ0⟩|
≤∥(1 −gε(H(ε)))
1
2Ψ0∥2,
which together with Lemma 3.6 and (3.65) ﬁnishes the proof.
