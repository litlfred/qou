---
doc_id: arxiv-1802.10441v2
doc_title: "A Primer on Resurgent Transseries and Their Asymptotics"
section_id: sec-007-26-asymptotics-and-large-order-behaviour-free-en
section_title: "Asymptotics and Large-Order Behaviour: Free Energy"
section_number: 2.6
pages: 44-58
source_pdf: 1802.10441v2.pdf
source_sha256: 09567e3c413cfb2c
toc_source: outline
doc_brief: "A Primer on Resurgent Transseries and Their Asymptotics — The computation of observables in general interacting theories, be them quantum mechanical, ﬁeld, gauge or string theories, is a non-trivial"
---
Asymptotics and Large-Order Behaviour: Free Energy
Having discussed all basic ideas and constructed a transseries solution for the free energy, dis-
playing an inﬁnite number of (multi) instanton sectors, we may ﬁnally turn to a rather interesting
feature of resurgent transseries: the fact that these constructions may be very explicitly tested,
by means of resurgent large-order numerical analysis. In particular the tests we shall present
next will very precisely conﬁrm the structure we have put forward in the previous subsections.
The numerical tests we wish to perform are tests on the asymptotics of the diﬀerent mutli-
instantonic sectors, as predicted by the resurgent structure of the transseries we have proposed,
and given known coeﬃcients associated to other sectors than the one we are testing (e.g., com-
puted by the recursive formulae in appendix D). But before diving into numerics, one must pay
attention to a couple of details concerning these coeﬃcients. Comparison of the actual quartic
free-energy transseries (2.98) with its “one-parameter” rewriting (2.95) and (2.96), tells that the
multi-loop multi-instanton coeﬃcients F (n,0)
k
will obey the same recursive equations as the F (n)
k
48In all rigour, this is more of a consistency check that ∆ω is a derivation, as we have not addressed such proof.
– 43 –
coeﬃcients. However, for this match to remain precise, one also has to keep in mind that for
instance the coeﬃcient F (0)
0
should actually be thought of as F (0,0)
0
+ σ2 F (0,1)
0
, and that none of
these will be ﬁxed by the recursion relations. Instead, they belong to the set of initial conditions
one needs to account for, in order to specify a solution to our diﬀerential equation (2.53). It turns
out things are slightly simpler as we may directly compare free energy and partition function.
For instance, the comparisons (2.114) to (2.116) immediately yield a relation between initial data
for the free energies and the coeﬃcients Z(0)
0
and Z(1)
0
of the partition function. In particular,
F (1,0)
0
= Z(1)
0
Z(0)
0
= −i
√
2,
(2.149)
where we used the relation Z(1)
0
= −i
√
2 Z(0)
0 . We shall use this value for the coeﬃcient F (1,0)
0
in
all the large-order tests carried out in this subsection.
Now, in order to understand the nature of the aforementioned resurgent, large-order, numer-
ical tests, let us go back to the Stokes discontinuities (2.46) depicted in ﬁgure 5. As discussed in
subsection 2.4, the resurgent structure of the quartic transseries (2.98) tells us that the sectors
which build-it-up will have either: no Stokes discontinuities (the case of the sector Φ(0,1), as
in (2.101)); or else one single Stokes discontinuity along θ = 0 (the case of Φ(0,0)); or else two
Stokes discontinuities, along both θ = 0 and π (for every other sector, as in (2.102) and, e.g.,
(2.103) or (2.104) or (2.105)). Next, as already discussed in subsection 2.3, given a function F(x)
with discontinuities along some rays starting from the origin on the complex plane, say along
directions θ = 0 and θ = π, Cauchy’s theorem translates to (assuming no contributions around
inﬁnity, also as already discussed in subsection 2.3)
F(x) = −1
2πi
Z +∞
0
dw Disc0F(w)
w −x
−1
2πi
Z −∞
0
dw DiscπF(w)
w −x
.
(2.150)
For the function F above one selects any sector within the transseries, Φ(n,m) (of course in the
case of the perturbative sector there is only one discontinuity, and the second term disappears).
As should be very clear by now, we only know these sectors expressed as asymptotic series. We
do know their Stokes discontinuities, but also these are given as sums over weighted sectors (e.g.,
(2.102)–(2.105)), themselves only known as asymptotic series. So when comparing both sides of
(2.150) we will be comparing asymptotic series, resulting in large-order relations.
Let us begin with the perturbative sector F = Φ(0,0). Using the Stokes discontinuity (2.102)
in the Cauchy formula (2.150), and making asymptotic series explicit,
+∞
X
k=0
F (0,0)
k
xk ≃
+∞
X
n=1
Sn
1
2πi
Z +∞
0
dw e−n A
w
w −x
+∞
X
h=0
F (n,0)
h
wh.
(2.151)
Formally expanding the denominator on the right-hand-side in powers of x, and performing the
resulting w-integrations, one may compare equal powers of x on both sides to obtain (after a
slight rearrangement)49
F (0,0)
k
2πiAk
Γ(k) ≃S1

