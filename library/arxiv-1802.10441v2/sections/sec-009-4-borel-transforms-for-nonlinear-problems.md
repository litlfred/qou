---
doc_id: arxiv-1802.10441v2
doc_title: "A Primer on Resurgent Transseries and Their Asymptotics"
section_id: sec-009-4-borel-transforms-for-nonlinear-problems
section_title: "Borel Transforms for Nonlinear Problems"
section_number: 4
pages: 67-79
source_pdf: 1802.10441v2.pdf
source_sha256: 09567e3c413cfb2c
toc_source: outline
doc_brief: "A Primer on Resurgent Transseries and Their Asymptotics — The computation of observables in general interacting theories, be them quantum mechanical, ﬁeld, gauge or string theories, is a non-trivial"
---
Borel Transforms for Nonlinear Problems
Let us now go back to Borel analysis, as discussed throughout section 2, in order to give it a more
systematic basis. This is a more general and powerful tool than steepest-descent analysis (and its
generalizations): all it requires to start-oﬀis some asymptotic series, regardless of where it came
from or how was it computed originally67. Its blindness to the origin of the asymptotic sequences
at play implies that it addresses linear and nonlinear problems equally well (as introduced in
section 2). Furthermore, from a quantum ﬁeld theoretic standpoint, it always works for any
observable, not being limited to the partition function, or to functional integrals or functional
diﬀerential equations, or whatever else; and not caring if the nonperturbative eﬀects at hand
are multi-instantons, or multi-renormalons, or whatever else. Following a pragmatic point-of-
view, one need not dwell much on the origins of any given (perturbative) factorially-divergent
sequences, but rather simply focus on how to use them as an input in order to start the resurgence
program, building towards ﬁnding their (nonperturbative) transseries completions.
In fact, the Borel transform of any such asymptotic sequence is the ﬁrst step towards im-
plementing the resurgence program: as discussed in section 2, resurgence emerges out of an
analysis of Borel singularities, with its algebraic formulation following from an abstraction of
the behaviour of these very same Borel transforms near their respective singularities. How Borel
transforms are deﬁned, and how resurgence is already evident from their singular structure on
the Borel plane, is what we shall discuss in the following and place on ﬁrmer grounds. A better
understanding of resurgence, as we wish to discuss in the upcoming section 5, implies that we
ﬁrst need to understand Borel analysis in a bit more detail than we have done up to this point.
The Borel Integral Representation of a Partition Function
In retrospect, our deﬁnition of a Borel transform in (2.3) might now seem a bit vague or imprecise:
why were the powers of the x and s variables related the way they were?, or why was the argument
of the Gamma-function chosen the way it was? In order to properly deﬁne a Borel transform,
and understand what kind of freedom such deﬁnition will nonetheless still entail, we shall start
by going back to our earlier discussion on the Borel-like rewriting of a partition function, in
(3.19) and (3.20) (albeit for the present purposes it will be enough to restrict to one-dimensional
integrals). This will illustrate the aforementioned freedom in a (by now) familiar setting.
Consider as usual a “partition function”, described by a one-dimensional integral68
Z(n)(λ) = 1
2π
Z
Γn
dz e−Vλ(z).
(4.1)
Herein we are considering a general analytic potential Vλ(z), depending on some coupling constant
λ, with a set of saddle-points labelled by z∗
n(λ) and given by its critical points. The integration
contour Γn is the steepest descent-contour, or Lefschetz thimble, through the saddle z∗
n. Thus,
the above integration deﬁnes the contribution to the partition function from each saddle. To
make it a bit more explicit, let us expand the potential around this nth saddle as69
Vλ(z) = Vλ(z∗
n) +
N
X
k=1
(z −z∗
n)k
k!
dkVλ
dzk

z=z∗n
≡V ∗
n (λ) + V (n)
λ
(z).
(4.2)
67It even works for sequences with rather abstract origins, as for example sequences of enumerative invariants
in algebraic geometry [81], or even more abstract combinatorial sequences [48].
68Throughout this section we shall suppress ℏand only focus on the coupling constant, for the sake of notational
simplicity. Of course it can be added back-in straightforwardly, or attached to the coupling as in section 2.
69Herein, N could in principle be inﬁnite.
– 66 –
Rewriting the integral above, (4.1), we then have
Z(n)(λ) = e−V ∗
n (λ)
2π
Z
Γn
dz e−V (n)
λ
(z).
(4.3)
The coupling constant can take any complex value, λ = |λ| eiθ, which implies that the
steepest-descent contour itself will depend on its phase, θ, as Γn ≡Γn(θ). Having ﬁxed θ, one
can then perform the familiar (asymptotic expansion) evaluation of the integral, in powers of the
coupling. This results in the usual
Z(n)(λ) = e−V ∗
n (λ) Φn(λ),
(4.4)
where70
Φn(λ) ≃λβn
+∞
X
k=0
Z(n)
k λk,
(4.5)
with the coeﬃcients Z(n)
k
given by
Z(n)
k
≡1
k!
Z
Γn
dz dk
dλk e−V (n)
λ
(z)

