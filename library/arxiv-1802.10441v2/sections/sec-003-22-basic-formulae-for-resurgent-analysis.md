---
doc_id: arxiv-1802.10441v2
doc_title: "A Primer on Resurgent Transseries and Their Asymptotics"
section_id: sec-003-22-basic-formulae-for-resurgent-analysis
section_title: "Basic Formulae for Resurgent Analysis"
section_number: 2.2
pages: 13-18
source_pdf: 1802.10441v2.pdf
source_sha256: 09567e3c413cfb2c
toc_source: outline
doc_brief: "A Primer on Resurgent Transseries and Their Asymptotics — The computation of observables in general interacting theories, be them quantum mechanical, ﬁeld, gauge or string theories, is a non-trivial"
---
Basic Formulae for Resurgent Analysis
Having understood the steepest-descent contour structure of the integral (2.11) we still need to
explicitly evaluate it, as an asymptotic series. This is most simply done by ﬁrst noticing that
this integral satisﬁes a second-order linear ordinary diﬀerential equation7 (ODE),
16x2 Z′′(x) + (32x −24) Z′(x) + 3 Z(x) = 0.
(2.15)
An ansatz of the form Z(x) = e−A/x Φ(x), with Φ(x) a power series, perturbatively yields
(algebraic and recursive) equations for both A and the coeﬃcients of the power series Φ(x). The
quadratic equation for A yields the two solutions
A = 0
or
A = 3
2
(2.16)
as expected from our earlier saddle-point analysis; while the recursive equations for the corre-
sponding power-series coeﬃcients yield the asymptotic series
Φ0(x) ≃
+∞
X
n=0
Z(0)
n
xn,
Z(0)
n
=
2
3
n
(4n)!
26n (2n)! n! Z(0)
0 ,
(2.17)
Φ1(x) ≃
+∞
X
n=0
Z(1)
n
xn,
Z(1)
n
= (−1)n
2
3
n
(4n)!
26n (2n)! n! Z(1)
0 .
(2.18)
The “instanton action” A = 3
2 is evident in the growth of the coeﬃcients Z(0)
n , Z(1)
n
∼A−nn!.
Notice that one still has to evaluate the constant (x-independent) contributions, Z(0)
0
and Z(1)
0 ,
sometimes denoted by residual coeﬃcients in the resurgence literature. This is done by asso-
ciating each of the above asymptotic expansions to distinct steepest-descent contours. For the
7As mentioned, peeling oﬀan exponential piece and changing variables, this is the modiﬁed Bessel equation.
– 12 –
perturbative saddle, in the “zero-instanton” sector, it is simple to evaluate Z(0) =
q
ℏ
2π ≡Z(0)
0
from (2.11); while for the two subleading saddles, in the “one-instanton” sector, the integral over
the appropriate contour8 may be evaluated in terms of modiﬁed Bessel functions whose asymp-
totic expansion then yields Z(1)
0
= −i
√
2 Z(0)
0 . The asymptotic evaluation of the quartic partition
function thus boils down to
Z(0)(x) ≃
r
ℏ
2π
+∞
X
n=0
2
3
n
(4n)!
26n (2n)! n! xn,
(2.19)
Z(1)(x) ≃−i
√
2
r
ℏ
2π e−3
2x
+∞
X
n=0
(−1)n
2
3
n
(4n)!
26n (2n)! n! xn.
(2.20)
Note how one may also obtain the Stokes and anti-Stokes lines directly from the exponential
structure of the above solutions; by looking at their instanton structure. Stokes lines are given
by
Im
 3
2x

= 0,
(2.21)
such that the exponential in (2.20) is as damped (enhanced) as possible; while anti-Stokes lines
correspond to
Re
 3
2x

= 0,
(2.22)
such that the exponential in (2.20) is of order one, and (2.19) and (2.20) are of the same order.
This obviously yields the precise same results as discussed earlier and depicted in ﬁgure 3.
Having constructed two linearly independent solutions9 (2.19) and (2.20) to the linear second-
order ODE (2.15), the general solution follows as their linear combination. This introduces two
integration constants, parameterizing boundary conditions. One ﬁnds:
Z(x, σ0, σ1) = σ0 Z(0)(x) + σ1 Z(1)(x).
(2.23)
This is in fact the transseries solution to the problem, in the sense that it incorporates all saddles.
The transseries parameters are σ0 and σ1, and it is also clear how they are parameterizing
boundary conditions or contours of integration, depending upon the point-of-view. This is, of
course, a trivial statement in elementary (linear) diﬀerential equations theory. Further, when
comparing this explicit result (2.23) with the general form of a (one-parameter) transseries (2.6),
in here we only ﬁnd a ﬁnite number of instanton sectors. Again, this is due to linearity of the
present problem. As we shall explicitly see in an upcoming subsection, only when considering
nonlinear problems do we ﬁnd an inﬁnite number of (multi) instanton sectors.
In order to illustrate the ideas of resurgence in an elementary setting, we now turn to the
computation of the Borel transforms (2.3), for the asymptotic power series Φ0(x) and Φ1(x). It
is straightforward to obtain10
B[Φ0](s) = 1
8
r
ℏ
2π 2F1
5
4, 7
4, 2