F (1,0)
0
+
A
k −1 F (1,0)
1
+
A2
(k −1)(k −2) F (1,0)
2
+ · · ·

+
(2.152)
49In here Stokes coeﬃcients and Borel residues are essentially the same, up to a trivial transformation (2.69).
– 44 –
+2−k S2
1

F (2,0)
0
+
2A
k −1 F (2,0)
1
+
(2A)2
(k −1)(k −2) F (2,0)
2
+ · · ·

+ O(3−k).
Holding at large k, this expression50 is a large-order relation. With the aforementioned slight
rearrangement, we made explicit both the leading factorial growth and the subleading exponential
growths. In fact a very distinctive feature in this type of expressions are the ∼n−k contributions:
in the ﬁrst line above one ﬁnds the leading (one-instanton) terms with n = 1, while in the second
line one already ﬁnds exponentially-suppressed contributions with the two-instanton damping
∼2−k, and then on. In this way, large-order power-law corrections are associated to multi-loops,
at ﬁxed instanton number; while large-order exponentially-suppressed corrections are associated
to the diﬀerent multi-instanton numbers.
As they follow from the Stokes discontinuities via simple application of Cauchy’s theorem,
these large-order relations may also be directly written down starting-oﬀby analyzing allowed
motions on our alien chain (which dictated the resurgent structure of the transseries). In fact
the “statistical mechanical” rules for writing down large-order relations will be very similar to
the ones for writing down Stokes discontinuities in subsection 2.4, and equally rather general.
In our present example we are dealing with the chain depicted in ﬁgure 11, and the “functional
component” appearing in the Stokes discontinuity will now be essentially replaced by its integral,
which we shall denote as the large-order factor (the “statistical component” will be essentially
the same). For a path on the chain, connecting the nodes Φ(n,0) →Φ(m,cm), this is
χ(n→m)(k) ≡
1
(m −n)k
+∞
X
h=0
Γ(k −h)
Γ(k)
F (m,cm)
h
((m −n) A)h ,
cm =
 1,
m = 0
0,
m > 0 .
(2.154)
Using this deﬁnition, one may now write down generic large-order relations purely in terms of
motions and data on the alien chain:
50It is also simple to obtain the closed-form expression
F (0,0)
k
≃
+∞
X
n=1
Γ(k)
(nA)k
Sn
1
2πi
+∞
X
h=0
Γ(k −h)
Γ(k)
F (n,0)
h
(nA)h .
(2.153)
Validity for k ≫h reveals the large-order nature of this relation. Note that the ratio of Gamma-functions appearing
in the second sum is subleading: it grows as ∼k−h. See, e.g., [16] for more closed-form large-order relations.
– 45 –
'
&
$
%
Large-order relations: The large-order (large k) behaviour of the coeﬃcients
F (n,0)
k
, associated to the node Φ(n,0), is given by a sum over all forward and backward
paths, linking nodes to the right Φ(m>n,0) and to the left Φ(m<n,0), in addition to a
sum over paths to the extra “orthogonal” node in the chain, Φ(0,1).
Each term in this sum (Φ(n,0) →Φ(m,ℓ=0,1)) can be decomposed into three factors:
• Leading growth-factor, dictated solely by the order k of the coeﬃcient:
Γ(k)
2πi Ak .
• Large-order factor (2.154), dictated by beginning and end nodes:
χ(n→m)(k).
• Statistical factor, sum over all the allowed paths P(n →m) linking the nodes
as in ﬁgure 11:
SF(n→m) ≡
X
P(n→m)
CF(P) w(P).
Spelled out in writing, the result is:
F (n,0)
k
2πi Ak
Γ(k) ≃
X
m̸=n
SF(n→m) χ(n→m)(k).
(2.155)
Let us make a few remarks concerning the above large-order relation. First, as the statistical
factors do not depend upon the order, k, and once the leading growth is factored out, the
(subleading) large-order behaviour will be fully dictated by the large-order factors (2.154)—
implying that in some sense this is where all the non-trivial large-order growth is included. Now
equation (2.154) very sharply tells us that the further away two nodes are, the more exponentially
suppressed the corresponding large-order factor will be, due to the term (m −n)−k. One other
interesting feature is how forward and backward motions appear at large order. When walking
forward along the chain, m −n > 0, but when walking backwards m −n < 0 leading to an
oscillatory behaviour as (−1)k at large k.
Finally, note that the ratio of Gamma functions
in (2.154) may be easily expanded in powers of k−1. This precisely corresponds to expanding
the fractions inside the brackets in (2.152). In fact, rewriting the large-order relation for the
perturbative series in this light, we ﬁnd
F (0,0)
k
2πiAk
Γ(k) ≃SF(0→1)
 
F (1,0)
0
+ F (1,0)
1
A
k
+ F (1,0)
1
A + F (1,0)
2
A2
k2
+ · · ·
!
+
(2.156)
+2−k SF(0→2)
 