λ=0
.
(4.6)
Of course that in all cases of interest to us, this expansion is asymptotic with the standard
large-order behaviour
Z(n)
k
∼k!.
(4.7)
Φn(λ) is thus the asymptotic perturbative expansion of the original partition function around
the z∗
n saddle; an analysis which may be repeated for all saddle-points of the potential.
Following the discussion at the beginning of section 2, one should now Borel transform the
asymptotic expansion (4.5) by means of (2.3). This uses the (still not fully justiﬁed) assignment
where λα →sα−1
Γ(α) (with the exception of the residual coeﬃcient Z(n)
0
when there is one, i.e., the
leading constant term when βn = 0; and while assuming βn ≥0). The Borel transform is thus
written as
B[Φn](s) =
+∞
X
k=0
(1 −δk,0δβn,0) Z(n)
k
sk+βn−1
Γ(k + βn).
(4.8)
This series has a ﬁnite, non-zero radius of convergence, whose analytic-continuation yields a
structure of singularities and branch-cuts which will give rise to the resurgence properties of the
partition function. This partition function can then be properly deﬁned via Borel resummation,
(2.4), which is given by a Laplace-type71 integral as (for the moment considering the direction
of integration along the positive real axis)
Z(n)(λ) = e−V ∗
n (λ)

Z(n)
0
δβn,0 +
Z +∞
0
ds B[Φn](s) e−s
λ

.
(4.9)
This is not the only way to ﬁnd a Borel-like integral-representation of our partition function.
For example, one could have instead followed the strategy outlined in the previous section 3,
changing the variable of integration from z to the potential as in (3.19).
Let us next check
70In this expression we are allowing for the leading term to start at some general power, βn, of the coupling.
71In fact, the map λα →sα−1
Γ(α) is an inverse Laplace transform on each term of the asymptotic series.
– 67 –
whether this leads to the same result as (4.9). First, one needs to assume that there exists a
change of variables, from our current integration variable z to a new one x, as in z = z(x, λ),
such that the potential can be rewritten factoring out the coupling constant,
Vλ(z) ≡1
λ v(x).
(4.10)
In this case, the partition function may be written as
Z(n)(λ) = e−1
λ v∗
n
2π
Z
Γn
dx dz(x, λ)
dx
e−1
λ v(n)(x).
(4.11)
Of course that the contour Γn also changes, as to become a steepest-descent contour in the new
variable x. We shall proceed by following the discussion in [44], addressing the slightly more
general integration problem
Z(n)(λ) = e−1
λ v∗
n
2π
Z
Γn
dx g(x, λ) e−1
λ v(n)(x),
(4.12)
for some function g(x, λ) with an explicit coupling dependence. But we shall nonetheless focus
on the situation of interest to the present discussion, where this coupling dependence may be
factored out in the form
g(x, λ) = eg(x)
√
λ
.
(4.13)
Having this in mind, the adequate rewriting of the partition function becomes
Z(n)(λ) = e−1
λ v∗
n
1
√
λ
Ψn(λ),
(4.14)
where
Ψn(λ) = 1
2π
Z
Γn
dx eg(x) e−1
λv(n)(x).
(4.15)
First note that (4.15) is already of similar form to our earlier Borel resummation in (4.9).
To try to make it equivalent, and identify the Borel transform in the process, one is tempted to
deﬁne the Borel plane as
s ≡v(n)(x).
(4.16)
Given that the integration contour Γn in (4.15) is a steeepest-descent contour, this seems to
guarantee that the corresponding integration upon the s-plane, via (4.16), is in fact an integration
over the interval (0, +∞) as one would expect from a Borel resummation (recall (2.4)). However,
this change of variables is not without a few caveats, which have to be taken into account in
order to ﬁnd the correct integration contour and corresponding Borel transform. The ﬁrst thing
to notice is that upon inversion of (4.16), to ﬁnd x ≡x(s), and due to the general nature of the
potential, there can in fact be many roots {xα(s)} which solve this equation. In particular, for
a general polynomial potential there will be as many roots as the order of the potential, all of
them seemingly resulting in the same integration contour s ∈(0, +∞). Closer inspection reveals
that this is not quite so [44]: in fact, it turns out that only two of these roots will pass through
the saddle-point x(z∗
n) when s = 0, while having the required limits at inﬁnity as s →+∞(and
which are determined by the steepest-descent contour Γn). These two solutions will be labeled as
x+(s), corresponding to the half of the contour Γn which emerges from the saddle point and goes
– 68 –
oﬀto inﬁnity; and x−(s), which corresponds to the second half of the contour Γn which comes
in from inﬁnity and into the saddle point. The resulting integration (4.15), after the change of
variables (4.16), then becomes
Ψn(λ) = 1
2π
Z +∞
0
ds
(
eg (x+(s))
dv(n)
dx (x+(s))
−
eg (x−(s))
dv(n)
dx (x−(s))
)
e−s
λ .
(4.17)
The integrand inside the wavy-brackets is the Borel transform of Ψn(λ). Following [44], it can
also be written as a contour integral72,
B[Ψn](s) = 1
2π
(
eg (x+(s))
dv(n)
dx (x+(s))
−
eg (x−(s))
dv(n)
dx (x−(s))
)
=
1
4π2i
1
√s
I
Γ⟲
dx
p
v(n)(x)
v(n)(x) −s eg(x).
(4.18)
The contour Γ⟲is an anti-clockwise contour enclosing the original steepest descent contour Γn.
This expression makes explicit the appearance of the √s factor, crucial to understanding the
origin of the double-valuedness of the map between the s and x variables. One may then think
of this map as deﬁned on a two-sheeted Riemann surface, connected at the saddle-point s = 0,
and where it has zero-phase on the contour associated to x+(s) and acquiring a phase π on the
contour associated to x−(s) (see [44] for ﬁgures and further details).
At this point, we have described two routes towards computing the Borel transform of our
original partition function (4.1). The ﬁrst approach directly uses the asymptotic expansion of
Φn(λ), alongside our initial deﬁnition of a Borel transform, (2.3). The second approach changes
variables inside the integral for Ψn(λ), following the strategy in section 3, in particular (3.19)
and (3.20). The results are (4.8) and (4.18), respectively, but these two functions are distinct.
This is rather obvious once one notices that the starting asymptotic expansions diﬀer by a factor
of
√
λ,
√
λ Φn(λ) ≃Ψn(λ).
(4.19)
Of course their respective Borel transforms might still be related. Using the asymptotic expansion
of Φn in (4.5), and rewriting it with this extra
√
λ factor, essentially only changes βn as βn →
βn + 1
2. Then the power-series deﬁnition for the Borel transform of Ψn(λ) is
B[Ψn](s) = B[
√
λ Φn](s) =
+∞
X
k=0

