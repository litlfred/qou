---
doc_id: arxiv-1802.10441v2
doc_title: "A Primer on Resurgent Transseries and Their Asymptotics"
section_id: sec-022-611-nonlinear-resonant-asymptotics-free-energy
section_title: "Nonlinear Resonant-Asymptotics: Free Energy"
section_number: 6.11
pages: 151-158
source_pdf: 1802.10441v2.pdf
source_sha256: 09567e3c413cfb2c
toc_source: outline
doc_brief: "A Primer on Resurgent Transseries and Their Asymptotics — The computation of observables in general interacting theories, be them quantum mechanical, ﬁeld, gauge or string theories, is a non-trivial"
---
Nonlinear Resonant-Asymptotics: Free Energy
Our ﬁnal task in these lectures is to address the nonlinear resonant asymptotics of the elliptic
free-energy, and, in particular, to compare against its non-resonant asymptotics discussed in
subsection 6.6. Equipped with the Stokes data computed in the previous subsection, obtaining
the associated discontinuities and subsequent large-order relations is by-now straightforward.
Most of the construction occurs in parallel with what was done in subsection 6.6 and, as such,
herein we shall mostly focus on the manifestations of resonance.
As usual, let us start with the perturbative sector. Its large-order behaviour can be derived
from (6.167) and (6.168), such that the resonant version of (6.132) is now
F (0,0)
k
2πiAk
Γ(k) ≃S(1)
e1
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
(6.215)
– 150 –
+2−k 
S(1)
e1
2 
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
+
+(−2)−k S(2)
e2

F (0,1)
0
+ −2A
k −1 F (0,1)
1
+
(−2A)2
(k −1)(k −2) F (0,1)
2
+ · · ·