F (2,0)
0
+ F (2,0)
1
(2A)
k
+ F (2,0)
1
(2A) + F (2,0)
2
(2A)2
k2
+ · · ·
!
+ O(3−k).
The statistical factors are read directly from ﬁgure 11, as SF(0→1) = S1 and SF(0→2) = S2
1. The
agreement with (2.152) is then exact.
– 46 –
We may now go back to the discussion at the beginning of the present subsection, in particular
the two main questions which are still open. First, having introduced so many mathematical tools
to calculate discontinuities and such, how can we be absolutely sure that the structures we have
put forward precisely describe our problem? Second, all statistical factors, deﬁned using weights
for the steps in each path, they all depend on a set of a priori unknown coeﬃcients—the Stokes
coeﬃcients—and we still need to make sure that they may be determined (either via the partition
function as in the previous subsection, or else). As already suggested, one may now settle both
these issues by performing numerical checks of the previous asymptotic relations. Because such
formulae have their origin in the resurgent structure associated to the transseries we started oﬀ
from, then, if they hold, so will all that stands behind them hold. In order to understand what
types of numerical tests may be performed, let us consider the expression above, (2.156). Having
moved the leading growth-factor to the left-hand side, the right-hand side is now composed of a
series of sequences, each one more and more exponentially suppressed. Each of these sequences is
given by a number (the statistical factor) times the actual sequence itself, in powers of 1
k. At very
large order, both exponential and power suppressed contributions fade away, and the right-hand
side above approaches a constant value (which in here is SF(0→1)F (1,0)
0
). Can we test this?
In order to check (2.156), one ﬁrst needs data. Using the recursive equations listed in the
appendix, it is computationally straightforward to generate coeﬃcients for both perturbative and
one-instanton sectors, F (0,0)
k
and F (1,0)
k
, and we have done this for k ≤120. Let us begin with
the perturbative data. Plotting the left-hand side of (2.156), the larger the value k the closer
we expect that this sequence will approach the constant51 S1F (1,0)
0
. In turn, this should allow
us to determine, at least numerically, the value of the Stokes coeﬃcient S1. This is depicted in
ﬁgure 12, where the red curve shows the coeﬃcients of the left-hand side of (2.156) for growing
k, and the purple line shows the constant value they are converging towards.
The ﬁrst thing we notice is that this convergence is very slow! This brings us to our ﬁrst
parenthesis in this subsection, where we wish to digress a bit and discuss a simple numerical
method to accelerate convergence of sequences. The type of sequences we are interested in are
generically of the type appearing in (2.156), i.e., a leading constant term followed by a whole
series in powers of 1
k. A simple and powerful numerical method to accelerate convergence of
this sort of sequences is that of Richardson transforms (mentioned earlier; but see, e.g., [37]).
Richardson extrapolation starts with a k-sequence
S(k) ≃s0 + s1
k + s2
k2 + · · · ,
(2.157)
from where its Nth-Richardson transform, herein denoted by RTS(0, k, N), is a new k-sequence
which can be recursively deﬁned as52
RTS(0, k, 0) = S(k),
(2.159)
RTS(0, k, N) = RTS(0, k + 1, N −1) + k
N

RTS(0, k + 1, N −1) −RTS(0, k, N −1)