1 −δk,0δβn,−1
2

Z(n)
k
sk+βn−1
2
Γ(k + βn + 1
2).
(4.20)
As such—and in spite of the fact that B[Φn] and B[Ψn] are diﬀerent functions, possibly
with diﬀerent singularity structure upon the complex plane—the question we have left to answer
is whether the resurgence information encoded in B[Φn], (4.8), is the same as that encoded in
B[Ψn], (4.20), and how can it be read-oﬀeasily in these two diﬀerent cases. We shall carry out
this analysis in our favourite (and simplest!) example so far, the quartic partition-function (2.9).
But before we do that, let us make two comments.
First, as already mentioned, Borel
transforms are naturally attached to any asymptotic (perturbative) expansions, being completely
independent of partition functions, or integrals, or steepest-descent methods. We just chose the
above example of a partition-function integral, evaluated via saddle-points, in order to illustrate
this apparent ambiguity concerning the deﬁnition of a Borel transform in a simple and familiar
setting. Second, expecting that B[Φn] and B[Ψn] yield the same resurgence information, i.e., that
72Notice that this calculation also helps making (3.20) a bit more explicit.
– 69 –
if the initial asymptotic sequences are somehow related then so should their Borel transforms
be, is an extremely natural expectation: as the inverse Borel transform is essentially a Laplace
transform, under reasonable assumptions the basic properties of this linear integral operator
imply elementary, straightforward relations such as, e.g.,
B[λ−1Φ](s) = ∂
∂sB[Φ](s).
(4.21)
Relations such as this strongly hint that very likely also the resurgence structure will be translated
along, and we shall make the required dictionary precise in the following.
Constructing Borel Transforms: Some Examples
Now that we have realized that there is some ambiguity, or freedom, in the deﬁnition of what
a Borel transform is, the reader might be asking: then what is the correct deﬁnition? As we
shall see, this question is somewhat irrelevant for one should ask beforehand: does this freedom
matter? To anticipate the upcoming conclusion, the answer is that in fact it does not matter, as
the resurgence properties may be read-oﬀfrom any “representative” of the Borel transform.
The quartic partition-function (2.11) was thoroughly analyzed in section 2, with Borel trans-
forms computed straight out from the (perturbative) asymptotic expansions (2.17) and (2.18);
recall the resulting (2.24) and (2.25). Let us next try to obtain these same Borel transforms
directly out from the partition function, as described above. Recall that the quartic potential
(2.10) has three saddle points, located at z∗
0 = 0, z∗
± = ±
q
6
λ. Rescaling out the coupling con-
stant73 in (2.9) by changing variables inside the integral as74 z =
x
√
λ, one can rewrite the quartic
partition-function around each saddle, following (4.12) and (4.14), as
Z(0)(λ) =
1
2π
√
λ
Z
Γ0
dx e−v(0)(x)
λ
≡
1
√
λ
Ψ0(λ),
(4.22)
Z(±)(λ) = e−3
2λ
2π
√
λ
Z
Γ±
dx e−v(±)(x)
λ
≡e−3
2λ
1
√
λ
Ψ±(λ),
(4.23)
where the rescaled saddles are now x∗
0 = 0 and x∗
± = ±
√
6. The “local” potentials above are
v(0)(x) = 1
2x2 −1
24x4
and
v(±)(x) = −3
2 + 1
2x2 −1
24x4,
(4.24)
while the steepest-descent contours of integration can be read-oﬀfrom ﬁgure 2; which for arg λ =
0 are
Γ0 =

