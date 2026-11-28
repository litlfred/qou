---
doc_id: arxiv-1802.10441v2
doc_title: "A Primer on Resurgent Transseries and Their Asymptotics"
section_id: sec-017-66-asymptotics-and-large-order-behaviour-free-en
section_title: "Asymptotics and Large-Order Behaviour: Free Energy"
section_number: 6.6
pages: 129-137
source_pdf: 1802.10441v2.pdf
source_sha256: 09567e3c413cfb2c
toc_source: outline
doc_brief: "A Primer on Resurgent Transseries and Their Asymptotics — The computation of observables in general interacting theories, be them quantum mechanical, ﬁeld, gauge or string theories, is a non-trivial"
---
Asymptotics and Large-Order Behaviour: Free Energy
Having arrived at this point, it is immediate to acknowledge our construction of a transseries
solution for the elliptic-potential free energy, as well as the computation of its complete set of
Stokes data. This means we can access (at least in principle, and recursively) all the free-energy
(multi) instanton nonperturbative sectors, as well as explicitly write down the associated Stokes
discontinuities for all these sectors. However, some assumptions were made along the way, and
short of a rigorous proof that we have achieved the correct and complete solution, the next-
best thing to do (and in complete analogy with the procedure of section 2; in particular of
subsection 2.6) is to test our constructions via resurgent large-order (numerical) analyses.
These upcoming tests (which will completely vindicate our constructions and calculations),
will follow very closely what was done in subsection 2.6 for the quartic free-energy, and to where
we refer the reader if in need of a reminder on numerical methods and techniques. Without
further ado, ﬁrst note that—similarly to the case of the quartic potential—also in the current
example the constant part of the transseries (6.73), F (0,0)
0
+ σ0 eΦ(0,0), is an integration constant
which does not get ﬁxed by the recursion relations (and does not change the numerical analyses
performed below). Of course it is ﬁxed by a choice of initial conditions, corresponding to some
particular solution of the ODE (6.68). It may also be ﬁxed upon comparison of free-energy against
partition-function; i.e., taking (6.103) and (6.105) into account it is natural to set F (0,0)
0
= 0 and
– 128 –
eΦ(0,0) = 1. But this is not all: as (6.68) is a third-order ODE, there will still be two other
coeﬃcients which need to be ﬁxed from initial conditions, namely, F (1,0)
0
and F (0,1)
0
. Comparing
again with the partition function, this time via (6.104), we easily ﬁnd121
F (1,0)
0
= Z(1)
0
Z(0)
0
= i
√
1 −m,
F (0,1)
0
= Z(2)
0
Z(0)
0
= i√m.
(6.129)
We shall use these values in the numerical analyses addressed below.
Let us begin by discussing the general large-order pattern we ﬁnd, and how it may be
succinctly written-down based upon “statistical mechanical” rules (this is essentially the higher-
dimensional analogue of (2.154) and (2.155)).
The generalization of (2.154), the large-order
factor for a path on the alien lattice connecting the nodes Φn and Φm, is straightforward122
χ(n→m)(k) ≡
+∞
X
h=0
Γ(k −h)
Γ(k)
F (m)
h
((m −n) · A)h .
(6.130)
In here, we are assuming that the starting node can be any node except the non-asymptotic
sector eΦ(0,0). The end node, on the other hand, can be any node except the perturbative sector
Φ(0,0). As both these sectors have m = (0, 0), let us distinguish them by introducing the notation
m = e0 for the sector Φe0 ≡eΦ(0,0), while m = 0 naturally remains attached to Φ(0,0) (recall123
(6.73)). In this way, the starting node will have n ≥0, while the end node will obey either
m ≡(m1, m2) > 0 (i.e., mi ≥0 and m̸ = (0, 0)) or m = e0.
Finally, recall that e0 is not
asymptotic: we have only one non-zero coeﬃcient F (e0)
0
= 1 (all others vanish; F (e0)
h>0 = 0). Having
all this in mind, a straightforward re-run of the analysis in subsection 2.6 allows us to write down
generic large-order relations for the “two-and-a-half” transseries of the elliptic potential, purely
in terms of motions and data on the alien lattice:
121Recall from subsection 6.2 that Z(0)
0
= 1, Z(1)
0 (m) = i√1 −m, and Z(2)
0 (m) = i√m.
122Up to the “multi-instanton-number factorization” which is now no longer possible.
123If one were to use the notation of a full three-parameter transseries, as in (6.71), one should really have
m = (0, 0, 0) ≡0 and m = (1, 0, 0) ≡e0; and with all other sectors labeled by m = (0, m1, m2).
– 129 –
'
&
$
%
Large-order relations: The large-order (large k) behaviour of the coeﬃcients
F (n)
k
, associated to the node Φn, is given by a sum over all paths, linking to nodes
Φm with m > 0, in addition to a sum over paths to the extra “orthogonal” node in
the lattice, eΦ(0,0) (when m = 0).
Each term in this sum (Φn →Φm) can be decomposed into three factors:
• Leading growth-factor:
Γ(k)
2πi ((m −n) · A)k .
• Large-order factor (6.130), dictated by beginning and end nodes:
χ(n→m)(k).
• Statistical factor, sum over all the allowed paths P(n →m) linking the nodes
as in ﬁgure 26:
SF(n→m) ≡
X
P(n→m)
CF(P) w(P).
Spelled out in writing, the result is:
F (n)
k
≃
Γ(k)
2πi ((m −n) · A)k
X
m̸=n
SF(n→m) χ(n→m)(k).
(6.131)
Further proceeding along the lines of subsection 2.6, let us next address the (resurgent)
large-order behaviour of the perturbative sector, Φ(0,0). The analogue of (2.152) will now be
F (0,0)
k
≃S(1)
e1
2πi
Γ(k)
Ak
1