,
(2.160)
51Recall that even though F (1,0)
0
is unknown from the perspective of the diﬀerential equation (it belongs to the
initial conditions), we have set its value, via the partition function coeﬃcients, to be F (1,0)
0
= −
i
√
2.
52A closed form expression for the N th-Richardson transform is
RTS(0, k, N) =
N
X
n=0
(−1)n+N
(k + n)N
n! (N −n)! S(k + n).
(2.158)
– 47 –
Figure 12. Plot of the coeﬃcients of leading (left) and 1/k (right) behaviour of the perturbative sector,
F (0,0)
k
, weighted by the leading growth-factor. In red we plot the original sequences, while in green and
blue we plot Richardson transforms RT0(r, k, 1) and RT0(r, k, 5), respectively (r = 0 for the left plot and
r = 1 for the right plot). The purple lines show the constant values that these sequences are converging
to: for the case of the left plot iS1F (1,0)
0
= −
√
2; while for the case of the right plot iS1F (1,0)
1
A = 3
8
√
2
(both correct up to extremely small numerical errors). These plots also nicely illustrate the improved rate
of convergence of each initial sequence, the higher the Richardson transform which was subsequently used.
N ≥1.
Loosely speaking, the Richardson transforms cancel the subleading terms in the original sequence
S(k) up to order k−N. This results in a much better numerical convergence towards the ﬁrst term
of the original sequence (denoted by s0 above), the larger both k and N are. A couple of words
on notation. First, the apparently “silent” zero appearing in the deﬁnition above simply refers
to the fact that the Richardson transforms we have set up are zooming-in on the s0 coeﬃcient
of the original sequence. Second, we will be using Richardson extrapolation to check large-order
relations involving multi-instanton coeﬃcients, F (n,0)
k
.
It will thus prove convenient to make
explicit which series are we addressing, by using the notation RTn(0, k, N) to signal Richardson
transforms of the leading large-order of the n-instanton sector.
Let us now go back to the analysis of the perturbative sector, considering the case S(k) ≡
F (0,0)
k
2πiAk
Γ(k) , as in the left-hand side of (2.156). The left image in ﬁgure 12 depicts the ﬁrst and
ﬁfth Richardson transforms (RTs) of this sequence, closing-in on the constant SF(0→1)F (1,0)
0
=
S1F (1,0)
0
. It is rather clear how the more RTs one considers, the faster the rate of convergence
one observes. The best estimate we have produced for the value of this constant was upon taking
the 5-RT, at order k = 115. It so happens that in this case the value of the constant is also very
easy to pinpoint as SF(0→1)F (1,0)
0
= S1F (1,0)
0
= i
√
2. Comparison with RT0(0, 115, 5) yields an
extremely small error,
RT0(0, 115, 5) −i
√
2
i
√
2
≈1.211978 × 10−10.
(2.161)
Finally note that this value of S1F (1,0)
0
= i
√
2 precisely corresponds to a value for the Stokes
coeﬃcient of SF
1 = −2, which is in complete agreement with the predicted value (2.127).
This numerical check has conﬁrmed the ﬁrst (leading) term in the large-order expansion for
the perturbative sector (2.156). But we would further like to check the subsequent terms—for the
– 48 –
moment, at least at leading exponential order. This would verify that the exponentially-leading
large-order behaviour is indeed dictated by all the coeﬃcients of the one instanton sector, F (1,0)
h
,
as predicted by resurgence. Such checks follow in very similar fashion to the one above. In fact
the ﬁrst line of (2.156) is precisely of the form (2.157), and it is rather simple to check the value
of s1 in this latter sequence. All one has to do is to repeat the procedure above, this time applied
to the (trivially) modiﬁed sequence
S1(k) ≡(S(k) −s0) k ≃s1 + s2
k + s3
k2 + · · · .
(2.162)
The RT is deﬁned in a completely similar way. More generally, we can recursively check every
coeﬃcient in the sequence (2.157) simply by deﬁning
Sr(k) ≡(Sr−1(k) −sr−1) k ≃sr + sr+1
k
+ sr+2
k2
+ · · · ,
r ≥1,
(2.163)
and the corresponding RTs
RTS(r, k, 0) = Sr(k),
(2.164)
RTS(r, k, N) = RTS(r, k + 1, N −1) + k
N

RTS(r, k + 1, N −1) −RTS(r, k, N −1)

,
(2.165)
N ≥1.
One may now proceed in the exact same way as above, checking each coeﬃcient in (2.156).
The right image in ﬁgure 12 is checking the coeﬃcient r = 1, where we have obtained a con-
vergence towards the expected value of s1 ≡SF(0→1)F (1,0)
1
A = −3i
8
√
2, with extremely small
error
RT0(1, 115, 5) −s1
s1
≈−3.142630 × 10−9.
(2.166)
Checking the subsequent coeﬃcients may be easily done in the very same way, albeit sometimes
one does need to use a higher RT to keep good accuracy. For instance, at six-loops the convergence
towards s5 = −6767133i
131072
√
2 (do recall we are starting with the sequence S(k) ≡F (0,0)
k
2πiAk
Γ(k) ) again
yields an extremely small error
RT0(5, 110, 8) −s5
s5
≈1.818376 × 10−8.
(2.167)
One word of caution on the nature of these numerical tests should still be said. As per deﬁnition,
the coeﬃcients in the sequence S(k) from (2.156) grow factorially—this is simply due to the
appearance of the one-instanton series, F (1,0)
h
. As such, this can lead to large numerical errors
when checking higher multi-loop coeﬃcients, unless one is careful from scratch in implementing
an elevated numerical accuracy in the calculations.
Proceeding along these lines, one eventually arrives at a stage where one has very strong
checks on the validity of the ﬁrst line in (2.156), and thus the fact that it was correctly predicted by
the resurgent structure of the transseries we started oﬀwith. This check corresponds to verifying
the correctness of the term SF(0→1) χ(0→1) in (2.155), which is the exponentially leading motion
in the large-order relations of the perturbative sector. But one may likewise naturally wonder if
it is possible to check all other motions, even if exponentially suppressed? In other words, may
one also check, say, the (exponentially suppressed) second line in (2.156)? The ﬁrst thing to
notice is that in order to probe the 2−k behaviour, we ﬁrst need to subtract out of the original
– 49 –
series all contribution coming from the SF(0→1) χ(0→1) motion, i.e., to subtract out the ﬁrst line
in (2.156). But this line corresponds to an asymptotic expansion on its own (more generically,
do recall (2.154)), and in order to subtract out something which is actually meaningful one ﬁrst
needs to re-sum this asymptotic series into some number.
This brings us to our second parenthesis in this subsection, where we wish to digress a bit
and discuss resummations of asymptotic series. The most straightforward method to re-sum
asymptotic series is that of optimal truncation, where the series is cut-oﬀessentially at the point
where its coeﬃcients start growing. While this method may sometimes yield reasonable accuracy,
for the purposes of this review it does not reach the required accuracy for our tests, and we will
not dwell on it any further53. A more intricate resummation method, which in fact reaches the
accuracy we are looking for, is the method of Borel–Pad´e approximants. As already discussed in
an earlier subsection, given an asymptotic series S(k), with zero radius of convergence, its Borel
transform
B[S](t) =
+∞
X
m=0
sm
Γ(m + 1) tm
(2.168)
will instead have a (ﬁnite) non-zero radius of convergence. Of course as long as there are no
closed-form expressions for all the coeﬃcients sm, one cannot precisely pinpoint the above analytic
function. However, using the recursion relations for, e.g., the free energy coeﬃcients listed in the
appendix, we have computationally calculated them in our example up to 2N = 120. If we make
sole use of these resulting coeﬃcients, what we have managed to compute is
B[S](t) ≈
2N
X
m=0
sm
Γ(m + 1) tm.
(2.169)
Now instead of immediately “inverting” this result via Borel resummation (2.4) (which at this
point would only allow us to recover these ﬁrst 2N terms of the asymptotic expansion S(k)),
we shall ﬁrst approximate the above truncated Borel transform by an order-N diagonal Pad´e
approximant, as in:
BPN[S](t) =
PN
ℓ=0 an tn
PN
ℓ=0 bn tn ,
(2.170)
where the coeﬃcients an, bn are chosen to match the ones in the expansion of the Borel transform
in a small-t expansion. The main reason for choosing this rational function instead of the expan-
sion (2.169) is that, while for small t they are basically the same, for large t the rational function
converges to a constant and is much better behaved54. Moreover, the poles of this rational func-
tion will also prove to be very good approximations (upon “condensation”) to the branch-cuts of
the Borel transform. It is then to the rational function (2.170) which we apply Borel resumation,
along the positive real axis (as the original variable k is the order of the coeﬃcients, and is thus
positive),
S0BPN[S](k) =
Z +∞
0
dt BPN[S]
 t
