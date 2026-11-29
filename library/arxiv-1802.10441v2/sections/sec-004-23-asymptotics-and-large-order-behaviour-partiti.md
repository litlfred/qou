---
doc_id: arxiv-1802.10441v2
doc_title: "A Primer on Resurgent Transseries and Their Asymptotics"
section_id: sec-004-23-asymptotics-and-large-order-behaviour-partiti
section_title: "Asymptotics and Large-Order Behaviour: Partition Function"
section_number: 2.3
pages: 18-21
source_pdf: 1802.10441v2.pdf
source_sha256: 09567e3c413cfb2c
toc_source: outline
doc_brief: "A Primer on Resurgent Transseries and Their Asymptotics — The computation of observables in general interacting theories, be them quantum mechanical, ﬁeld, gauge or string theories, is a non-trivial"
---
Asymptotics and Large-Order Behaviour: Partition Function
As we already made clear in the introduction, one very important physical outcome of resurgence
is the capability it gives us to completely understand the asymptotics of some given perturbative
16One way to obtain this result is via a strong-coupling analysis, as in appendix C.
– 17 –
S0
S0
S0
S0
SΠ
SΠ
SΠ
SΠ
5
5
50
50
400
400
400
400
50
50
5
5
0.384
0.390
0.397
0.405
0.419
0.411
0.411
0.384
0.390
0.397
0.405
0.419
Figure 4. The monodromy of the transseries solution to the quartic integral. We start at arg x = 0−
with Z(0.21 eiθ, 1, 0), and rotate θ four times around the origin according to (2.39). This four-fold rotation
is abstractly represented in the upper plot, where the diﬀerent colors/types are signaling diﬀerent regions
(on the Borel plane) in-between Stokes transitions. For instance, at 2πn, the Stokes transition (2.37) takes
place, while at π+2πn it is (2.38) instead (n = 0, 1, 2, 3). In this way, each color/type occurs in an interval
of length π and the complete sequence yields the full 8π rotation as shown. As we represent this four-fold
rotation back into the x-plane (illustrated in the lower plots, with matching colors/types as in the upper
plot), it is clear how the transseries trajectory closes upon itself, fulﬁlling the predicted monodromy and
showing how indeed the transseries encodes the full nonperturbative solution. The axes in the lower plots
correspond to real and imaginary parts of the partition function. A word on numerics: we have resummed
the asymptotic series with Pad´e approximants, and chosen relatively small |x| for improved accuracy.
This, however, results in the diﬀerent scales appearing in the lower plots due to the exponential factor.
The central ﬁgure is plotted with a logarithmic scale and also gives an (almost complete) overview of the
trajectory. The exponential factor makes it hard to understand what happens closer to the origin and,
hence, the lateral images zoom-in onto the small “loops” which are already visible in the central plot.
– 18 –
θ
θ+
θ-
Figure 5. The left Borel resummation Sθ+ crosses the singular Stokes line along θ, to yield the right
Borel resummation Sθ−alongside the Stokes discontinuity Discθ. This discontinuity has a geometrical
representation as sum over the (red) Hankel contours associated to each (multi-instanton) singularity.
expansion. Let us go back to (2.5),
Sθ+ = Sθ−◦Sθ,
(2.45)
which quantiﬁes how diﬀerent asymptotic expansions hold, on diﬀerent sides of a Stokes line,
for the same function. This implies that there is a discontinuity of the asymptotic expansions17,
Discθ, which must relate to the Stokes automorphism as
Discθ = 1 −Sθ,
(2.46)
so that Sθ+ −Sθ−= −Sθ−◦Discθ (see ﬁgure 5 for a sketch of this discontinuity).
Now given a function F(x), with a discontinuity along some ray starting from the origin on
the complex plane along the direction θ, Cauchy’s theorem translates to
F(x) = −1
2πi
Z eiθ∞
0
dw DiscθF(w)
w −x
,
(2.47)
at least if there is no contribution around inﬁnity—which is usually the case in the large-order
context; e.g., [38, 39, 67, 238]. If we apply this relation to the perturbative asymptotic expansion
for Φ0(x), given in (2.17), which will in fact have a discontinuity along θ = 0 due to the non-
triviality of the Stokes automorphism in (2.35), it ﬁrst follows18
+∞
X
n=0
Z(0)
n
xn ≃−1
2πi
Z +∞
0
dw
2
w −x e−3
2w
+∞
X
k=0
Z(1)
k
wk.
(2.48)
17So that the nature of this discontinuity is completely clear, let us repeat what we wrote earlier concerning
Stokes phenomenon: in an asymptotic approximation, diﬀerent asymptotic formulae hold, on diﬀerent sectors, for
the same analytic function. In this way, it is this discontinuity which then relates them to each other.
18Using asymptotic series on both sides of the equality, and changing summation and integration signs, the
resulting expression only holds formally and thus the “asymptotic equality” sign meaning it holds at large order.
– 19 –
This immediately implies19
Z(0)
n
≃−2
2πi
Γ (n)
An
+∞
X
k=0
Γ (n −k)
Γ (n)
Z(1)
k Ak.
(2.49)
One may regard this expression as a large-order relation (see ﬁgure 6),
Z(0)
n
≃−2
2πi
(n −1)!
An
 
Z(1)
0
+ Z(1)
1 A
n −1 +
Z(1)
2 A2
(n −1) (n −2) + · · ·
!
;
(2.50)
or else make use of the exact coeﬃcients Z(1)
k , given in (2.18), to reobtain (without surprise) the
exact coeﬃcients (2.17). Indeed, replacing (2.18) in the above expression,
Z(0)
n
≃
1
√
2π
2
3
n n−1
X
k=0
(−1)k (4k)! (n −k −1)!
26k (2k)! k!
Z(0)
0 ,
(2.51)
and recalling that it only holds as a large-order expression, i.e., in a regime where n ≫k and
where subsequently one has
lim
n→+∞
26n (2n)! n!
(4n)!
(n −k −1)! =
√
2π δk0,
(2.52)
one then directly recovers (2.17). Naturally, an exactly analogue procedure goes through when
analyzing the large-order behaviour of the instanton asymptotic expansion (2.18) instead.