F (1,0)
0
+
A1
k −1 F (1,0)
1
+
A2
1
(k −1)(k −2) F (1,0)
2
+ · · ·

+
(6.132)
+

S(1)
e1
2
2πi
Γ(k)
(2A1)k
 
F (2,0)
0
+ 2A1
k −1 F (2,0)
1
+
(2A1)2
(k −1)(k −2) F (2,0)
2
+ · · ·
!
+ · · ·
+S(2)
e2
2πi
Γ(k)
Ak
2

F (0,1)
0
+
A2
k −1 F (0,1)
1
+
A2
2
(k −1)(k −2) F (0,1)
2
+ · · ·

+
+

S(2)
e2
2
2πi
Γ(k)
(2A2)k
 
F (0,2)
0
+ 2A2
k −1 F (0,2)
1
+
(2A2)2
(k −1)(k −2) F (0,2)
2
+ · · ·
!
+ · · · ,
where the two instanton actions A1 and A2 = −|A2| both come into play at large order, albeit
generically with distinct weights (a novelty as compared to the quartic potential). In particular,
these relative contributions get exponentially-suppressed as (A1/|A2|)k when A1 < |A2|, and
(|A2|/A1)k when A1 > |A2|; and such that the sector with smallest action is always the dominant
one. We shall see how to “disentangle” them in the following. One similarity with the quartic
potential is that contributions to the large-order growth of the perturbative series are exclusively
– 130 –
associated to forward motions (either along e1, Φ(0,0) →Φ(1,0) →Φ(2,0) →Φ(3,0) · · · , or along e2,
Φ(0,0) →Φ(0,1) →Φ(0,2) →Φ(0,3) · · · ). However, since A2 < 0, the motion along the e2-direction
now yields oscillatory contributions to the large-order behaviour, since Ak
2 = (−1)k|A2|k.
Let us next illustrate how one can decode nonperturbative information (say, the one-instanton
sector Φ(1,0)) solely out of the above large-order behaviour of the perturbative coeﬃcients. As
usual, we set the non-resonant value of m = π/8. For this choice of m, A1 < |A2| and the
dominant contribution to the large-order growth of the perturbative sector thus comes from the
Φ(1,0) nonperturbative sector, i.e., the ﬁrst line of equation (6.132). At leading (exponential)
order we have
F (0,0)
k
2πiAk
1
Γ(k) ≃S(1)
e1
 