k

e−t.
(2.171)
53The reader who might be interested to see this in an example may take a look at the study of Painlev´e I
solutions in [16].
In this reference and within that example it was shown how the accuracy of the optimal
truncation method was exactly of the same order as the ﬁrst exponentially-suppressed term, and would thus be
blind to the full large-order structure of the k-sequences associated to any exponentially suppressed contributions.
54When performing Borel resummation (2.4), we need to integrate over the range of both t small and large!
– 50 –
Figure 13.
The image on the left, plots the leading behaviour of the coeﬃcients 2k δReF (0,0)
2,k
≡
−2k SF(0→1) × SReBP60[χ(0→1)](k).
In red we plot the original sequence, while in blue we plot its
RT0,2(0, k, 5) Richardson transform.
The purple line shows the constant value that this sequence is
converging towards, S2
1F (2,0)
0
= 1. The image on the right, plots the leading behaviour of the coeﬃcients
3k δImF (0,0)
2,k
≡Im

F (0,0)
k
2πi(3A)k
Γ(k)

−3k SF(0→1) × SImBP60[χ(0→1)](k), in red, and their ﬁrst Richardson
transform, in green. It is very clear how this sequence is converging towards a constant value of order
∼O(1), which immediately validates the expected 3−k decay.
As should be familiar by now, this integration can only be performed when there are no poles of
BPN[S](t) along the positive real axis of the Borel t-plane. However, this is very many times the
case, and in such situations one needs to shift the integration contour oﬀthe real axis, say by
performing a lateral Borel resummation, e.g., S0−BPN[S](k). Imaginary contributions may then
appear, and one has to be careful handling them as we shall further discuss below.
Let us now go back to our ongoing analysis of the perturbative large-order growth, and use
the method described above to check exponentially-suppressed contributions to its asymptotics.
If we start by assuming that there will be no poles upon the real axis, and that the Laplace-
type integral (2.171) can thus be evaluated without any shift in the integration contour, then the
procedure should be rather clear. Applying the Borel–Pad´e (BP) resummation to the asymptotic
series χ(0→1)(k), we expect to obtain a resulting meaningful quantity which may be subtracted
out of the original perturbative sequence F (0,0)
k
2πiAk
Γ(k) . Looking back at (2.156), one writes55
F (0,0)
k
2πiAk
Γ(k) −SF(0→1) × S0BPN[χ(0→1)](k) ≃
(2.172)
≃2−k SF(0→2)
 
