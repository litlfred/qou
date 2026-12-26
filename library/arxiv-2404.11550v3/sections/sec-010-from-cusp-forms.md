---
doc_id: arxiv-2404.11550v3
doc_title: "Modular resurgent structures"
section_id: sec-010-from-cusp-forms
section_title: "From cusp forms"
section_number: null
pages: 27-29
source_pdf: arxiv-2404.11550v3.pdf
source_sha256: e54620fc3f2b343a
toc_source: outline
---
From cusp forms
In this section, we consider the L-function of a general cusp form. Breaking the modular invariance of
the cusp form by adding to it a function written in terms of the exponential integral e1 in Eq. (4.45),
we build a holomorphic function whose asymptotic series is modular resurgent. In particular, its
Stokes constants are the Fourier coefficients of the original cusp form. Additionally, we show that
the said holomorphic function, although not expressible in the form of a q-series, satisfies the theses
of Conjectures 1 and 2.
Theorem 4.4. Let g: H →C be a cusp form of weight ω ∈1
2Z for SL2(Z) whose Fourier coefficients
are the complex numbers Am, m ∈Z>0. Let f : H →C be the function
f(y) := 1
2g

−1
y

+
X
m>0
Ame1

−m
y

,
(4.53)
where e1 is defined in Eq. (4.45). Then, the Gevrey-1 asymptotic series ˜f ∈CJyK obtained expanding
f(y) for y →0 with ℑ(y) > 0 has a modular resurgent structure with simple poles at ζm = 2πim,
m ∈Z>0, and corresponding Stokes constants −Am. In addition,
• Smed
π
2
[ ˜f](y) = f(y) for every y ∈H;
13We recall that the Borel–Laplace sum of an asymptotic series ϕ ∈C[[y]] satisfies the property sθ[yϕ ] = y sθ[ϕ].
– 26 –
• f(y) is a holomorphic quantum modular form of weight −ω for SL2(Z).
Proof. Recall that the asymptotic expansion of the exponential function e1(z) in Eq. (4.45) in the
limit z →∞is [39, (8.11.E2)]
e1(z) =
1
2πi
∞
X
n=0
(−1)nn!
(2πiz)n+1 .
(4.54)
It follows that the formal power series ˜f reads
˜f(y) = −1
2πi
X
m>0
Am
∞
X
n=0
n!
(2πim)n+1 yn+1 = −1
2πi
∞
X
n=1
X
m>0
Am
(2πim)n Γ(n)yn .
(4.55)
Hence, its perturbative coefficients are of the form in Eq. (3.5) with ζm = 2πim. By Proposition 3.1,
˜f has a simple resurgent structure with a tower of simple poles located at ζm for m ∈Z>0 and
corresponding Stokes constants −Am. Moreover, since the L-series
Lg(s) :=
X
m>0
Am
ms
(4.56)
admits a meromorphic continuation to the whole complex s-plane due to a well-known result by
Hecke [40, Section 5], ˜f is modular resurgent.
Let us now compute the median resummation applying Eq. (2.15). Let ℑ(y) > 0 and fix a small
angle θ > 0. We have that
Smed
π
2
[ ˜f](y) = −1
2πi
Z ieiθ∞
0
e−ζ/y
∞
X
n=1
X
m>0
Am
(2πim)n ζn−1dζ + 1
2
X
m>0
Ame−2πim/y
=
1
2πi
X
m>0
Am
Z ieiθ∞
0
e−ζ/y
dζ
ζ −2πim + 1
2g

−1
y

=
1
2πi
X
m>0
Am
Z ∞
0
e−2πt
dt
t −im
y
+ 1
2g

−1
y

,
where we used the absolute convergence of the integrand in the second step. The desired result then
follows from the definitions in Eqs. (4.45) and (4.53).
Finally, let us verify the quantum modularity property.
For simplicity, we choose a pair of
generators of SL2(Z) different from before, namely, S and γ := TS, where T and S are the standard
generators in Eq. (4.35). Then, the corresponding cocycles are
hS[f](y) = yω X
m>0
Ame1(my) −
X
m>0
Ame1

−m
y

,
(4.57a)
hγ[f](y) = yω X
m>0
Ame1

−my
y −1

−
X
m>0
Ame1

−m
y

,
(4.57b)
respectively, where we implicitly used the modularity of the cusp form g.
– 27 –