F (1,0)
0
+ F (1,0)
1
A1
k
+ F (1,0)
1
A1 + F (1,0)
2
A2
1
k2
+ · · ·
!
+ O(2−k) (6.133)
≡
+∞
X
r=0
sr
kr + O(2−k),
(6.134)
where the coeﬃcients {sr} in the second line are simply deﬁned to match the expansion of the ﬁrst
line. If we plot the left-hand side of (6.133), it should asymptote to s0 ≡S(1)
e1 F (1,0)
0
= 2i√1 −m.
Figure 27 (left) shows how this is indeed the case, albeit rather slowly. In order to increase the
rate of convergence, let us use Richardson extrapolation akin to what was done in subsection 2.6
(recall that the Richardson transform eﬀectively removes the subleading 1/k corrections that
appear on the right-hand side of (6.133), leading to much faster convergence). As such, in the left
image of ﬁgure 27 we have plotted the left-hand side of (6.133) (multiplied by i) in red, whereas
in blue we have plotted its corresponding ﬁfth Richardson transform (5-RT) RT(0,0)(0, k, 5). The
solid purple line shows the constant value s0 to which this Richardson transform is converging
to. Note that if at this stage we did not know the value of the Stokes coeﬃcient S(1)
e1 , but only of
F (1,0)
0
, then this large-order result would allow us to further determine124 S(1)
e1 = 2. Comparing
the exact value of s0 with the value of the Richardson transform RT(0,0)(0, 100, 5), one ﬁnds the
usual, remarkably small relative errors
RT(0,0)(0, 100, 5) −is0
is0
≈2.7372 × 10−10.
(6.135)
Having computed the value of F (1,0)
0
from the partition function, large order then allowed
us to determine (or, more precisely, to check) the value of the Stokes coeﬃcient S(1)
e1 . But from
here on one can proceed to compute all subleading terms F (1,0)
r
, with r ≥1, without any further
input. In the right image of ﬁgure 27 we have plotted the sequence −F (0,0)
k
2πkAk
1
Γ(k) −is0k in red,
whereas in blue we have plotted its corresponding 5-RT, RT(0,0)(1, k, 5). These two sequences
converge to is1 = iA1S(1)
e1 F (1,0)
1
=
2
√1−m ≈0.6804 (whose value is shown as the solid purple line),
in complete agreement with the value of F (1,0)
1
which we directly computed from the recursion
relations. One may then continue this process and subtract s0 + s1
k from (6.133), multiply the
124This procedure of computing Stokes coeﬃcients might seem somehow redundant since we already know their
values from the previous subsection. However, in general we do not have the luxury of independent computations
of Stokes coeﬃcients and this is essentially the only way to determine them. Of course that if neither Stokes
coeﬃcient nor the ﬁrst term of the instanton series are known, then the best one can do is to determine their
product; see [16] on this point.
– 131 –
Figure 27. The leading (left) and subleading 1/k (right) large-order behaviour of the perturbative sector
F (0,0)
k
, weighted by the leading growth-factor. In red we plot the original sequences, while in blue we plot
the Richardson transforms RT(0,0)(r, k, 5) (r = 0 for the left plot and r = 1 for the right plot). The purple
lines show the constant values to which these sequences converge: on the left, iS(1)
e1 F (1,0)
0
= −2√1 −m;
while on the right, is1A1S(1)
e1 F (1,0)
1
=
2
√1−m (and where we have set m = π
8 ).
result by k2, and thus obtain F (1,0)
2
. Iterate the procedure and one obtains F (1,0)
3
, F (1,0)
4
, and so
on. At all stages, comparing exact coeﬃcients with the numerical Richardson extrapolations one
ﬁnds the familiar extremely small relative errors; e.g.,
RT(0,0)(1, 100, 5) −is1
is1
≈−1.3120 × 10−11.
(6.136)
Moving on, let us focus on the terms which are exponentially suppressed, and for starts let
us focus on the second and third lines of (6.132). In particular, note that since |A2| ≈2.54 <
2A1 ≈3.29 the leading exponentially-suppressed-sector contributing to the large-order growth
of the perturbative series will be Φ(0,1). In order to isolate the contribution of this sector, the
contribution from the leading sector Φ(1,0) needs to be removed, as a whole. Such procedures
were thoroughly discussed in subsection 2.6 via the use of Borel–Pad´e (BP) resummation (e.g.,
recall (2.170)), which may now be applied to the asymptotic series χ((0,0)→(1,0))(k), that may then
be subtracted-out from the original sequence F (0,0)
k
2πiAk
1
Γ(k) . From (6.132), it then simply follows125
(compare with (2.172))
F (0,0)
k
2πiAk
1
Γ(k) −SF((0,0)→(1,0)) × S0−BPN[χ((0,0)→(1,0))](k) ≃
(6.137)
≃
A1
A2
k
SF((0,0)→(0,1))
 