2s
3

,
(2.24)
8This is one of the “side” contours in ﬁgure 1, only picking-up one “instanton” saddle.
9Respectively associated to each of the two linearly/homologically independent steepest-descent contours of
integration in ﬁgure 1; i.e., one for the perturbative saddle and another for the nonperturbative saddle (due to the
Z2 symmetry of the potential, both ±
p
6/x saddles obviously yield the same result).
10Note that the Borel transform (2.3) is undeﬁned for the residual coeﬃcient, with α + 1 = 0. This is simply
handled by dropping this coeﬃcient and only adding it back-in at the end—its contribution is trivial to include at
any stage. Our Borel transforms thus follow from (2.17) and (2.18) with the asymptotic series starting at n = 1.
– 13 –
B[Φ1](s) =
i
8
√
2
r
ℏ
2π 2F1
5
4, 7
4, 2

−2s
3

,
(2.25)
where 2F1 (a, b, c |z) is the hypergeometric function, with a branch cut on the complex z-plane
running from z = 1 to inﬁnity. Thus, B[Φ0](s) has a singularity at s = 3
2 ≡A and B[Φ1](s) has
a singularity at s = −3
2 ≡−A, implying that both have non-zero radius of convergence around
s = 0. If one next asks what is the nature of these singularities, it is not too hard to ﬁnd the
following expansions11 near s = ±A,
B[Φ0](s) = (+2) ×
Z(1)
0
2πi (s −A) + (+2) × B[Φ1] (s −A) log (s −A)
2πi
+ holomorphic, (2.26)
B[Φ1](s) = (−1) ×
Z(0)
0
2πi (s + A) + (−1) × B[Φ0] (s + A) log (s + A)
2πi
+ holomorphic. (2.27)
The ﬁrst thing one notices in these results is the origin of the name “resurgence”: in fact, at
the singularity of B[Φ0](s) one ﬁnds the “reappearance” or resurgence of the Φ1 sector, via its
Borel transform; while at the singularity of B[Φ1](s) one ﬁnds the resurgence of the Φ0 sector.
This reappearance includes the full asymptotic series, with the residual coeﬃcient attached to
the simple pole and the rest of the coeﬃcients appearing next to the logarithmic branch-cut.
This property of “reappearance” turns out to be rather generic and it is in fact at the basis
of the theory of resurgence. If we forget for one moment that it was uncovered by looking at
the functional nature of the Borel singularities, or even that these singularities may be poles or
logarithmic branch-cuts or else, what (2.26) and (2.27) are expressing are relations in-between
the asymptotic series Φ0(x) and Φ1(x), the building blocks of the transseries (2.23). Such a level
of abstraction may be easily reachable from (2.26) and (2.27) by ﬁrst considering the diﬀerence
between left and right Borel resummations, (2.5), along the appropriate Stokes directions, θ = 0
and θ = π respectively,
(S0+ −S0−) Φ0(x) = (+2) ×

−Z(1)
0
−Φ⋆
1(x)

e−A
x = (−2) × Φ1(x) × e−A
x ,
(2.28)
(Sπ+ −Sπ−) Φ1(x) = (−1) ×

−Z(0)
0
−Φ⋆
0(x)