F (2,0)
0
+ F (2,0)
1
(2A)
k
+ F (2,0)
1
(2A) + F (2,0)
2
(2A)2
k2
+ · · ·
!
+ O(3−k),
and the analysis would now proceed akin to what we did earlier.
But, as we said, in many
situations, including the case we are now addressing, the BP approximant to χ(0→1) will indeed
have poles along the positive real axis. We shall deal with them by simply performing a lateral
resummation, S0−BPN[χ(0→1)](k), which integrates right below the real line.
This will then
produce a result with both real and imaginary components. As it turns out, the real contribution
will be similar to above, and can be compared to the exponential order 2−k of the large-order
55Recall that SF(0→2) = S2
1.
– 51 –
behaviour of the perturbative series, just as in (2.172). But the imaginary contribution, on the
other hand, cancels with the perturbative coeﬃcients up to order 3−k and is thus irrelevant at
the order we are interested in (see also [16]). Let us make this explicit. Writing
S0−BPN[χ(0→1)](k) = SReBPN[χ(0→1)](k) + i SImBPN[χ(0→1)](k),
(2.173)
then, splitting imaginary (ﬁrst line) and real (second and third lines) components, what we ﬁnd
is
F (0,0)
k
2πAk
Γ(k) −SF(0→1) × SImBPN[χ(0→1)](k) ≃O(3−k),
(2.174)
−SF(0→1) × SReBPN[χ(0→1)](k) ≃
(2.175)
≃2−k SF(0→2)
 
F (2,0)
0
+ F (2,0)
1
(2A)
k
+ F (2,0)
1
(2A) + F (2,0)
2
(2A)2
k2
+ · · ·
!
+ O(3−k).
That this is indeed the resulting behaviour can be tested numerically, and is illustrated in ﬁgure 13
for a BP of N = 60. On its left image, we plot the convergence of the real part of the coeﬃcients
(do note that they are already properly weighted by the exponential term 2k)
2k δReF (0,0)
2,k
≡−2k SF(0→1) × SReBPN[χ(0→1)](k)
(2.176)
towards the leading term within the two-instanton contribution, SF(0→2)F (2,0)
0
= S2
1F (2,0)
0
= 1,
which is achieved with great precision. Let us use the notation RTn,ℓ(0, k, N) to denote the Nth-
RT associated to the ℓ−k exponentially-suppressed behaviour of the large-order relation obeyed
by the n-instanton coeﬃcients F (n,0)
k
, when zooming-in on the leading contribution, s0, and as
obtained via the resummation procedure described above (thus RTn(0, k, N) deﬁned previously is
just RTn,1(0, k, N) in the new notation). Then, in the present case, we ﬁnd that the convergence
error is once again extremely small,
RT0,2(0, 95, 5) −1
1
≈3.40814 × 10−8.
(2.177)
On the right image of ﬁgure 13, we plot the imaginary part (again, already properly weighted by
the corresponding exponential term 3k)
3k δImF (0,0)
2,k
≡F (0,0)
k
2π (3A)k
Γ(k)
−3k SF(0→1) × SImBPN[χ(0→1)](k).
(2.178)
The plot clearly shows that indeed the imaginary part of this resummation is of order 3−k, and
will mix with the next exponentially-suppressed order in the large-order relations.
The procedure above can of course keep being applied to study more and more exponentially-
suppressed contributions to the perturbative asymptotics, in a completely straightforward fash-
ion. Nonetheless, due to the aforementioned mixing of real and imaginary contributions arising
upon BP resummation, let us still schematically work out the next step, illustrating how to
re-sum the order 2−k contributions to the large-order behaviour of the perturbative sequence
F (0,0)
k
in (2.156). As expected, one may once again verify that the BP of χ(0→2) will have poles
upon the positive real axis, and we need to perform a lateral resummation. We shall do this
– 52 –
Figure 14. Plot of the large-order behaviour of the coeﬃcients 3k δImF (0,0)
3,k . The original sequence is
shown in red, while in blue we plot its RT0,3(0, k, 5) Richardson transform. The purple line shows the
constant value this sequence is converging towards, −iS3
1F (3,0)
0
= −2
√
2
3 .
consistently with the previous choice of resummation direction, and will thus re-sum below the
poles obtaining both a real and an imaginary contribution, as in
S0−BPN[χ(0→2)](k) = SReBPN[χ(0→2)](k) + i SImBPN[χ(0→2)](k).
(2.179)
The real and imaginary parts of the resummed result are deﬁned as above,
δReF (0,0)
3,k
+ i δImF (0,0)
3,k
≡F (0,0)
k
2πiAk
Γ(k) −SF(0→1) SReBPN[χ(0→1)](k) −
−iSF(0→1) SImBPN[χ(0→1)](k) −SF(0→2) SReBPN[χ(0→2)](k) −iSF(0→2) SImBPN[χ(0→2)](k) =
= F (0,0)
k
2πiAk
Γ(k) + 2 SReBPN[χ(0→1)](k) + 2i SImBPN[χ(0→1)](k) −
−(−2)2 SReBPN[χ(0→2)](k) −(−2)2i SImBPN[χ(0→2)](k).
(2.180)
It turns out that this time around it will be the imaginary part, which was earlier of order 3−k,
which will yield the leading behaviour at this order; while the real part will now be of order 4−k
and only contribute at next order, i.e.,
iδImF (0,0)
3,k
≃3−k SF(0→3)