−∞ei π
4 , +∞ei π
4

,
(4.25)
Γ−=

−∞ei π
4 , +∞ei 3π
4

,
(4.26)
Γ+ =

−∞ei 5π
4 , +∞ei 7π
4

.
(4.27)
Do note that each of these contours naturally passes through its respective saddle.
73Further recall that, as compared to section 2, we have now set ℏ= 1 and only use λ for the overall coupling.
74Do not mistake the (silent) integrand variable x in this section with the (overall) coupling x of section 2!
– 70 –
We proceed with the change of variables (4.16), deﬁning the Borel plane as
s = v(n)(x)
for
n = 0, ±.
(4.28)
Inverting this map yields x ≡x(s). As we are dealing with a polynomial potential of fourth
degree, one ﬁnds four diﬀerent solutions to this equation. They are:
Saddle x∗
0 :
x(±)
± (s) = (±)
v
u
u
t6
 
1 ±
r
1 −2s
3
!
,
(4.29)
Saddle x∗
± :
x(±)
± (s) = (±)
v
u
u
t6
 
1 ±
r
−2s
3
!
.
(4.30)
Note that, with a slight abuse of notation, in here the ± and (±) signs in the solutions are
labeling the solutions for each saddle, and are not related to the ± signs labeling the saddles—
which hopefully will be clear from context. All these maps will result in a variable s which is
varying in (0, +∞), but, as we discussed earlier, only two for each saddle will correspond to the
original steepest-descent contours Γn. After some careful examination of the signs of the square
roots, one ﬁnds that as s varies from zero to positive inﬁnity for the saddle x∗
0 one needs to choose
x(−)
−(s) ∈

0, +∞ei π
4

,
x(+)
−(s) ∈

0, −∞ei π
4

.
(4.31)
In this way x(−)
−
corresponds to the half-contour leaving the saddle-point oﬀto inﬁnity, while x(+)
−
corresponds to the half-contour coming into the saddle-point from inﬁnity. In a self-explanatory
notation, we can thus write Γ0 ≡Γ(−)
−
−Γ(+)
−. A completely analogous analysis may be done
for the other saddles, x∗
±, where from the four solutions previously found, two go through one
saddle, the other two through the other. In particular, as one varies s ∈(0, +∞), one has:
Saddle x∗
+ :
Γ+ = Γ(+)
+
−Γ(+)
−,
(4.32)
Saddle x∗
−:
Γ−= Γ(−)
−
−Γ(−)
+ .
(4.33)
One can proceed by using the Laplace integral-representation for Ψn(λ) in (4.17) in order to
compute the Borel transforms of Ψ0(λ) and Ψ±(λ), via (4.18). For the “perturbative saddle”,
Ψ0(λ) = 1
2π
Z +∞
0
ds



1
dv(0)
dx

x(−)
−(s)
 −
1
dv(0)
dx

x(+)
−(s)



e−s
λ =
= 1
2π
Z +∞
0
ds



2
dv(0)
dx

x(−)
−(s)



e−s
λ ,
(4.34)
as dv(0)
dx

x(−)
−(s)

= −dv(0)
dx

x(+)
−(s)

