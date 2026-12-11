---
doc_id: arxiv-1802.10441v2
doc_title: "A Primer on Resurgent Transseries and Their Asymptotics"
section_id: sec-024-b-stokes-lines-within-the-wkb-expansion
section_title: "B Stokes Lines Within the WKB Expansion"
section_number: null
pages: 169-172
source_pdf: 1802.10441v2.pdf
source_sha256: 09567e3c413cfb2c
toc_source: outline
doc_brief: "A Primer on Resurgent Transseries and Their Asymptotics — The computation of observables in general interacting theories, be them quantum mechanical, ﬁeld, gauge or string theories, is a non-trivial"
---
Stokes Lines Within the WKB Expansion
Both Stokes and anti-Stokes lines were discussed at length in the main body of this work, illus-
trated via, e.g., ﬁgures 2 and 3 for the example discussed in section 2, and ﬁgures 20, 21 and 22
for the example discussed in section 6. These examples were associated to one-dimensional inte-
grals for (simpliﬁed) partition functions. For the sake of completeness, let us also illustrate how
– 168 –
Stokes or anti-Stokes lines appear when considering problems based upon diﬀerential equations.
Addressing a simple and standard setting (but perhaps also one of the most popular ones), let
us brieﬂy discuss the WKB analysis165 of quantum mechanical potentials.
Start with the one-dimensional time-independent Schr¨odinger equation,

−ℏ2
2m
d2
dq2 + V (q)

ψ(q) = E ψ(q),
(B.1)
and rewrite it (adequately for what follows) as
ℏ2 ψ′′(q) + p2(q) ψ(q) = 0,
(B.2)
where p is the “classical momentum” p =
p
2m (E −V (q)) (at least when this result is real).
WKB analysis now follows via its familiar ansatz for the wavefunction solution,
ψ(q) = exp
 i
ℏ
Z q
q0
dz V(z, ℏ)

,
(B.3)
where V(q, ℏ) satisﬁes the Riccati equation V2 −iℏV′ = p2 via (B.2) and should be thought of
as a power series in ℏ,
V(q, ℏ) = V0(q) + ℏV1(q) + ℏ2 V2(q) + · · · .
(B.4)
In other words, a (perturbative) WKB solution to the above one-dimensional time-independent
Schr¨odinger equation is determined by the recursion:
V0 = ±p,
(B.5)
Vn =
1
2V0
 
i d
dqVn−1 −
n−1
X
k=1
Vk Vn−k
!
.
(B.6)
A simpliﬁcation of the WKB ansatz (B.3) occurs when one splits even and odd powers of
ℏin the expansion (B.4), as Veven(q, ℏ) = V0(q) + · · · and Vodd(q, ℏ) = ℏV1(q) + · · · . One then
immediately notices that the odd coeﬃcients are determined by the even ones,
Vodd = iℏ
2
d
dq log Veven.
(B.7)
Replacing this in the WKB ansatz (B.3) and considering the two options implied by the recursion
in (B.5), one ﬁnally obtains the expected two linearly-independent solutions (in fact forming a
basis for the space of solutions)
ψ±(q) =
1
p
Veven(q, ℏ)
exp

± i
ℏ
Z q
q0
dz Veven(z, ℏ)

.
(B.8)
Of course that the WKB solution was perturbative to start-oﬀwith, in which case one should still
expand these wavefunctions as (asymptotic) series (see, e.g., [65] for some explicit expressions)
ψ±(q) ≃exp

± i
ℏ
Z q
q0
dz p(z)
 +∞
X
k=0
ℏkψ±,k(q).
(B.9)
165WKB is textbook material. For modern introductions see, e.g., [162, 165] and references therein.
– 169 –

Θ=-Π5

Θ=0

Θ=Π5
Figure 39. Anti-Stokes lines for the quartic quantum-mechanical potential (B.12). Wall-crossing is very
clear across θ = 0, when the topology of the network eﬀectively changes.
These WKB solutions are local, i.e., valid in speciﬁc regions of the complex plane. In order to
construct a global solution for the wavefunction one needs “connection formulae”, in order to
stepwise match WKB solutions of the type (B.9), valid in adjacent regions. Further, this match
only works if the corresponding WKB solutions have similar (exponential) magnitudes, and thus
the relevance of Stokes and anti-Stokes lines in the present framework.
In this way, our focus of interest in this appendix is precisely the above exponential pre-factor.
Let us normalize it by setting q0 to be a classical turning point, i.e., separating a classically
allowed region from a classically forbidden one.
These turning points are the zeroes of the
“classical momentum”, p(q), which also signal the associated square-root branch points. In this
context, at real ℏ, Stokes lines of (B.9) are deﬁned as166
Re
Z q
q0
dz
p
2m (E −V (z)) = 0,
(B.10)
while anti-Stokes lines are (where WKB solutions will have similar exponential weights)
Im
Z q
q0
dz
p
2m (E −V (z)) = 0.
(B.11)
Note how at simple zeroes of the argument of the square-root, one has
R √z ∼z3/2, in which
case (anti) Stokes lines will form networks with trivalent nodes at the turning points.
Let us illustrate how this WKB matching might work by plotting anti-Stokes lines (B.11)
for the quartic potential (which may then be compared to ﬁgure 2 in section 2). Recall that in
our conventions this potential is (2.10),
V (z) = 1
2z2 −λ
24z4.
(B.12)
Then, at ﬁxed energy E, the four turning points are E = V (q0), i.e.,
q4
0 −12
λ q2
0 + 24
λ E = 0
⇔
q2
0 = 2
√
3
λ
√
3 ±
√
3 −2λE

(B.13)
166Recall the extra factor of i in the exponential (B.9), as compared to what was discussed in the main text.
– 170 –
The interesting aspect here is that, at ﬁxed energy E, these turning points (and, subsequently,
the structure of anti-Stokes lines) still depend on the quartic coupling λ (a phenomenon which
was well addressed in the main text). As such, the whole structure of anti-Stokes lines changes as
this parameter is changed. This is illustrated in ﬁgure 39 for our quartic potential. In particular,
it is quite clear how at θ = arg λ = 0 the topology of the network “jumps”, a phenomenon
sometimes going by the names of “wall crossing” or “parametric Stokes phenomena”. See, e.g.,
[162, 128] for excellent overviews of these WKB spectral networks.
Let us ﬁnally mention that these techniques are not exclusive to quantum mechanics, and
have found applications in many other problems. For instance, they have even been applied in
the study of black hole physics (see, e.g., [190, 193, 57, 192, 143]) and, in fact, it would be very
interesting to further apply resurgent analysis to this large class of gravitational problems.