F (3,0)
0
+ · · ·

+ O(4−k),
(2.181)
δReF (0,0)
3,k
≃O(4−k).
(2.182)
Herein, the coeﬃcients iδImF (0,0)
3,k
are expected to converge, at leading order in 1/k, towards
SF(0→3)F (3,0)
0
= −2
√
2i
3 . This is tested in ﬁgure 14 for a BP of N = 60, with the usual extremely
small error,
RT0,3(0, 95, 5) −

−2
√
2i
3


−2
√
2i
3

≈9.017 × 10−7.
(2.183)
– 53 –
Figure 15. Plot of the large-order behaviour of the coeﬃcients δF (1,0)
k
. The original sequence is shown
in red, while in blue we plot its RT1(0, k, 5) Richardson transform. The purple line shows the constant
value towards which this sequence is converging, eS−1 F (0,1)
0
= 1.
Having thoroughly tested the resurgent structure of the perturbative sector, let us now turn
to the analysis of the large-order behaviour of higher (multi) instanton sectors. In particular, we
shall next focus upon the one and two-instanton sectors. Starting with the asymptotic expansion
around the one-instanton sector, Φ(1,0), we proceed in complete analogy with what was done
for the perturbative sector. Using both Stokes discontinuities56 (2.102) and (2.103) alongside
Cauchy’s theorem (2.150), one immediately obtains the large-order relation57
F (1,0)
k
2πiAk
Γ(k) ≃2S1

F (2,0)
0
+
A
k −1 F (2,0)
1
+
A2
(k −1)(k −2) F (2,0)
2
+ · · ·

+
eS−1
(−1)k F (0,1)
0
+
+2−k 3S2
1

F (3,0)
0
+
2A
k −1 F (3,0)
1
+
(2A)2
(k −1)(k −2) F (3,0)
2
+ · · ·

+ O(3−k).
(2.185)
The main novelty as compared back to (2.152) is the appearance of “sideways” resurgence, via
the Stokes constant eS−1, which we analyze in the following. In any case, the whole procedure
is very similar to what we did before. We ﬁrst divide this large-order relation into its leading
asymptotics and the exponentially-suppressed contributions at order 2−k and smaller. Then, we
plot the leading 1/k coeﬃcients, and their respective RTs, to numerically determine the Stokes
constant eS−1. This is shown in ﬁgure 15, where the coeﬃcients
δF (1,0)
k
≡(−1)k

F (1,0)
k
2πiAk
Γ(k) −2S1 F (2,0)
0

(2.186)
56Once again, Stokes coeﬃcients and Borel residues are trivially related, via (2.69).
57For completeness, let us also include the respective closed-form expression, valid for k > h,
F (1,0)
k
≃
+∞
X
n=1
Γ(k)
(nA)k (n + 1) Sn
1
2πi
+∞
X
h=0
Γ(k −h)
Γ(k)
F (n+1,0)
h
(nA)h + Γ(k)
(−A)k
eS−1
2πi F (0,1)
0
.
(2.184)
– 54 –
Figure 16. Plot of the large-order behaviour of the two-instanton coeﬃcients −i δF (2,0)
k
≡F (2,0)
k
2πAk
Γ(k) .
As usual the original sequence is shown in red, while in blue we plot the Richardson transforms for each
branch, k even or odd, RT2,even/odd(0, k, 5). The purple lines show the constant values towards which each
of these sequences is converging to, depending on parity, which is either 0 or −
√
2.
are plotted, alongside their ﬁfth RT. From (2.185) above, these coeﬃcients are predicted to
converge to eS−1 F (0,1)
0
= 1 (where we use the predicted value for the Stokes constant eS−1 = 1).
The ﬁgure very clearly shows how this is indeed the case, with the usual extremely small error
RT1(0, 95, 5) −1
1
≈8.870 × 10−10.
(2.187)
The procedure is entirely analogous to what we did earlier for the perturbative sector (only the
resurgent structure of the large-order relations changes), and one could thus proceed into per-
forming BP resummations of the leading behaviour and eventually test exponentially-suppressed
predictions in the exact same fashion. We leave such tests as an exercise for the reader.
The one ﬁnal test we still wish to discuss in here deals with the large-order behaviour of
the two-instanton sector. Using the Stokes discontinuities (2.102) and (2.104), the large-order
relation of this sector is:
F (2,0)
k
2πiAk
Γ(k) ≃3S1

F (3,0)
0
+
A
k −1 F (3,0)
1
+
A2
(k −1)(k −2) F (3,0)
2
+ · · ·

+
+
1
(−1)k S−1
 
F (1,0)
0
+ (−A)
k −1 F (1,0)
1
+
(−A)2
(k −1)(k −2) F (1,0)
2
+ · · ·
!
+
+ 1
2k 6S2
1
 
