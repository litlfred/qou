---
doc_id: arxiv-gr-qc-0005017v3
doc_title: "arXiv:gr-qc/0005017v3 22 Aug 2000"
section_id: sec-003-3-the-btz-black-hole
section_title: "The BTZ Black Hole"
section_number: 3
pages: 4-7
source_pdf: carlip-2000-log-corrections-cardy.pdf
source_sha256: c9054be254010c9c
toc_source: inferred
---
The BTZ Black Hole
As our ﬁrst application of Eqn. (2.9), let us evaluate the logarithmic corrections to
Strominger’s derivation of the entropy of the BTZ black hole.
This (2+1)-dimensional
∗See [17] for details. A closely related but more general result, obtained from a sophisticated number
theoretical analysis that yields a much more complete description of the asymptotics, is discussed in [18].
black hole has a metric
ds2 = −N2dt2 + N−2dr2 + r2

dφ + Nφdt
2
(3.1)
with
N =
 
−8GM + r2
ℓ2 + 16G2J2
r2
!1/2
,
Nφ = −4GJ
r2
(|J| ≤Mℓ),
(3.2)
and solves the vacuum Einstein ﬁeld equations with a cosmological constant Λ = −1/ℓ2.
The spacetime is thus asymptotically anti-de Sitter, and has an outer (event) and an inner
horizon at
r±
2 = 4GMℓ2


1 ±
"
1 −
 J
Mℓ
2#1/2

,
(3.3)
i.e.,
M = r+2 + r−2
8Gℓ2
,
J = r+r−
4Gℓ.
(3.4)
As Brown and Henneaux ﬁrst noted [19], the asymptotic symmetries of Einstein gravity
in 2+1 dimensions with negative Λ are described by a pair of Virasoro algebras, with central
charges
c = ¯c = 3ℓ
2G.
(3.5)
Intuitively, these are the symmetries of the adS “cylinder at inﬁnity,” obtained by restricting
diﬀeomorphisms in the bulk to those that preserve adS boundary conditions. The central
charges (3.5) are classical, but they will presumably be reﬂected in any quantum theory
of gravity. Thus in any quantum theory of gravity that has the correct classical limit,
the ﬁelds should transform under representations of these Virasoro algebras. Given some
plausible assumptions [17]—for example, that ∆0 is small—one should therefore be able to
use the Cardy formula to compute the asymptotic density of states.
Now, the generators of the Brown-Henneaux Virasoro algebras can be computed ex-
plicitly: they are simply the Hamiltonian and momentum constraints of general relativity
smeared against appropriate vector ﬁelds. For the BTZ black hole, one ﬁnds that up to an
ambiguous additive constant [20],
∆= (r+ + r−)2
16Gℓ
,
¯∆= (r+ −r−)2
16Gℓ
.
(3.6)
As Strominger observed, Eqns. (3.5) and (3.6) can be used to evaluate the exponent in
(2.9), yielding
2π
s
c∆
6 + 2π
s
¯c ¯∆
6 = 2πr+
4G ,
(3.7)
giving the standard Bekenstein-Hawking entropy for the (2+1)-dimensional black hole.
It is now easy to read oﬀthe logarithmic corrections to the entropy. From (2.9),
ρ(∆, ¯∆) ≈
8Gℓ2
(r2+ −r2−)3/2 exp
2πr+
4G

.
(3.8)
Thus
S ∼2πr+
4G −3
2 ln
 
r2
+ −r2
−
G2
!
+ const. = 2πr+
4G −3
2 ln 2πr+
G
−3
2 ln κℓ+ const.
(3.9)
where
κ = r2
+ −r2
−
ℓ2r+
(3.10)
is the surface gravity. The logarithmic terms in (3.9) have the same form as those found
by Kaul and Majumdar for the nonrotating (3+1)-dimensional black hole. Because of the
term involving κ, however, the coeﬃcients are diﬀerent; in particular, if one restricts to
zero angular momentum (r−= 0), one ﬁnds logarithmic term that diﬀers from (1.1) by a
factor of two.
There is an alternative derivation of the BTZ black hole entropy, ﬁrst proposed in Ref.
[21], that directly counts states of an induced SL(2, IR) × SL(2, IR) Wess-Zumino-Witten
model at the black hole horizon. While the horizon radius r+ has a natural expression
in such a WZW model, it is diﬃcult to ﬁx r−, so one instead ﬁxes a conjugate variable
(essentially a component of the triad at the horizon).
As explained in Appendix B of
Ref. [17], the resulting partition function can be viewed as a functional Fourier transform
of the partition function (2.2), where the central charge in (2.2) for an SL(2, IR) WZW
model is c ≈3. One ﬁnds
Z =
X
N
ρ(N) exp
(
2πiτ
 
N −k2r2
+
ℓ2
!)
(3.11)
with
ρ(N) ∼
N
X
n=0
ρ0(N)ρ0(N −n),
(3.12)
where ρ0 is the partition function for an SL(2, IR) WZW model and k = ℓ/4G.
In the large k limit, the three oscillators of SL(2, IR) can be treated independently, and
(2.9) gives
ρ(N) ∼
N
X
n=0
N−3/4(N −n)−3/4 exp
n√
2π
√n +
√
N −n
o
.
(3.13)
We can evaluate this expression by approximating the sum as an integral and using the
method of steepest descents, obtaining
ρ(N) ∼N−3/4e2π
√
N.
(3.14)
In the formalism of Ref. [21], the partition function (3.11) is subject to a physical state
condition ∆= 0, that is, N = k2r2
+/ℓ2. We thus obtain a density of states
ρ(N) ∼(r+/G)−3/2 exp
2πr+
4G

.
(3.15)
The resulting logarithmic correction to the entropy agrees exactly with that of Kaul and
Majumdar.
It is interesting to note that logarithmic corrections of this sort are absent in the Eu-
clidean path integral approach to BTZ black hole entropy. The ﬁrst-order corrections were
calculated in that formalism in Ref. [22]; they give an exponentially suppressed contribution
to the density of states, with no power law prefactor that would translate into a logarithmic
correction to the entropy.