=
q
6(1 −
p
1 −2s/3)
p
1 −2s/3. It then follows:
B[Ψ0](s) =
1
2π√s
r
1 +
q
1 −2s
3
q
1 −2s
3
.
(4.35)
– 71 –
In much the same way we can calculate
Ψ+(λ) = −Ψ−(λ) ≡
Z +∞
0
ds B[Ψ1](s) e−s
λ ,
(4.36)
leading to the Borel transform
B[Ψ1](s) = −
i
2π
√
2s
r
1 +
q
1 + 2s
3
q
1 + 2s
3
.
(4.37)
At ﬁrst sight the Borel transforms we have just computed, B[Ψ0](s) and B[Ψ1](s), look very
diﬀerent from the Borel transforms computed in subsection 2.2, (2.24) and (2.25). This should
not come as a surprise: indeed, as discussed earlier in this section, the asymptotic expansions for
the Φ’s and the Ψ’s diﬀer by a factor of
√
λ. But as a consistency check on our calculations, we
may now show how to obtain B[Ψ0](s) and B[Ψ1](s) directly from the asymptotic expansions for
Φ0 and Φ1, written in (2.17) and (2.18). Recalling that Φ0 is the expansion around the saddle
x∗
0, and that Φ1 the expansion around either saddle x∗
± , we are expecting to ﬁnd:
B[Ψ0](s) = B[
√
λ Φ0](s),
(4.38)
B[Ψ1](s) = B[
√
λ Φ1](s).
(4.39)
Let us check that this is in fact veriﬁed. Start with the asymptotic expansion for Φ0(λ), in (2.17),
which we reproduce in here
Φ0(λ) ≃
+∞
X
k=0
Z(0)
k
λk,
Z(0)
k
=
2
3
k
(4k)!
26k (2k)! k! Z(0)
0 ,
(4.40)
and where in the present conventions Z(0)
0
=
1
√
2π. Computing the Borel transform above, using
(4.20), it follows
B[
√
λ Φ0](s) =
+∞
X
k=0
Z(0)
k
sk−1
2
Γ
 k + 1
2
 =
1
2π√s
r
1 +
q
1 −2s
3
q
1 −2s
3
,
(4.41)
which is precisely B[Ψ0](s) as expected.
Performing the same analysis using the asymptotic
expansion for Φ1(λ), in (2.18), one likewise obtains
B[
√
λ Φ1](s) =
+∞
X
k=0
Z(1)
k
sk−1
2
Γ
 k + 1
2
 = −
i
2π
√
2s
r
1 +
q
1 + 2s
3
q
1 + 2s
3
,
(4.42)
which precisely matches B[Ψ1](s). This explicitly checks our calculations, verifying how there is
more than one way to compute a Borel transform, leading to distinct, albeit related results.
At this stage we are back to our main question. The Borel transforms computed in section 2,
(2.24) and (2.25), had a singularity structure with poles and logarithms, (2.26) and (2.27), which
immediately made explicit the resurgence properties of the quartic partition-function. In fact, the
– 72 –
abstraction of these resurgence properties out from their associated Borel singularities, realized
in the resurgence relations (2.31) and (2.32), or in the (ﬁnite) alien chain (2.33), was what then
allowed to jump-start the whole resurgence program. But will the same remain true with the
Borel transforms we have just computed, (4.35) and (4.37)? How can we recover the (algebraic)
resurgence structure encoded in (2.33) out of these “new” Borel transforms?
The ﬁrst thing to notice is that the Borel transforms (4.35) and (4.37) both have a square-
root singularity at the origin, i.e., ∼1/√s near s = 0. This is a somewhat artiﬁcial singularity
from the resurgence standpoint, and is essentially related to the coupling square-root in the initial
asymptotic expansion. In order to infer whether there is any clean resurgent behaviour in our
“new” Borel transforms, we need to analyze them away from this singularity. In fact, we shall
need to focus on the singularity at s = 3
2 of the Borel transform B[Ψ0](s), and on the singularity
at s = −3
2 of the Borel transform B[Ψ1](s). If resurgence is also at work in here, near each of
these singularities we should see the “reappearance” of the other sector.
Expanding the Borel transforms (4.35) and (4.37) near their singularities at s = ±A ≡±3
2,
we ﬁnd
B[Ψ0](s) =
+∞
X
k=−1
B(0)
k
(s −A)
k
2 ,
B(0)
k
= ei kπ
2
2π3/2
Γ
 k + 3
2

Γ (k + 2) A−k+1
2 ,
(4.43)
B[Ψ1](s) =
+∞
X
k=−1
B(1)
k
(s + A)
k
2 ,
B(1)
k
=
eiπ
(2π)3/2
Γ
 k + 3
2

Γ (k + 2) A−k+1
2 .
(4.44)
Recall that back in (2.26) and (2.27) the singularities were restricted to a simple pole and a
logarithm branch-cut. Things here are a bit “messier”, as there is now an inﬁnite number of
branch-cuts, one per fractional power in the above expansions (i.e., whenever k is odd). Thus,
at ﬁrst sight, it now seems much harder to ﬁnd the resurgence of, say, the Ψ1 sector inside the
expansion of B[Ψ0](s) around s = A, due to this plethora of branch-cuts. This scenario quickly
becomes more amenable once one computes the expansion of B[Ψ1](s −A) near s = A (which
anyways is what we hope to ﬁnd inside B[Ψ0](s) near s = A in the ﬁrst place). One easily obtains
B[Ψ1] (s −A) =
+∞
X
k=−1
bB(1)
k
(s −A)k+ 1
2 ,
bB(1)
k
= i eiπk
2π3/2
Γ
 2k + 5
