---
doc_id: dyatlov-zworski2019
doc_title: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley"
section_id: sec-008-21-outgoing-and-incoming-solutions
section_title: "Outgoing and incoming solutions"
section_number: 2.1
pages: 32-36
source_pdf: dyatlov-zworski2019.pdf
source_sha256: 694d0542c6e2ce66
toc_source: outline
doc_brief: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley — 107 sections: Front matter; PREFACE; Chapter 1. Introductio"
---
2. OUTGOING AND INCOMING SOLUTIONS
2.1. OUTGOING AND INCOMING SOLUTIONS
We consider the following class of operators:
PV = D2
x + V (x) ,
Dx := 1
i ∂x ,
V ∈L∞
comp(R) .
The stationary Schr¨odinger equation then is
(2.1.1)
(PV −z)u = f ,
z ∈C ,
f ∈L2(R) ,
while the dynamical equation is given by
(2.1.2) (i∂t −PV )v = F , v|t=0 = v0 , v0 ∈L2(R), F ∈L1
loc(Rt; L2(Rx)).
As we will see below it is sometimes important to consider initial data in
diﬀerent spaces than L2.
A solution to the stationary equation (2.1.1) produces a solution to
(2.1.2) corresponding to the evolution of the state u:
(2.1.3)
v(t, x) := e−iztu(x) ,
v0(x) = u(x) ,
F(x, t) = −e−iztf(x) .
Outside the support of V and f, say for |x| ≥R, (assuming that f is
compactly supported) the solutions of (2.1.1) are given by
u(x) = a±ei√z|x| + b±e−i√z|x| ,
±x ≥R .
To consider the dependence on z we have to choose a branch of √z. We
consider √z deﬁned on C \ [0, ∞) with Im √z > 0 everywhere, so that
± lim
ε→0+
√
z ± iε =: ±
√
z ± i0 > 0 ,
z ∈(0, ∞) .
When considering z ∈(0, ∞) we write √z = √z + i0.
Outgoing and incoming solutions. A solution to (2.1.1) with z > 0 is
called outgoing if
(2.1.4)
u(x) = a−e−i√zx ,
x < −R ,
u(x) = a+ei√zx ,
x > R .
This corresponds to v given by (2.1.3) moving away from the support of
V (x) – see Figure 2.1. We also note that using our convention
z̸ ∈[0, ∞) =⇒u(x) ∈L2(R) .
Similarly, the solution to (2.1.1) is called incoming if
u(x) = b−ei√zx , x < −R ,
u(x) = b+e−i√zx , x > R .
Although the physical motivation illustrated in Figure 2.1 disappears
when z /∈(0, ∞) we will still use the notions of outgoing and incoming
solutions as deﬁned above, paying attention to our convention for √z.
2.1. OUTGOING AND INCOMING SOLUTIONS
33
Figure 2.1.
Schematic representation of the outgoing (left) and in-
coming (right) solutions to (2.1.3).
In Section 2.2 we will address the problem of constructing outgoing (or
incoming solutions) to (2.1.1).
That will lead to a natural deﬁnition of
scattering resonances.
The above deﬁnition of outgoing and incoming solutions is given in terms
of the Schr¨odinger equation. We can also consider the wave equation:
(2.1.5)
(−∂2
t −PV )v = F ,
v|t=0 = v0 ,
∂tv|t=0 = v1 .
The stationary equation, formally obtained by taking the Fourier transform
in t, is given by
(2.1.6)
(PV −λ2)u = f ,
λ ∈C .
In this case the convention regarding the sign of λ in the deﬁnition of outgo-
ing and incoming solutions is somewhat arbitrary. We choose a convention
consistent with the choice of √z above:
(2.1.7)
λ2 = z ,
λ = √z .
In particular,
λ > 0 =⇒
p
(±λ + i0)2 = ±λ .
The outgoing solution to (2.1.6) with a compactly supported f is sup-
posed to satisfy
(2.1.8)
u(x) = a−e−iλx , x < −R ,
u(x) = a+eiλx , x > R .
We now have
Im λ > 0 =⇒u(x) ∈L2(R) .
34
2. OUTGOING AND INCOMING SOLUTIONS
The solutions to (2.1.6) with f = 0 and Im λ > 0 are the eigenfunctions of
PV corresponding to eigenvalues λ2. Note that the equation (2.1.6) is the
same when λ is replaced by −λ, but the conditions (2.1.8) change under this
operation.
We will use the wave equation motivated λ convention in this chapter,
except in §2.8 which is motivated by quantum mechanics1.
To motivate the study of outgoing solutions to (2.1.6), and the impor-
tance of the poles of the meromorphic continuation of the outgoing resol-
vent, constructed in Section 2.2, we now brieﬂy explain an application to
the long-time asymptotics of the wave equation. The presented ideas lead
to resonance expansions of waves, studied in detail in Section 2.3.
Consider the initial-value problem for the wave equation
(2.1.9)
(−∂2
t −PV )v = F,
v|t=0 = 0,
∂tv|t=0 = 0.
We assume that
V ∈C∞
c ((−R, R); R),
F ∈C∞
c ((0, ∞)t × (−R, R)x),
for some R > 0. We take the Fourier–Laplace transform in time
(2.1.10)
u(λ, x) := ˆv(λ, x) :=
Z ∞
0
eitλv(t, x) dt.
The integral (2.1.10) converges for Im λ > 0, thanks to standard energy
estimates for the wave equation – see for instance [Ev98, §7.2.4]. Taking
the Fourier transform of (2.1.9) in t, we see that for Im λ > 0, u(λ) solves
the equation (2.1.6):
(2.1.11)
(λ2 −PV )u(λ) = bF(λ).
On the other hand the d’Alembert’s formula (see [Ev98, §2.4]) shows
(2.1.12)
v(t, x) = −1
2
Z t
0
Z x+s
x−s
(V v + F)(t −s, y) dyds.
Since we assumed that V and F are supported in {|x| ≤R}, we obtain
(2.1.13)
v(t, x) = v±(x ∓t), ±x ≥R, t ≥0,
for some functions v± with
supp v+ ⊂(−∞, R),
supp v−⊂(−R, ∞).
see Figure 2.2 or Exercise 2.1.
1Diﬀerent conventions for scattering resonances are due to their emergence in diﬀerent ﬁelds.
We will discuss those issues as they come along.
2.1. MEROMORPHIC CONTINUATION
35
x
t
R
−R
(t, x)
(t′, x′)
Figure 2.2. An illustration of the outgoing property for the wave equa-
tion. The values u(t, x), u(t′, x′) are obtained by integrating −1
2(V v+F)
over the shaded triangles. For x, x′ > R and t −x = t′ −x′, these tri-
angles have the same intersection with {|x| ≤R} ⊃supp(V v + F),
therefore u(t, x) = u(t′, x′).
It follows that for Im λ > 0, u(λ) is outgoing in the sense of (2.1.8): if
±x ≥R then
u(λ, x) =
Z ∞
0
v±(x ∓t)eiλtdt =
Z ∞
−R
v±(∓s)eiλse±iλxds
= a±(λ)e±iλx,
a±(λ) :=
Z ∞
−R
v±(∓s)eiλs.
Here we used the support properties and v± to guarantee convergence when
Im λ > 0.
One technique for obtaining asymptotics of v(t, x) as t →∞is to deform
the contour in the Fourier inversion formula
(2.1.14)
v(t, x) = 1
2π
Z
Im λ=c
e−itλu(λ)(x) dλ,
c > 0.
For that we need to continue u(λ) meromorphically into the lower half-plane
and this is done by requiring that u(λ) solve the equation (2.1.11) with the
outgoing conditions (2.1.8), where bF(λ) is entire in λ since F is compactly
supported. For Im λ > 0, we have u(λ) ∈L2(Rx), therefore u(λ) for general
λ can be viewed as the image of bF(λ) under the meromorphic continuation
of the resolvent (λ2 −PV )−1 : L2 →L2, Im λ > 0, through the continuous
spectrum {Im λ = 0} of PV to the entire complex plane. The existence of
this meromorphic continuation, as an operator L2
comp →L2
loc, is established
in Section 2.2. After proving additional estimates on u(λ) in the lower half-
plane, we can deform the contour in (2.1.14) to the line {Im λ = −ν} with
ν > 0. The integral along the new contour will be O(e−νt), owing to the