e+ A
x = (+1) × Φ0(x) × e+ A
x .
(2.29)
After the ﬁrst equality, we momentarily used the notation Φ⋆(x) to explicitly denote the asymp-
totic series which follow from Φ(x) by dropping their residual coeﬃcients, i.e., Φ⋆
i := Φi −Z(i)
0
(recall the discussion leading up to (2.24) and (2.25); in particular footnote 10). It is very in-
teresting to observe how precisely these coeﬃcients are being added back-in by the simple-pole
contributions in (2.26) and (2.27), which then lead to the very neat ﬁnal equalities. As just dis-
cussed, we are aiming at a level of abstraction where we can do without looking at the particular
functional nature of the Borel transforms. That is ﬁnally obtained by deﬁning a linear operator,
∆ω, with ω a point in the complex s-plane, which acts on the transseries building blocks Φn (the
asymptotic series), and which describes the basic structure encoded in (2.26) and (2.27). In this
particular linear example, a deﬁnition for such an operator naturally follows from the previous
two equations, as12
∆ω := e
ω
x (Sθ+ −Sθ−) ,
(2.30)
11Note how the aforementioned residual coeﬃcients are again visible in here; attached to the simple poles.
12It is very important to keep in mind that this deﬁnition only holds in the present linear case. It will not hold
for nonlinear problems, where it will require (substantial) modiﬁcation. More on this in the following.
– 14 –
if the na¨ıve action of ∆ω results in a “pure” power-series (i.e., another transseries block, without
any exponential factors), and ∆ω := 0 otherwise (i.e., if the na¨ıve action of ∆ω still includes ex-
ponential factors13). This deﬁnition leads to the (for the moment) abstract structure formalizing
the property of resurgence:
∆+AΦ0 = (−2) × Φ1,
(2.31)
∆−AΦ1 = Φ0.
(2.32)
Our departure equations may here be recovered by reading these expressions as follows: the Borel
transform of Φ0 has a singularity at ω = +A which is given by the Stokes coeﬃcient S1 = −2,
multiplied by the Borel transform of Φ1 (and “attached” to the logarithmic14 branch-cut). The
second line is read similarly. Furthermore, this algebraic structure closes upon itself,
Φ0
Φ1
∆+A
∆−A
(2.33)
as, in particular, ∆ωΦn = 0 if the Borel transform of Φn is not singular at ω. This linear operator
is known as the alien derivative as it is in fact a linear diﬀerential operator, satisfying the Leibniz
rule (see appendix A). We refer the reader to the reviews [55, 56, 91, 212, 208, 209] and references
therein for the proof that ∆ω is a derivation, and subsequently the construction of alien calculus.
In our spirit of introducing the main ideas of resurgence in a simple example, let us proceed
and address the Stokes automorphism (2.5). One of the reasons to introduce alien calculus, as
sketched above, is that the Stokes automorphism along some direction θ is essentially given by
the exponential of the alien derivative (why this is so will hopefully be motivated by the end
result that follows),
Sθ = exp

X
{ωθ}
e−ωθ
x ∆ωθ

.
(2.34)
Herein, the set {ωθ} corresponds to all possible Borel singularities along the direction θ (in the
present linear case there is only one such possibility for either θ = 0 or θ = π, and the summation
is immaterial, but in the nonlinear case there may be inﬁnite possibilities and this action will
be much more intricate). Now, from (2.31) and (2.32), it is easy to see that ∆+A∆+AΦ0 =
0 = ∆−A∆−AΦ1, implying that the above exponential collapses to a ﬁnite sum for both the
θ = arg (+A) = 0 and θ = arg (−A) = π Stokes rays. The only non-trivial relations are thus:
S0Φ0 = exp

e−A
x ∆+A

Φ0 = Φ0 −2 e−3
2x Φ1
and
SπΦ1 = Φ1 + e
3
2x Φ0,
(2.35)
or, equivalently,
S0Z(0)(x) = Z(0)(x) −2 Z(1)(x),
and
SπZ(1)(x) = Z(1)(x) + Z(0)(x).
(2.36)
13These are the so-called “transmonomials” factors, to be discussed in section 5.
14If all singularities are simple poles alongside logarithmic branch-cuts, this implies we are in the class of so-called
simple resurgent functions, but we will get back to this point in section 4.
– 15 –
That Φ0 only has one Stokes line along θ = 0 on the Borel plane, and Φ1 only one along θ = π,
is of course already dictated by the alien calculus (2.31) and (2.32) (or, earlier on, by (2.26) and
(2.27)). The above expressions now completely encode the Stokes phenomena (2.8) across all
Stokes lines, where, in this problem, singular directions on the Borel plane equally relate with
Stokes lines on the complex x-plane. Using (2.23) one thus ﬁnds that the Stokes automorphism
(2.5) at θ = 0 is
S0+Z(x, σ0, σ1) = S0−Z(x, σ0, σ1 −2σ0),
(2.37)
while at θ = π it is
Sπ+Z(x, σ0, σ1) = Sπ−Z(x, σ0 + σ1, σ1).
(2.38)
It is interesting to notice that if we move twice around the origin, (SπS0)2, the transseries
parameters change as (σ0, σ1) →(−σ0, −σ1), while if we move four times around the origin we
recover the identity,
(SπS0)4 = 1.
(2.39)
This expression tells us what is the monodromy encoded in the transseries solution to the quartic
integral, which is thus best understood as a multi-sheeted Riemann surface15.
At this stage, it is instructive to take a step back and re-derive the above monodromy relation
(2.39) directly from our discussion of steepest-descent contours in the previous subsection. Recall
that we had three saddle-points, z∗
0 and z∗
±, which led to three steepest-descent contours for Γ in
the evaluation of the partition function (2.11), and which we shall now respectively denote by J0
and J± (we shall discuss the nature of such steepest-descent contours in further detail later-on,
in section 3). The asymptotic series Φ0 and Φ1, which we computed in (2.17) and (2.18), are
obviously also generated by the integration (2.11) along these contours. Now, what we wish to
point out is that these contours will acquire discontinuities at the Stokes rays θ = 0 and π, as
shown in ﬁgure 2. In fact, in order to instead ensure the continuity of each asymptotic series Φi
along these Stokes rays, one needs to make sure that the contour has the same asymptotics for,
e.g., θ = 0−and θ = 0+ (i.e., the tails of the contour lie in the same brown regions of ﬁgure 2 for
both θ = 0−and θ = 0+). This continuity condition implies that the steepest-descent contours
need to change as J0 →J0 + J−−J+ as one rotates from θ = 0−to 0+ (compare the last and
second plots in ﬁgure 2). On the other hand, J± need not acquire any jumps at θ = 0. These
conditions may be compactly expressed as