F (0,1)
0
+ F (0,1)
1
A2
k
+ F (0,1)
1
A2 + F (0,1)
2
A2
2
k2
+ · · ·
!
+ O(2−k).
The above Laplace transform yielding the resummed series, S0−BPN[χ((0,0)→(1,0))](k), is a lat-
eral resummation evaluated along θ = 0−(i.e., just below the real line). This is essentially the
same formulae that we have already seen in subsection 2.6—e.g., recall the discussion following
(2.172)—and such lateral resummation is needed in order to avoid the poles of the BP approxi-
mant to χ((0,0)→(1,0)) which lie on the positive real line. Exactly as it happened in subsection 2.6,
125Recall that SF((0,0)→(1,0)) = S(1)
e1 and that SF((0,0)→(0,1)) = S(2)
e2 .
– 132 –
this will produce a result which has both real and imaginary parts (compare with (2.173))
S0−BPN[χ((0,0)→(1,0))](k) = SReBPN[χ((0,0)→(1,0))](k) + i SImBPN[χ((0,0)→(1,0))](k).
(6.138)
We ﬁnd that the imaginary component is the leading one, of the same magnitude as the original
sequence; while the real component is exponentially suppressed, as O(2−k). Once the subtraction
in (6.137) is carried through (do recall that the perturbative coeﬃcients F (0,0)
k
are real), one ﬁnds
the following magnitudes126:
i δImF (0,0)
k
≡F (0,0)
k
2πiAk
1
Γ(k) −iSF((0,0)→(1,0)) SImBPN[χ((0,0)→(1,0))](k) ≃O((A2/A1)−k), (6.139)
δReF (0,0)
k
≡−SF((0,0)→(1,0)) SReBPN[χ((0,0)→(1,0))](k) ≃O(2−k).
(6.140)
In this way, the large-order sequence, and corresponding behaviour, we wish to address is, ﬁnally,
A2
A1
k
δImF (0,0)
k
≃−iSF((0,0)→(0,1))
 
F (0,1)
0
+ F (0,1)
1
A2
k
+ F (0,1)
1
A2 + F (0,1)
2
A2
2
k2
+ · · ·
!
.
(6.141)
The overall factor

A2
A1
k
on the left-hand side of (6.141) removes any exponential dependence,
and we are left with a simple sequence which should converge to −iS(2)
e2 F (0,1)
0
=
p
π/2 (where
we are using S(2)
e2
= 2 and F (0,1)
0
= i
√π
2
√
2).
Indeed, such convergence is very explicitly seen
in ﬁgure 28 (corresponding to a numerical BP resummation of order N = 50). Let us recall
the notation RTn,ℓ(0, k, N), used to denote the Nth-RT associated to the ℓ−k exponentially-
suppressed behaviour of the large-order relation obeyed by the n-instanton coeﬃcients F (n)
k
. For
our current case, i.e., for the sequence

A2
A1
k
δImF (0,0)
k
obtained via BP resummation, we ﬁnd
the usual extremely-small convergence127 error
RT(0,0), A2
A1
(0, 95, 5) −pπ
2
p π
2
≈4.0376 × 10−10.
(6.142)
Via continued BP resummations of the subleading large-order contributions, one could go on
analysing the subsequent exponentially-suppressed sequences within (6.132), much along the
spirit of what was done in subsection 2.6—a laborious exercise left for the interested reader.
Let us now turn to the analysis of the large-order behaviour of higher instanton sectors, in
particular let us focus upon the Φ(0,1) sector (which in itself will include most relevant features
of multi-instantonic large-orders). Using the expressions for both Stokes discontinuities (6.90)
and (6.92) into Cauchy’s theorem (2.150), one obtains the large-order relation128
F (0,1)
k
2πiAk
1
Γ(k) ≃S(1)
e1

F (1,1)
0
+
A1
k −1 F (1,1)
1
+
A2
1
(k −1)(k −2) F (1,1)
2
+ · · ·

