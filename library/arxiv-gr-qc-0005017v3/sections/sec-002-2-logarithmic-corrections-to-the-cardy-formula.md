---
doc_id: arxiv-gr-qc-0005017v3
doc_title: "arXiv:gr-qc/0005017v3 22 Aug 2000"
section_id: sec-002-2-logarithmic-corrections-to-the-cardy-formula
section_title: "Logarithmic Corrections to the Cardy Formula"
section_number: 2
pages: 3-4
source_pdf: carlip-2000-log-corrections-cardy.pdf
source_sha256: c9054be254010c9c
toc_source: inferred
---
Logarithmic Corrections to the Cardy Formula
The recent “ﬁrst principles” computations of black hole entropy, whatever their physical
starting point, typically rely at some critical stage on the Cardy formula [9, 10] for the
density of states in a two-dimensional conformal ﬁeld theory. I will start by reviewing
the derivation of this formula, in order to obtain logarithmic corrections to the density of
states.
Let us begin with an arbitrary two-dimensional conformal ﬁeld theory with central
charge c, with the standard Virasoro algebra
[Lm, Ln] = (m −n)Lm+n + c
12m(m2 −1)δm+n,0
h
¯Lm, ¯Ln
i
= (m −n)¯Lm+n + c
12m(m2 −1)δm+n,0
(2.1)
h
Lm, ¯Ln
i
= 0
for the generators Ln, ¯Ln of holomorphic and antiholomorphic diﬀeomorphisms. The par-
tition function on the two-torus of modulus τ = τ1 + iτ2 is deﬁned to be
Z(τ, ¯τ) = Tr e2πiτL0e−2πi¯τ ¯L0 =
X
ρ(∆, ¯∆)e2πi∆τe−2πi ¯∆¯τ.
(2.2)
For a unitary theory, ρ is the number of states with eigenvalues L0 = ∆, ¯L0 = ¯∆, as can
be seen by inserting a complete set of states into the trace. For a nonunitary theory, ρ is
the diﬀerence between the number of positive- and negative-norm states with appropriate
eigenvalues.
If we could somehow determine the partition function, we could extract the density of
states by contour integration. Treat τ and ¯τ as independent complex variables (this is not
necessary, but it simpliﬁes the computation), and let q = e2πiτ and ¯q = e2πi¯τ. Then
ρ(∆, ¯∆) =
1
(2πi)2
Z
dq
q∆+1
d¯q
¯q ¯∆+1Z(q, ¯q),
(2.3)
where the integrals are along contours that enclose q = 0 and ¯q = 0. Of course, it is rare
that we actually know Z(q, ¯q). But Cardy has shown that it is still possible to relate the
behavior of the partition function at high “energy” to its simpler behavior at low “energy,”
thus giving us some control over the integral (2.3).
Cardy’s basic result [9,10] is that the quantity
Tr e2πi(L0−c
24 )τe−2πi(¯L0−c
24 )¯τ = e
πc
6 τ2Z(τ, ¯τ)
(2.4)
is modular invariant, and in particular invariant under the large diﬀeomorphism τ →−1/τ
that interchanges the circumferences of the torus. The argument is universal, involving
only some general properties of conformal ﬁeld theory. We can use this result to attempt
to evaluate the integral (2.3) by steepest descent. To do so, let ∆0 be the lowest eigenvalue
of L0 (often but not always zero), and deﬁne
˜Z(τ) =
X
ρ(∆)e2πi(∆−∆0)τ = ρ(∆0) + ρ(∆1)e2πi(∆1−∆0)τ + . . .
(2.5)
(For simplicity, I have suppressed the ¯τ dependence.) It is then straightforward to show∗
that
ρ(∆) =
Z
dτ e−2πi∆τe−2πi∆0 1
τ e
2πic
24 τe
2πic
24
1
τ ˜Z(−1/τ).
(2.6)
By construction, ˜Z(−1/τ) approaches a constant, ρ(∆0), for large τ2, so the integral (2.6)
can safely be evaluated by steepest descents provided that the imaginary part of τ is large
at the saddle point.
The integral we need has the form
I[a, b] =
Z
dτ e2πiaτ+ 2πib
τ f(τ).
(2.7)
The argument of the exponent is extremal at τ0 =
q
b/a, and expanding around this
extremum, we ﬁnd
I[a, b] ≈
Z
dτ e
4πi
√
ab+ 2πib
τ3
0
(τ−τ0)2
f(τ0) =
 
−b
4a3
!1/4
e4πi
√
abf(τ0).
(2.8)
In particular, if ∆0 is small (∆0 ≪c) and ∆is large, the integral (2.6) yields
ρ(∆) ≈

c
96∆3
1/4
exp


2π
s
c∆
6


.
(2.9)
The exponential term in (2.9) gives the standard Cardy formula, but we have now found
the leading correction as well.
We must next ask how reliable this approximation is. For f(τ) constant, the integral
(2.7) can be performed explicitly, yielding a Bessel function, whose asymptotic behavior
agrees with (2.8) with additional terms that are exponentially suppressed.
Corrections
from the nonconstancy of f(τ) may also be computed, and for f(τ) = ˜Z(−1/τ), it is easy
to check that these are again exponentially suppressed. For large ∆, the expression (2.9)
thus gives a reliable ﬁrst-order correction to the standard Cardy formula.
It should be stressed that the central charge c appearing in (2.9) is the full central
charge of the conformal ﬁeld theory. In general, c will consist of a “classical” term cclass,
which already appears in the Poisson brackets of the Ln, plus a quantum correction that
can change the exponent in (2.9) from its “classical” value. In contrast to the prefactor
in (2.9), this correction is likely to be highly model-dependent. Nevertheless, a bit can be
said about its general features; see Appendix B.