F (4,0)
0
+ (2A)
k −1 F (4,0)
1
+
(2A)2
(k −1)(k −2) F (4,0)
2
+ · · ·
!
+
+
1
(−2)k

eS−2 + 1
2
eS−1S−1

F (0,1)
0
+ O(3−k),
(2.188)
– 55 –
or, equivalently but with slightly simpler combinatorial factors, with Borel residues:
F (2,0)
k
2πiAk
Γ(k) ≃−S2→3

F (3,0)
0
+
A
k −1 F (3,0)
1
+
A2
(k −1)(k −2) F (3,0)
2
+ · · ·

−
−
1
(−1)k S2→1
 
F (1,0)
0
+ (−A)
k −1 F (1,0)
1
+
(−A)2
(k −1)(k −2) F (1,0)
2
+ · · ·
!
−
−1
2k S2→4
 
F (4,0)
0
+ (2A)
k −1 F (4,0)
1
+
(2A)2
(k −1)(k −2) F (4,0)
2
+ · · ·
!
−
−
1
(−2)k eS2→0 F (0,1)
0
+ O(3−k).
(2.189)
This two-instanton sector is particularly interesting as it is the ﬁrst large-order relation which
displays all types of resurgence in this problem; “forward”, via S+, ”backward”, via S−, and
“sideway”, via eS−. Much of the analysis of this relation now follows the same steps as before.
For example, one may ﬁrstly check the leading large-order behaviour in the same manner as we
did earlier with RTs. Then one can also re-sum the exponentially leading sectors, associated to
the motions χ(2→3) and χ(2→1), in order to study the exponentially suppressed 2−k contribution
and, in this way, check the value of the Stokes constant eS−2. Let us ﬁrst say a few words about
the leading large-order behaviour. From the expression above a novelty readily emerges, as this
leading behaviour will now depend upon the parity of k. In fact, one has at leading order in 1/k
F (2,0)
k
2πiAk
Γ(k) ≈3S1 F (3,0)
0
+ (−1)k S−1 F (1,0)
0
+ O(1/k).
(2.190)
Making use of F (3,0)
0
=
i
6
√
2, it then follows that when k is odd the sequence above converges
towards 3S1 F (3,0)
0
−S−1 F (1,0)
0
= −i
√
2; while when k is even the sequence converges towards
3S1 F (3,0)
0
+ S−1 F (1,0)
0
= 0 instead. It should be rather evident that one may actually perform
convergence acceleration for either k even or odd, separately, by simple application of RTs on
these sub-sequences. This is illustrated in ﬁgure 16, where we can perfectly see the convergence
towards each of the above values separately. The error associated with the convergence is ex-
tremely small, as before; it is about 10−9. Moving onwards, resumming the sectors χ(2→3) and
χ(2→1) and subtracting them from the original two-instanton sequence will then allow us to di-
rectly access the 2−k behaviour of the large-order relations. In particular, this exercise (which
we leave for the reader) directly conﬁrms that eS−2 = 0 as expected. Of course we could keep on
analyzing higher and higher sectors, and given enough time and patience numerically check all
the predicted Stokes constants alongside the transseries resurgent structure.
After all this, we may ﬁnally conclude that all these tests allowed us to very precisely verify
the structure of the resurgent transseries we had put forward earlier, as a solution to the quartic
free energy. In general, in harder problems (and without a linear “companion-problem” to help
us bypass some of the nonlinear diﬃculties), the procedure develops in the opposite direction,
or as a mix in-between. One puts forward a reasonable ansatz for a transseries solution, then
checks it via large-order relations as above. Some aspects may be validated, others not—and
require for extra structure to be added to the transseries ansatz. So one does, and repeats the
diﬀerent analyses and checks. Iteratively, one eventually constructs the full resurgent transseries
solution to the problem at hand (also sometimes involving numerical determination of many
– 56 –
Stokes constants). Recent examples where such procedure was applied include, e.g., the cases of
the ﬁrst Painlev´e equations relating to 2d (super) gravity and addressed in [180, 176, 181, 130,
16, 210, 17]. Again, we have here chosen such a simple example as the quartic integral in order
to introduce and develop resurgence and transseries in a “friendly environment”, for pedagogical
purposes and the ease of the ﬁrst-time reader. Let us say that one issue we have not covered
concerns transseries resummation, i.e., how to use the transseries to obtain nonperturbative
results (numbers!) to whatever problem at hand. Such a discussion—alongside an analysis of
strong-coupling expansions (as opposed to the present weak-coupling asymptotic expansions)—is
brieﬂy addressed in appendix C. We have nonetheless decided not to include this topic in the
main part of this review (where we chose to focus more on asymptotics), and rather refer the
interested reader to the general theory of median resummation as described in, e.g., [15], and to
the (numerical) examples of, e.g., [176, 135, 80, 12, 79, 66, 64], which very nicely illustrate the
procedure of resummation and Stokes phenomena within the contexts of string theory and the
large N approximation.