+
(6.143)
126As |A2| < 2A1 it follows |A2|/A1 < 2 and the imaginary contribution is the exponentially leading one. This is
diﬀerent from what happened back with the quartic potential, wherein the imaginary part was the exponentially
suppressed one—recall, e.g., ﬁgure 13.
127Had we not previously known the separate values of S(2)
e2 and F (0,1)
0
, then we could now use this convergence
to compute their product, S(2)
e2 F (0,1)
0
, to such small error.
128The ordering of the contributions is organized according to their exponential dominance, which follows from
the ordered sequence 1 < |A2|/A1 ≈1.546 < 2 < (A1 + |A2|)/A1 ≈2.546 (= |A2|) < 3 < · · · .
– 133 –
Figure 28. Illustration of the subleading, exponentially-suppressed contributions to the large-order be-
haviour of the perturbative sector. The plot shows the sequence

A2
A1
k
δImF (0,0)
k
, deﬁned in (6.139), and
corresponding to a numerical BP resummation of order N = 50. The original sequence is plotted in red,
while in blue we plot its corresponding RT(0,0), A2
A1 (0, k, 5) Richardson transform. The purple line shows
the constant value that this sequence is converging to, −iS(2)
e2 F (0,1)
0
=
p
π/2 ≈1.2533.
+

−A1
|A2|
k
2S(2)
e2

F (0,2)
0
+ −|A2|
k −1 F (0,2)
1
+
|A2|2
(k −1)(k −2) F (0,2)
2
+ · · ·

+
+
 A1
|A2|
k 
S(0)
−e2 + 1
2S(1)
e1 S(0)
−e1−e2

F (e0)
0
+
+ 1
2k

S(1)
e1
2 
F (2,1)
0
+ 2A1
k −1 F (2,1)
1
+
(2A1)2
(k −1)(k −2) F (2,1)
2
+ · · ·

+
+

A1
A1 + |A2|
k
S(1)
e1−e2

F (1,0)
0
+ A1 + |A2|
k −1
F (1,0)
1
+ (A1 + |A2|)2
(k −1)(k −2) F (1,0)
2
+ · · ·

+
+O(3−k).
This large-order relation is particularly interesting as it displays the many diﬀerent types of
resurgence which appear within this problem. In particular, the third line above corresponds
to the “orthogonal” resurgence motion in the alien lattice, akin to the analogous term which
appeared back in (2.185). The large-order relation (6.143) may be equivalently written with
slightly simpler combinatorial factors, using Borel residues instead of Stokes coeﬃcients. One
has:
F (0,1)
k
2πiAk
1
Γ(k) ≃−S(0,1)→(1,1)

F (1,1)
0
+
A1
k −1 F (1,1)
1
+
A2
1
(k −1)(k −2) F (1,1)
2
+ · · ·

−
(6.144)
−

−A1
|A2|
k
S(0,1)→(0,2)

F (0,2)
0
+ −|A2|
k −1 F (0,2)
1
+
|A2|2
(k −1)(k −2) F (0,2)
2
+ · · ·

−
– 134 –
Figure 29. Leading (left) and exponentially suppressed (right; via BP resummation of order N = 50)
large-order behaviour of the coeﬃcients F (0,1)
k
, weighted by the leading growth factor. In red we plot the
original sequences, while their corresponding 5-RTs are plotted in blue (these are RT(0,1)(0, k, 5) for the
left plot and RT(0,1), A2
A1 ,even/odd(0, k, 5) for the right plot). Purple (solid) lines denote the constants to
which the sequences converge: S(1)
e1 F (1,1)
0
= 2
q
π
8
 1 −π
8

(left) and 2S(2)
e2 F (0,2)
0
±S(0)
−e2F (e0)
0
= π
4 ∓2 (right).
−
 A1
|A2|
k
S(0,1)→e0 F (e0)
0
−
−1
2k S(0,1)→(2,1)

F (2,1)
0
+ 2A1
k −1 F (2,1)
1
+
(2A1)2
(k −1)(k −2) F (2,1)
2
+ · · ·

−
−

A1
A1 + |A2|
k
S(0,1)→(1,0)

F (1,0)
0
+ A1 + |A2|
k −1
F (1,0)
1
+ (A1 + |A2|)2
(k −1)(k −2) F (1,0)
2
+ · · ·

−
−O(3−k).
Large-order analysis now follows as usual. Let us start with a quick check of the leading
sequence (the ﬁrst line above). On the left image of ﬁgure 29 we plot the sequence F (0,1)
k
2πiAk
1
Γ(k)
(red) alongside its ﬁfth Richardson transform (blue), RT(0,1)(0, k, 5), and compare these with the
expected result S(1)
e1 F (1,1)
0
(purple) (using the explicit values S(1)
e1 = 2 and F (1,1)
0
=
√
m −m2 ≈
0.488). The convergence is excellent, as always, with a relative error given by
RT(0,1)(0, 95, 5) −2
q
π
8
 1 −π