2

Γ (2k + 3) A−(k+1).
(4.45)
Comparing the coeﬃcients bB(1)
k
with those particular coeﬃcients B(0)
k
which were attached to a
singular fractional-power, i.e., with the coeﬃcients B(0)
2k+1, one ﬁnds
B(0)
2k+1 = bB(1)
k .
(4.46)
In this way, one may split the power-series expansion (4.43) into its regular holomorphic half and
its singular half, both of which are inﬁnite series on their own. Then, the singular series will
match (4.45) above in such a way that one can write the resurgence-like relation
B[Ψ0](s) = (+2) × 1
2 B[Ψ1] (s −A) + holomorphic.
(4.47)
The exact same analysis equally applies to B[Ψ1](s). This time around
B[Ψ0] (s + A) =
+∞
X
k=−1
bB(0)
k
(s + A)k+ 1
2 ,
bB(0)
k
=
1
21/2π3/2
Γ
 2k + 5
2

Γ (2k + 3) A−(k+1),
(4.48)
– 73 –
in such a way that
B(1)
2k+1 = −1
2
bB(0)
k ,
(4.49)
from where the resurgence-like relation emerges
B[Ψ1](s) = (−1) × 1
2 B[Ψ0] (s + A) + holomorphic.
(4.50)
One may compare these results, (4.47) and (4.50), to (2.26) and (2.27), respectively. Recall that
one needs to use the “dictionary” from (3.34) to read Stokes constants. In this way, via (3.34),
(4.47) yields the Stokes constant S1 = −2, which is the precise constant obtained in (2.31).
Likewise, (4.50) yields the Stokes constant S−1 = 1, which matches the one obtained in (2.32).
We may ﬁnally conclude that the resurgence structure is seen both by the Ψ-“representative”
which was used above, as well as by the Φ-“representative” used in section 2. Further, as expected,
both these descriptions lead to the exact same structure, i.e., they are in the same “class”. This
means that, starting-oﬀfrom our “new” resurgence relations (4.47) and (4.50), we may once again
forget about any functional details concerning Borel singularities, and express resurgence solely
at the level of the asymptotic series Ψ0(λ) and Ψ1(λ) (our transseries building blocks). Herein,
resurgence is likewise formalized at an abstract level using alien derivatives and bridge equations
in the exact same fashion as before, i.e., using the same bridge equations (2.31) and (2.32) and
the same (ﬁnite) alien chain (2.33) with its associated allowed motions. The main diﬀerence, of
course, is in the calculation process leading up to (4.47) and (4.50). Unlike (2.26) and (2.27),
we no longer have just a ﬁnite number of singular structures (in fact, two singular contributions,
one pole and one logarithmic branch-cut), but rather an inﬁnite number of singular fractional
powers, with the “reappearance” properties intertwined inside this series. While in the former
case resurgence is seen directly in the functional coeﬃcients of the singularities, in the latter case
resurgence is only seen once the numerical coeﬃcients of all singular powers are hold together.
In other words, although (as before) we still need to take into account all singular structures,
now this amounts to an inﬁnite number of terms—just a few will not be enough!
This implies that using the Φ-“representative” rather than the Ψ-“representative” allows for
a more transparent reading of the encoded resurgence structure. For convenience, one should
thus select the Φ-“representative” as the “cleanest” representative, leading up to the deﬁnition
of a simple resurgent function, see, e.g., [109, 55, 56, 212]. A simple resurgent function is a
resurgent function (asymptotic series) for which its Borel singularities solely reduce to a simple
pole alongside a logarithmic branch-cut. To be fully precise, we should not say “simple resurgent
function”, but rather “simple resurgent Borel representative”—out of the (possibly) inﬁnite
number of distinct but related Borel representatives, for the (possibly) inﬁnite number of distinct
organizations of the asymptotic series we started oﬀwith. This will be made precise below.
Do note that our example above corresponds to a linear problem, where we were able to
compute everything exactly. In general, nonlinear problems this will not be the case. This implies
that in such cases one can only access partial information concerning Borel singularities and, if
not dealing with a simple representative, the resurgence properties of our asymptotic sequence
will be masked and may be very diﬃcult to retrieve. It then becomes of utmost importance to
know how to reach a simple Borel representative, independent of our starting point. As we shall
discuss next, there is a very precise way of relating Borel transforms associated to asymptotic
series which diﬀer by factors of the coupling, and all members of such a family of sequences will
be equally well described by their single simple representative.
This analysis makes two things clear. The ﬁrst is that the deﬁnition of a Borel transform
does not need to be very precise, and may allow for some freedom as discussed. It does not really
– 74 –
matter, as at the end of the day one reaches the same resurgence structure. The second is that
precisely because one always ends up with the same algebraic structure (upon abstraction from
the functional nature of Borel singularities), the true fundamental structure to work with is that
of abstract bridge equations and alien chains, from where all nonperturbative results may follow.
On the Class of Simple Resurgent Functions
Let us consider any observable Φ, typically arising from some nonlinear problem, with an asymp-
totic perturbative expansion in the coupling λ given by
Φ(λ) ≃
+∞
X
k=0
Φk λαk+β,
(4.51)
with α, β ∈R. Let us further assume that the large-order behaviour of the (factorially divergent)
coeﬃcients above is of the form
Φk ∼(αk + δ −1)!,
(4.52)
with some other δ ∈R. Given this data, we wish to compute the Borel transform of Φ, B[Φ](s), in
such a way as to obtain a simple representative, i.e., in such a way that B[Φ](s) only has simple
poles and logarithmic branch-points as singularities (this is known as a simple singularity75).
That is to say
B[Φ](s) =
S′
ω
2πi (s −ω) + Sω × B[Ψω] (s −ω) log (s −ω)
2πi
+ holomorphic,
(4.53)
near each singular point ω, with76 S′
ω, Sω ∈C and Ψω some other asymptotic sector (such that
B[Ψω] is holomorphic near the origin, i.e., it introduces no further singularities in (4.53) above).
When all that is available to us is an asymptotic sequence as in (4.51), one might be tempted
to use our initial deﬁnition of Borel transform, (2.3), and thus write
B[Φ](s) =
+∞
X
k=0
Φk
sαk+β−1
Γ (αk + β).
(4.54)
The problem, of course, is the oﬀ-set δ. If δ̸ = β, we are not removing the precise factorial growth
and this will result in more intricate Borel transforms than one would wish for. The solution is
nonetheless simple. Introducing
Φ[γ](λ) ≡λγ Φ(λ) ≃
+∞
X
k=0
Φk λαk+β+γ
(4.55)
and choosing γ = δ −β, then the Borel transform of Φ[γ] will remove the precise factorial growth
leading to the simple representative,
B[Φ[δ−β]](s) =
+∞
X
k=0
Φk
sαk+δ−1
Γ (αk + δ).
(4.56)
75All which is required is that the function in front of the logarithm is holomorphic. This requirement allows
this function to be rewritten—or understood—as the Borel transform of some other asymptotic series (evaluated
around the origin of its own complex Borel plane), as given in the expression above. In this setting, B[Ψω] is
usually denoted as the minor of B[Φ] (at ω, along the ray arg ω).
76To be precise, S′
ω = Sω × residual coeﬃcient. In other words, up to the residual coeﬃcient (and a factor of
2πi), Sω is the residue of B[Φ](s) at ω (hence the nomenclature “Borel residue” used throughout the text).
– 75 –
All asymptotic expansions of the type Φ[γ](λ) = λγ Φ(λ), with γ ∈R, are said to be in
the same resurgence class (or family), meaning that their resurgence structure is equivalent for
all values of γ and that they may all be related to the one particular choice ¯γ where the Borel
transform B[Φ[¯γ]](s) will have the singularity structure (4.53) of a simple resurgent function. We
shall denote this particular choice, Φ[¯γ], as the standard representative, the representative where
resurgent analysis is most straightforward. One may reach this standard representative directly
at the level of the Borel transforms: in appendix E we show how to relate Borel transforms of
distinct members in the family {Φ[γ]}, leading up to77
B[Φ[γ′]](s) = Dγ−γ′
s
B[Φ[γ]](s).
(4.57)
In here, Dα
s is the order-α (fractional) derivative with respect to s, when α > 0; and it is the
(fractional) |α|-integration with respect to s, when α < 0 (but see appendix E and, e.g., [167]
for further details). Having this relation in mind, once one computes the Borel transform of
some non-standard representative Φ[γ], the only diﬃculty in subsequently ﬁnding the standard-
representative Borel transform B[Φ[¯γ]](s) is how to ﬁnd ¯γ. At the level of Borel transforms this
is done via an analysis of the original B[Φ[γ]](s) around its singular points, which however is not
necessarily always straightforward as we shall illustrate next.
Another Look at the Quartic Partition-Function
Let us illustrate how (4.57) works in practice, back in the example of the quartic partition-
function. We shall focus on the saddle x∗
0 and, for the sake of notational simplicity, suppress the
0 subscript in the asymptotic series around this saddle, say Φ0(λ) in (2.17) or Ψ0(λ) in (4.34),
from now on. In this example we already know which is the standard representative; it is the
original asymptotic series (2.17) with (simple) Borel transform (2.26), which we shall denote by
Φ[0]. All other family members within this resurgence class may be obtained via
Φ[γ](λ) = λγ Φ[0](λ).
(4.58)
For example, Ψ =
√
λ Φ in (4.34) may now be written as Φ[1/2](λ). Equation (4.57) then explicitly
relates both these Borel transforms (which we computed earlier) as
B[Φ[0]](s) = D1/2
s
B[Φ[1/2]](s).
(4.59)
Here we have to deal with a non-local fractional operator, the semi-derivative D1/2
s
, which is
deﬁned by (see, e.g., [167] or appendix E)
D1/2
s
f(s) =
1
Γ (1/2)
d
ds
Z s
0
dt
f(t)
√s −t.
(4.60)
It is this non-locality of the semi-derivative which explains why all the resurgence information
which is “localized”, as functional coeﬃcients, in the two singularities of B[Φ[0]](s) becomes
“spread-out” over the inﬁnite number of singular branch-cuts in B[Φ[1/2]](s), as discussed earlier.
The formal derivation that (4.59) above holds, at the level of series expansions, may be found in
appendix E. Here, we shall instead focus on this relation at the level of Borel singularities, i.e.,
we shall analyze the validity of (4.59) around s = A (we are addressing the perturbative saddle).
77Residual coeﬃcients, which need to be removed upon Borel transformation, must be considered separately.
– 76 –
Recall that the expansion of B[Φ[1/2]](s) around s = A is given by (4.43), which we (partially)
recall in here as
B[Φ[1/2]](s) =
+∞
X
k=−1
B(0)
k
(s −A)
k
2 .
(4.61)
In order to ﬁnd the action of the semi-derivative on this function, let us ﬁrst compute the action
of the semi-derivative on each fractional-power term. Using its deﬁnition, one ﬁnds78
D1/2
s
(s −A)
n
2 =
(−A)
n
2 +1
(n −1)
√
π s3 −(−A)
n
2 (s −A)
(n −1)
√
π s3
2F1

