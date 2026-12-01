---
doc_id: arxiv-1504.00792v2
doc_title: "TheZ-invariant massive Laplacian on isoradial graphs"
section_id: sec-028-552-recovering-asymptotics-of-the-massive-green
section_title: "Recovering asymptotics of the massive Green function"
section_number: 5.5.2
pages: 44-45
source_pdf: arxiv-1504.00792v2.pdf
source_sha256: 349ccc47386dea85
toc_source: outline
---
Let x and y be two vertices of the fundamental domain G1, and let ( m,n )∈ Z2. We now
explain how to recover the asymptotics formula of Theorem 14. In the periodic case, we can let
the vertexx+(m,n ) tend to inﬁnity with an asymptotic direction: forr = (m,n )∈ Z2\{0, 0},
denote byˆr the unit vector in the direction of r, and|r| its norm. The asymptotic regime we
consider corresponds to|r|→∞ andˆr→ˆr∗, whereˆr∗ is a ﬁxed direction.
The double integral formula (36) is the coeﬃcient ar = am,n of zmwn in the (multivariate)
series expansion of the rational fraction Qx,y
P∆m in a neighborhood of |z| =|w| = 1, and the
domain of convergence of this expansion is exactly the set
Log−1(DAk) ={(z,w ) : (log|z|, log|w|)∈DAk}.
In particular, the general term am,nzmwn should go to zero for Log(z,w )∈DAk, and should
be unbounded if Log(z,w ) is in the interior of the amoeba.
Deﬁne the exponential rate of the series coeﬃcients ( ar) in the direction ˆr∗ as in [PW13]:
β(ˆr∗) = inf
N
lim sup
r→∞,
ˆr∈N
|r|−1 log|ar|,
whereN varies over a system of open neighborhoods of ˆr∗ whose intersection is the single-
ton{ˆr∗}. Then, for every ˆr, β(ˆr) = inf{−ˆr· s : s∈ DAk}, see [PW13, Chapter 8]. The
compact ovalDAk is strictly convex, because the spectral curve is Harnack. So the inﬁmum
is obtained at a single point on the boundary of the amoeba, corresponding to a unique value
of the parameter u0 + 2iK′∈ 2iK′ + R/4Z. This gives, in the periodic case, a geometric
interpretation of the parameter u0 in Theorem 14 in terms of the spectral curve.
Using a little further the formalism developed by Pemantle and Wilson [PW13, Chapter 9],
one can recover in the periodic case the precise asymptotics we obtain in Theorem 14 in the
general quasicrystalline setting, with the exact prefactor.
44