+ O(3−k).
As compared to the non-resonant case in (6.132), we see that now the instanton action A may
be factored-out to the left-hand-side (similarly to what happened in the one-dimensional case
(2.152)).
But, other than that, at leading exponential order—the ﬁrst line of (6.215)—the
resonant large-order growth is exactly the same as the non-resonant one137. However, at next-to-
leading exponential-order resonance kicks-in and the resonant large-order growth becomes rather
distinct from the non-resonant one. In the non-resonant case of subsection 6.6, with m = π/8,
the large-order relation (6.132) shows how the contribution of the Φ(2,0)-sector was exponentially-
suppressed by (A2/(2A1))k as compared to Φ(0,1), and these two sectors could not play with each
other at large-order. But in the present resonant case the contributions of sectors Φ(2,0) and
Φ(0,1) are now of the same order, and, furthermore, the Φ(0,1) contribution is oscillatory.
Let us then illustrate the speciﬁcities of this resonant behaviour at order ∼O(2−k), and
how it diﬀers from what was discussed back in subsection 6.6.
Making use of our standard
methods, subleading exponential growths are isolated by resumming and then subtracting any
leading-order growth. Recalling the deﬁnition of large-order factor in (6.130), the exponentially-
subleading large-order growth inside (6.215) may then be numerically observed by plotting the
sequence (note the diﬀerences from (6.137))
F (0,0)
k
2πiAk
Γ(k) −SF((0,0)→(1,0)) × S0−BPN[χ((0,0)→(1,0)](k) ≃
(6.216)
≃2−k 
SF((0,0)→(2,0)) × χ((0,0)→(2,0)) + (−1)k SF((0,0)→(0,1)) × χ((0,0)→(0,1))

+ O(3−k).
The notation is always the same. S0−BPN[χ((0,0)→(1,0))](k) denotes the lateral resummation of
the large-order factor along θ = 0−(avoiding the poles which lie on the positive real axis). All
present statistical factors were deﬁned in the box of page 130 (and are now evaluated with respect
to the likes of ﬁgure 34). Finally, weights and combinatorial factors of each path were deﬁned
in (6.86) and (6.87); while the weights of each step are now given by (6.165) and (6.166). In
particular, making use of the results in the previous subsection, SF((0,0)→(n,0)) =

S(1)
e1
n
= 2n,
with n ≥1, and SF((0,0)→(0,1)) = S(2)
e2 = 2. The lateral resummation follows the exact same
calculation as in subsection 6.6, recall (6.138), with both real and imaginary parts:
S0−BPN[χ((0,0)→(1,0))](k) = SReBPN[χ((0,0)→(1,0))](k) + i SImBPN[χ((0,0)→(1,0))](k).
(6.217)
The ﬁrst imprint of resonance appears once the above subtraction is carried out, as both real and
imaginary components are now of the same order (unlike in the non-resonant case, recall (6.139)
and (6.140)),
i δImF (0,0)
k
≡F (0,0)
k
2πiAk
Γ(k) −iSF((0,0)→(1,0)) SImBPN[χ((0,0)→(1,0))](k) ≃O(2−k),
(6.218)
δReF (0,0)
k
≡−SF((0,0)→(1,0)) SReBPN[χ((0,0)→(1,0))](k) ≃O(2−k).
(6.219)
137In fact, given that it is the same, we shall obviously not readdress it in the present subsection.
– 151 –
Having the same magnitude, it would be natural to expect these two contributions to intertwine,
with the large-order matching then occurring against the growth of the sum of second and third
lines in (6.215)—with possibly yet another intertwine of their own. This particular case actually
turns out to be simpler than that, as138 all coeﬃcients F (2,0)
m
are real, and all F (0,1)
m
are purely
imaginary. As such, one ﬁnds the simpler identiﬁcations (in particular, the ﬁrst line below is
essentially the same as (6.141)):
(−2)k δImF (0,0)
k
≃−iSF((0,0)→(0,1))

F (0,1)
0
−2A
k F (0,1)
1
+ · · ·

,
(6.220)
2k δReF (0,0)
k
≃SF((0,0)→(2,0))

F (2,0)
0
+ 2A
k F (2,0)
1
+ · · ·

.
(6.221)
The imaginary-component of our (exponentially-weighted) sequence, (−2)k δImF (0,0)
k
, is predicted
to converge to −iSF((0,0)→(0,1))F (0,1)
0
≡2√m, whereas139 the real component, 2k δReF (0,0)
k
, is
predicted to converge to SF((0,0)→(2,0))F (2,0)
0
= 2(1 −m). Note how the contribution from the
Φ(0,1)-sector to the imaginary sequence is alternating, thus accounting for the minus sign in the
exponential growth. These convergences are shown very explicitly in ﬁgure 35 (recall we have
ﬁxed m = 1
3 to illustrate the resonant example). Comparing the ﬁfth Richardson transforms of
the corresponding sequences with their expected exact results, we ﬁnd the typical vanishingly-
small relative errors140
RT(0,0),2,Re(0, 95, 5) −4
3
4
3
≈1.4877 × 10−8,
(6.222)
RT(0,0),2,Im(0, 95, 5) −
2
√
3
2
√
3
≈5.425 × 10−9.
(6.223)
As the ﬁnal example, let us consider an instanton sector; e.g., let us revisit the Φ(0,1)-sector
(also analyzed in the non-resonant case). Its large-order follows directly from (6.179) and (6.180),
F (0,1)
k
2πiAk
Γ(k) ≃S(1)
e1

F (1,1)
0
+
A
k −1 F (1,1)
1
+
A2
(k −1)(k −2) F (1,1)
2
+ · · ·

+
(6.224)
+
1
(−2)k 2S(2)
e2

F (0,2)
0
+ −2A
k −1 F (0,2)
1
+
(−2A)2
(k −1)(k −2) F (0,2)
2
+ · · ·

+
+ 1
2k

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
+
2A
k −1 F (2,1)
1
+
(2A)2
(k −1)(k −2) F (2,1)
2
+ · · ·

+
+O(3−k).
Upon comparison with the non-resonant case (6.143), it is clear that the overall structure is
the same. Furthermore, at leading exponential-order the result is exactly the same. However,
138This can be seen directly, e.g., from the relation of free-energy sectors Φ(2,0) and Φ(0,1) with the original sectors
in the partition function, as related via (6.100).
139From (6.104) and (6.100) we can read-oﬀF (0,1)
0
= i√m and F (2,0)
0
= 1
2(1 −m).
140We have added labels Re and Im to the RTs, in order to distinguish real and imaginary sequences.
– 152 –
Figure 35. Exponentially-suppressed contributions to the large-order behaviour of the resonant per-
turbative sector.
On the left we plot the leading behaviour of the real sequence 2k δReF (0,0)
k
, deﬁned
in (6.219), while on the right we plot the leading behaviour of the imaginary sequence (−2)k δImF (0,0)
k
,
deﬁned in (6.218). In both cases the original sequences are plotted in red, while in blue we plot their
5-RTs. Furthermore, both cases involve a BP resummation of order N = 50. Purple (solid) lines denote
the expected (exact) convergence values: 4F (2,0)
0
= 4
3 ≈1.3333 (left) and −2iF (0,1)
0
=
2
√
3 ≈1.1547 (right).
at next-to-leading exponential-order, resonance kicks-in as many sectors will now talk to each
other at large order, and the resonant asymptotics is now distinct from the non-resonant one.
It is interesting to realize how, so far, resonance has not lead to any qualitative changes in the
exponentially-leading large-order growth: similarly to what happened for the perturbative sector
in (6.215), there is now only one sector which contributes at leading exponential-order, Φ(1,1), and
this is the exact same as in the non-resonant case (6.143). This leading behaviour is illustrated in
ﬁgure 36, where the leading growth of the (weighted) sequence F (0,1)
k
2πiAk
Γ(k) is shown to converge
to its predicted value, S(1)
e1 F (1,1)
0
= 2
√
2
3 , with remarkable accuracy (and this is in fact basically
the same as in the non-resonant case, in the left image of ﬁgure 29).
At next-to-leading exponential-order, the eﬀects of resonance start materializing in the
asymptotics. Sectors eΦ(0,0) (third line of (6.224)) and Φ(2,1) (fourth line of (6.224)) contribute to
the large-order growth on equal footing, as they are both reached via forward motions of the same
length (whereas in the non-resonant case the contribution of the Φ(2,1) sector was exponentially-
suppressed141 with respect to that of eΦ(0,0)).
This can be understood pictorially: ﬁgure 34
illustrates the same phenomenon (albeit now centered on sector Φ(3,2)), where in the plot it is
sectors Φ(3,1) and Φ(1,0) which are both reached by a forward motion of length 2A. Back to our
Φ(0,1)-sector; the large-order contribution of Φ(0,2) (second line of (6.224)) also contributes at
the same exponential-order, altough it arises from a backwards path (in the same way as in the
non-resonant case), thus its alternating-sign within the growth. In order to numerically analyse
all these exponentially-suppressed contributions, we perform the usual BP resummation of the
leading growth (ﬁrst line of (6.224)), split it into real and imaginary parts, and deﬁne (as in
(6.146) and (6.147))
δReF (0,1)
k
≡F (0,1)
k
2πiAk
Γ(k) −SF((0,1)→(1,1)) SReBPN[χ((0,1)→(1,1))](k) ≃O(2−k),
(6.225)
141At least for our choice of non-resonant modulus m.
– 153 –
Figure 36. Leading large-order growth of the Φ(0,1)-sector in the resonant free-energy. The original
weighted-sequence F (0,1)
k
2πiAk
Γ(k)
is plotted in red, while in blue we plot its corresponding RT(0,1)(0, k, 5).
The purple line shows the value to which these sequences converge, S(1)
e1 F (1,1)
0
= 2
√
2
3
≈0.9428.
i δImF (0,1)
k
≡−iSF((0,1)→(1,1)) SImBPN[χ((0,1)→(1,1))](k) ≃O(2−k).
(6.226)
In these expressions we used the fact that the coeﬃcients F (0,1)
k
are purely imaginary. As ex-
pected, both real and imaginary sequences are of the same exponential order. Finally, because
the coeﬃcients F (0,2)
k
and F (e0)
0
≡1 are real, while the F (2,1)
k
are purely imaginary, we can write
the respective predicted growths as
(−2)k δReF (0,1)
k
≃(−1)kSF((0,1)→e0) F (e0)
0
+ SF((0,1)→(0,2))

F (0,2)
0
−2A
k F (0,2)
1
+ · · ·

, (6.227)
2k δImF (0,1)
k
≃−iSF((0,1)→(2,1))

F (2,1)
0
+ 2A
k F (2,1)
1
+ · · ·

.
(6.228)
Using the values for the Stokes coeﬃcients from the previous subsection, namely, (6.206), (6.204),
and (6.210), the required statistical-factors142 above are:
SF((0,1)→(1,1)) ≡S(1)
e1 = 2,
(6.229)
SF((0,1)→e0) ≡S(0)
−e2 + 1
2S(1)
e1 S(0)
−e1−e2 = −2,
(6.230)
SF((0,1)→(0,2)) ≡2S(2)
e2 = 4,
(6.231)
SF((0,1)→(2,1)) ≡

S(1)
e1
2
= 4.
(6.232)
The large-order tests are shown in ﬁgure 37. The left image plots the leading growth of the real
sequence, (−2)k δReF (0,1)
k
, deﬁned in (6.225), and its convergence to the predicted alternating
142These are just the Borel residues associated to the singularities of B[Φ(0,1)](s); SF((0,1)→m) = −S(0,1)→m.
– 154 –
Figure 37. Exponentially-suppressed contributions to the large-order behaviour of the resonant Φ(0,1)
sector. We plot the leading behaviour of both real (−2)k δReF (0,1)
k
(left) and imaginary 2k δImF (0,1)
k
(right)
sequences, as deﬁned in (6.225) and (6.226), respectively. In red we plot the original sequences, with their
5-RTs in blue (RT(0,1),2,Re,even/odd(0, k, 5) for the left plot and RT(0,1),2,Im(0, k, 5) for the right plot).
Purple (solid) lines denote the values to which these sequences converge, namely, ±SF((0,1)→e0 F (e0)
0
+
SF((0,1)→(0,2)) F (0,2)
0
= 2
3 ∓2 (left) and −iSF((0,1)→(2,1)) F (2,1)
0
= −
8
3
√
3 (right).
values143 ±SF((0,1)→e0) F (e0)
0
+ SF((0,1)→(0,2)) F (0,2)
0
= 2
3 ∓2. The right image plots the leading
growth of the imaginary sequence, 2k δImF (0,1)
k
, deﬁned in (6.226), and its convergence to the
predicted value144 −iSF((0,1)→(2,1)) F (2,1)
0
= −
8
3
√
3.
The ﬁfth-order Richardson transforms of
both these real and imaginary sequences (the blue sequences in ﬁgure 37) converge very clearly
to their predicted values, with vanishingly-small relative errors of the order of ∼10−10 for the
imaginary sequence, and ∼10−8 for the real145 one.
This concludes our analysis of the resonant resurgent-structure of the transseries solution we
constructed for the elliptic-potential free energy. The many numerical checks clearly validate all
large-order predictions, which were now obtained from resonant resurgence. This example was
particularly illuminating as resonance was tunable, and, in this way, allowed us to compare diﬀer-
ences and similarities between resonant and non-resonant cases. In general, in harder problems,
resonance need not be tunable and the asymptotics may be much more intricate than illustrated
here. Recent such examples include diﬀerent string-theoretic scenarios, as are the cases of the
ﬁrst Painlev´e equations describing 2d (super) gravity [130, 16, 210] and topological string theory
[199, 77, 78, 76]. This introduction to resonance should hopefully allow the interested reader to
easily understand the resurgent properties of those examples.
As we reach the end, hopefully we have contributed to helping the reader enlarge their toolbox
of methods for addressing nonperturbative questions in modern theoretical and mathematical
physics. It should be clear that resurgence and transseries have a built-in very natural power to
tackle truly nonperturbative questions, both at numerical and analytical levels. Further, they
are explicitly constructed in a physically-intuitive semiclassical language. The range of problems
where they may be applicable—from quantum mechanics, ﬁeld theory, gauge theory, through
143Using F (e0)
0
= 1 and F (0,2)
0
= 1
6.
144Using F (2,1)
0
= −
2i
3
√
3.
145Once again, due to its alternating nature, one needs to separate and independently address even and odd
terms in order to perform the Richardson transforms for the real sequence.
– 155 –
string theory—is enormous, and we hope this contribution will help opening new nonperturbative
windows into so many fascinating problems. Closer to our own research interests, while these
methods by themselves may not tell us why string perturbation theory diverges (we think of
the “why” as a question concerning the physics), very likely they will tell us exactly how string
perturbation theory diverges (as these lectures hopefully made clear, the “how” is, in fact, a
very sharp and answerable mathematical question): seemingly in a very speciﬁc mixture of both
resonant and parametric/co-equational resurgences. While the former has, at this stage, become
well-known to the reader, the latter will have to wait for future work.
Acknowledgments
We would like to thank Aleksey Cherman, Santiago Codesido, Ovidiu Costin, Ricardo Couso-
Santamar´ıa, Gerald Dunne, Jos´e Edelstein, Fr´ed´eric Fauvet, Tiago Dinis da Fonseca, Stavros
Garoufalidis, Alba Grassi, Chris Howls, Marcos Mari˜no, Sara Pasquetti, Jorge Russo, David
Sauzin, Mithat ¨Unsal, Ricardo Vaz, Marcel Vonk, Andr´e Voros, Marlene Weiss, Niclas Wyllard,
and Szabolcs Zakany, for very valuable collaborations, discussions, comments and/or correspon-
dence; since the early days we started working on these topics, and then over the slow process
across the years that it took for these lectures to ﬁnally become concluded. IA would further
like to thank the Kavli Institute for Theoretical Physics for extended hospitality, where parts of
this work were conducted. GB would further like to thank the Kavli Institute for Theoretical
Physics for hospitality, where parts of this work were conducted. RS would further like to thank
CERN TH-Division, the Kavli Institute for Theoretical Physics, and the University of Geneva,
for extended hospitality, where parts of this work were conducted. IA’s research was partially
supported by the NCN grant 2012/06/A/ST2/00396. GB is supported by the U.S. Department
of Energy under Contract No. DE FG02-01ER41195.
The research of RS was partially sup-
ported by the FCT-Portugal grants PTDC/MAT/119689/2010, EXCL/MAT-GEO/0222/2012,
and UID/MAT/04459/2013; and the Swiss-NSF grant NCCR 51NF40-141869 “The Mathematics
of Physics” (SwissMAP). This research was supported in part by the National Science Foundation
under Grant No. NSF PHY-1125915.
– 156 –