8

2
q
π
8
 1 −π
8

≈5.0594 × 10−10.
(6.145)
Moving towards exponentially-suppressed contributions (the second and following lines above),
let us ﬁrst address how to “disentangle” the second and third lines of (6.143). These correspond
to contributions from the sectors Φ(0,2) and eΦ(0,0), which have the same weight but are expo-
nentially suppressed as compared to the contribution of the Φ(1,1) sector. As such, in order to
isolate the contribution of these subleading sectors, the whole contribution of Φ(1,1) has to be
resummed and subtracted from the large-order growth of the coeﬃcients F (0,1)
k
. This is basically
the same which was just done within the analysis of the perturbative sector: the contribution to
– 135 –
be subtracted is in itself an asymptotic series, and one ﬁrst needs to calculate its BP resumma-
tion. This resummation will once again have both real and imaginary parts, and given that the
coeﬃcients F (0,1)
k
are purely imaginary, one ends up working with the combinations129
δReF (0,1)
k
≡F (0,1)
k
2πiAk
1
Γ(k) −SF((0,1)→(1,1)) SReBPN[χ((0,1)→(1,1))](k) ≃O((A2/A1)−k), (6.146)
i δImF (0,1)
k
≡−iSF((0,1)→(1,1)) SImBPN[χ((0,1)→(1,1))](k) ≃O(2−k).
(6.147)
Clearly the relevant sequence is δReF (0,1)
k
, whose leading large-order growth will be dictated by
the second and third lines of (6.143) (while δImF (0,1)
k
is exponentially suppressed with respect to
δReF (0,1)
k
). This large order is:
A2
A1
k
δReF (0,1)
k
≃SF((0,1)→(0,2))
 
F (0,2)
0
+ F (0,2)
1
A2
k
+ F (0,2)
1
A2 + F (0,2)
2
A2
2
k2
+ · · ·
!
+
+ (−1)k SF((0,1)→e0) F (e0)
0
.
(6.148)
The statistical factors in the above expression are given by SF((0,1)→(0,2)) = 2S(2)
e2
= 4 and
SF((0,1)→e0) = S(0)
−e2 + 1
2S(1)
e1 S(0)
−e1−e2 = −2 (using the values for the Stokes coeﬃcients previously
determined in (6.124), (6.116), and (6.114)). Further, we have F (0,2)
0
= 1
2m and F (e0)
0
= 1. Now,
the leading large-order behaviour of the sequence on the left-hand side of (6.148) has a ﬁxed
contribution (coming from the ﬁrst line) alongside an alternating contribution (coming from the
second line). As such, this sequence is composed of two (even and odd) sub-sequences, which
respectively converge to either SF((0,1)→(0,2))F (0,2)
0
+ SF((0,1)→e0)F (e0)
0
= 2m −2 ≈−1.215 or
SF((0,1)→(0,2))F (0,2)
0
−SF((0,1)→e0)F (e0)
0
= 2m + 2 ≈2.785. These two sub-sequences, together with
their respective 5-RTs, are plotted on the right image of ﬁgure 29 (the label even/odd on the
RTs denotes the Richardson transform of the even/odd sequence, respectively). Comparing the
limits of these sub-sequences—obtained from their 5-RT—with the exact coeﬃcients—obtained
from the recursion relations—we ﬁnd a relative numerical error of the order ∼10−10. As always,
the numerical precision obtained from large-order analysis is quite remarkable.
This concludes our analysis of the resurgent structure of the transseries solution we con-
structed for the elliptic-potential free energy. The numerical checks we performed thoroughly
veriﬁed the large-order predictions which were obtained from resurgence, and in this way com-
pletely vindicated our earlier transseries constructions and calculations. It is worth noting that
up to now the analysis was quite similar to the case of the quartic potential, once one upgrades
the underlying structure from the one-dimensional alien chain to a two-dimensional alien lattice.
This in itself is an important extension to learn and have in mind, but, as alluded to earlier,
there is more to this example than just a higher-dimensional generalization of section 2. This is
in fact the ﬁnal topic we wish to discuss, as we ﬁnally turn to the study of resonance.