1, −n
2 , −1
2

 s
A

,
n ≥2, (4.62)
D1/2
s
(s −A)
1
2 = −i
r
A
π s +
i
√π log
√s +
√
A

−
i
2√π log (s −A) +
√π
2 ,
(4.63)
D1/2
s
(s −A)0 =
1
√π s,
(4.64)
D1/2
s
(s −A)−1
2 =
r
A
π s
(−i)
s −A.
(4.65)
The hypergeometric function is easily expanded using its standard properties; see, e.g., [198].
In particular, this directly shows how when n ≥2 and n is even there are no logarithmic
contributions; while when n ≥3 and n is odd, there will be. In the latter case, for z ≡s
A →1−,
2F1

1, −n
2 , −1
2

 z

=
3
2
Γ
  n−1
2

Γ
 −n
2
 (z −1)
n−3
2
log (1 −z) ×
(4.66)
×
+∞
X
k=0
Γ
 k −3
2

Γ (k + 1) (1 −z)k + regular (non-logarithmic) terms.
Using this expansion alongside the semi-derivatives above, one can compute, term by term,
D1/2
s
B[Φ[1/2]](s) =
+∞
X
k=−1
B(0)
k
D1/2
s
(s −A)
k
2 = −iB(0)
−1
√π
1
s −A −iB(0)
1
2√π log (s −A) +
(4.67)
+i log (s −A)
+∞
X
m=1
(−1)m B(0)
2m+1
Γ (m + 1) Γ
 −m −1
