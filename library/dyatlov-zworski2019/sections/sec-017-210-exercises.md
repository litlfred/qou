---
doc_id: dyatlov-zworski2019
doc_title: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley"
section_id: sec-017-210-exercises
section_title: "Exercises"
section_number: 2.10
pages: 103-105
source_pdf: dyatlov-zworski2019.pdf
source_sha256: 694d0542c6e2ce66
toc_source: outline
doc_brief: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley — 107 sections: Front matter; PREFACE; Chapter 1. Introductio"
---
103
For more general one dimensional “well-in-an-island” potentials the shape
resonances were described by Helﬀer–Sj¨ostrand [HS86, §11] – see also Ser-
vat [Se04] and Dalla Venezia–Martinez [DM17] for more recent accounts
and references.
2.10. EXERCISES
Section 2.1
1. Show that in the notation of (2.1.13) we have
v+(z) = −1
2
Z ∞
0
Z R
z+τ
(V v + F)(τ, y)dydτ,
v−(z) = −1
2
Z ∞
0
Z z−τ
−R
(V v + F)(τ, y)dydτ.
Section 2.2
2. Find an approximation for resonances for a step potential,
V (x) =
 0
|x| > L,
V
|x| ≤L,
Hint: Use the characterization of a resonant state
(D2
x + V (x) −λ2)u = 0,
u(x) = a±eiλ|x|,
|x| ≥L.
Section 2.4
3. Use (2.4.13) to show that in the notation of (2.4.12),
(2.10.1)
det S(λ) = t(λ)
t(−λ).
4. Suppose that V ∈C∞
c (R; R). Use Theorem 2.13 to show that
σ(λ) :=
1
2πi log det S(λ) =
J
X
j=1
ajλ−j + O(λ−J−1),
λ →∞,
where
a1 = −1
2π
Z
V (x)dx,
a2 = 1
8π
Z
V (x)2dx.
Hint: For operators with ∥A∥< 1 and of trace class (see §B.4 for a review
of the trace class) we have log det(I −A) = tr log(I −A) = −P∞
k=1 k−1 tr Ak
and this can be applied with A := −V R0(λ)ρ for λ ≫1. To evaluate the
traces split integrals involving |x −y| to integrals over x > y and y < x and
integrate by parts. This result is a special case of Theorem 3.67.
104
2. EXERCISES
Section 2.6
5. Check carefully that the proof of Theorem 2.19 applies when there are
negative eigenvalues.
6. Suppose that x0 < x1 < · · · < xN and Vj ∈R, j = 1, · · · J. Deﬁne
(2.10.2)
V (x) :=



0
x ≤0
Vj
xj−1 < x ≤xj, 0 < j ≤N
0
x > xN.
Find an expression for S(λ) using transfer matrices (which should also be
computed):
Mstep(k−, k+) :
a−
b−

→
a+
b+

,
u(x) = a±eik±x + b±e−ik±x,
±x ≥0,
u ∈C1(R),
Mfree(K) =
eiK
0
0
e−iK

.
This method was used to compute the scattering phase for the data in
Fig. 2.6.
Hint: Compute the transfer matrix for the scattering problem with the
potential V :
MV (λ) :
a−
b−

→
a+
b+

,
u(x) = u(x) = a±eik±x + b±e−ik±x, ±x ≫1,
(D2
x + V (x) −λ2)u = 0
as a product of Mstep and Mfree for appropriate choices of the parameters.
The scattering matrix sends incoming data to outgoing data:
S(λ) :
a−
b+

→
a+
b−

(see (2.4.2) where the notation is diﬀerent!) and MV and S can be related.
Chapter 3