J0
J+
J−

→S(0)
⟲


J0
J+
J−

=


1 −1 1
0 1 0
0 0 1




J0
J+
J−

,
(2.40)
where S(0)
⟲
is the “Stokes matrix” associated to θ = 0.
Essentially the same reasoning goes
through around θ = π, where the continuity conditions may now be obtained by comparing the
sixth and eight plots in ﬁgure 2. The reader can check that one will now obtain


J0
J+
J−

→S(π)
⟲


J0
J+
J−

=


1 0 0
1 1 0
−1 0 1




J0
J+
J−

.
(2.41)
If we ﬁnally deﬁne the monodromy matrix M := S(π)
⟲
· S(0)
⟲
it is simple to check that M4 = 1,
which is the steepest-descent equivalent of the monodromy relation (2.39).
15See [15] for a discussion on the relation between Stokes transitions and the monodromy of transseries solutions.
– 16 –
Having understood the basics of the Stokes automorphism, and how Stokes transitions may
be implemented, let us ask what occurs at a Stokes line, say at arg x = 0 (equivalently, along
the singular direction θ = 0). For our transseries (2.23), one starts oﬀat arg x = 0−with σ1 = 0
and σ0̸ = 0, which we may always normalize to σ0 = 1, i.e., we start oﬀwith Z(x, 1, 0) which
is simply an adequate Borel resummation of the (perturbative) asymptotic expansion (2.19). As
we cross the Stokes line via (2.37) we obtain the transseries
Z(x, 1, 2) = Sθ>0Φ0(x) + 2 e−3
2x Sθ>0Φ1(x).
(2.42)
Increasing θ until we reach the positive imaginary axis where x = +i|x|, this becomes, to leading
order,
Z(i|x|, 1, 2) ≃
r
ℏ
2π

1 +
√
2 sin
 3
2|x|

−i
√
2 cos
 3
2|x|

+ · · · ,
(2.43)
yielding the expected asymptotic oscillatory behaviour to be found at anti-Stokes lines.
Of course the transseries construction includes much more information beyond ﬁnding this
oscillatory behaviour. As one keeps rotating in the complex plane, successively crossing Stokes
lines, the transseries solution displays its full multi-sheeted structure encoded in (2.39). Let us
explore this particular point. An exact evaluation of the quartic-potential integral around the
“elementary” contours of ﬁgure 1 is possible, with the diﬀerent results being written in terms of
modiﬁed Bessel functions of the ﬁrst kind; concretely as linear combinations of16
r
3
4x e−3
4x I± 1
4
 3
4x

.
(2.44)
However, all such results have branch cuts along the negative real axis and the question remains
on how to explicitly implement the appropriate analytic continuation yielding a fully nonper-
turbative solution to our problem, in its correct domain of validity. This is one of the points
encoded in the Stokes transitions (2.37) and (2.38): they already automatically yield this analytic
continuation with the prescribed monodromy—the only point left to address being an adequate
resummation of the diﬀerent asymptotic series, which is now just a numerical question. To illus-
trate this point, let us again start oﬀat arg x = 0−with Z(x, 1, 0), let us ﬁx |x|, and let us rotate
arg x around the origin four times, according to the monodromy (2.39). The result is shown
in ﬁgure 4, where we have set |x| = 0.21, resummed the asymptotic series with (appropriately
chosen) Pad´e approximants, and rotated as described: in this way, via Stokes transitions, the
transseries describes a smooth trajectory over the multi-sheeted solution to our problem.
This brief overview of the quartic-potential integral introduced some of the ideas of resurgence
in a very simple setting, and also illustrated how resurgent analysis is particularly straightforward
for linear systems (i.e., with a ﬁnite number of instanton sectors and Stokes constants). It is
of course important to point out that the story is very diﬀerent for generic nonlinear systems,
with multi-instanton sectors and even resonance, where trying to build the correct analytic
continuation as described above is already an extremely non-trivial problem (see [15] for the
full Stokes transitions generalizing (2.37) and (2.38) and a glimpse at the general monodromy
operator (2.39)). The interested reader may ﬁnd more details on resurgent calculus in appendix A.