2
 (s −A)m + regular terms.
Recall how we are only interested in the singular terms.
Next, in order to compare to the
expansion of B[Φ[0]](s) around the same point and check if we do obtain the same result, we
also need to expand (2.26). Using the exact information encoded in (2.25) and expanding the
hypergeometric function akin to what was done above, it follows
B[Φ[0]](s) = −1
2π
3
2
1
s −A +
1
16π
3
2
log (s −A) +
(4.68)
+
1
3
√
2π
5
2
log (s −A)
+∞
X
m=1
(−1)m
Am
Γ
 m + 5
4

Γ
 m + 7
4

Γ (m + 1) Γ (m + 2) (s −A)m + regular terms.
78Below, the (−1) factor multiplying A is actually e−iπ, while we change signs as (A −s) = eiπ(s −A).
– 77 –
It is now a matter of some simple algebra to check that we have obtained the very same result
and thus checked the validity of (4.59). A completely analogous comparison may be done for the
nonperturbative saddles, matching the Borel transforms of Φ1 and Ψ1 close to the singularity at
s = −A. In this way, these Borel transforms encode the same resurgence information and thus
belong to the same resurgence family. Further, it should be clear that the resurgence information
which is somewhat “locally” encoded in B[Φ](s), becomes “non-locally” encoded in B[Ψ](s) due
to the non-local nature of the (fractional) semi-derivative.
