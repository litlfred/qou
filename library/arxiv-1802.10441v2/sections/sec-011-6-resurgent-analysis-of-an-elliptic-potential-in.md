---
doc_id: arxiv-1802.10441v2
doc_title: "A Primer on Resurgent Transseries and Their Asymptotics"
section_id: sec-011-6-resurgent-analysis-of-an-elliptic-potential-in
section_title: "Resurgent Analysis of an Elliptic-Potential Integral"
section_number: 6
pages: 102-104
source_pdf: 1802.10441v2.pdf
source_sha256: 09567e3c413cfb2c
toc_source: outline
doc_brief: "A Primer on Resurgent Transseries and Their Asymptotics — The computation of observables in general interacting theories, be them quantum mechanical, ﬁeld, gauge or string theories, is a non-trivial"
---
Resurgent Analysis of an Elliptic-Potential Integral
Having arrived this far, the reader has by now acquired a fairly complete knowledge on the main
ideas of resurgence, transseries, and their asymptotics. There is, however, one ﬁnal topic we still
need to address in order to complete the basic toolset: this is the phenomenon of resonance.
Resonance is a new feature which only occurs within the realm of multi-parameter transseries,
and which we shall introduce in the present section as it appears in a simple example (much
along the spirit of what was done back in section 2, when introducing generalities on resurgence
and transseries via the quartic potential). Note how on the road to resonance we will necessarily
drive by familiar locations (e.g., the asymptotics of non-resonant resurgent-transseries roughly
occupies the ﬁrst half of the present section). When doing so we shall be less detailed than before
(leaving the ﬁlling of the details as exercises), but obviously will still keep our higher pedagogical
standards from previous sections as soon as any discussions involving resonance begin.
In parallel with what was done in section 2, let us consider a partition-function toy-model
described by a one-dimensional integral, as in (2.9), but where the potential is now given by an
elliptic function. This “elliptic partition function” is given by
Z(ℏ|m) =
1
√
πℏ
Z
Γ
dz exp

−1
ℏsd2(z|m)

,
(6.1)
where sd(z|m) is a subsidiary Jacobian elliptic function with (squared) modulus m (see, e.g., [198]
for further details). The potential, sd2(z|m), is then a doubly-periodic complex function, along
both real and imaginary axes with respective periods103 2K(m) and 2i K′(m) ≡2i K(1 −m). In
particular, this elliptic potential has a zero at the origin and a double pole at z = K+i K′. Due to
the double periodicity the potential is naturally deﬁned over a torus, which we may usually take
as the fundamental parallelogram {0, 2K, 2i K′, 2 (K + i K′)} in C, with the appropriate congruent
identiﬁcations (see ﬁgure 19). The (squared) modulus m ∈[0, 1] sets the ratio of the orthogonal
periods of this torus. In particular, at the limiting value m = 0 the imaginary period diverges,
whereas at m = 1 it is the real period which diverges. For (standard) notational simplicity,
we also deﬁne m′ ≡1 −m.
This example, (6.1), was originally introduced in [27] as a toy
model to illustrate the appearance of complex saddles leading to negative-real instanton actions
within a simple104 setting. The choice of such an elliptic potential also had a very natural physical
justiﬁcation, being the sole Jacobian-elliptic combination interpolating between the familiar sine-
Gordon (sin2(z) as m →0) and sinh-Gordon (sinh2(z) as m →1) potentials. Herein, we will
extend the large-order analysis of [27] into a complete resurgent analysis and further use this
elliptic potential as a toy model to introduce the phenomenon of resonance.
In order to specify the contours of integration, Γ, and understand what are their admissible
choices on the present compact domain (this is in contrast with what happened in section 2), let
103In here, K(m) denotes the complete elliptic-integral of the ﬁrst kind, K(m) =
R π
2
0
dθ
√
1−m sin2 θ .
104Such negative-real instanton actions ﬁrst appeared within the harder Painlev´e realm [130]; see also [16, 210].
– 101 –
0
K
2 K
0
ä K¢
2 ä K¢
Figure 19. The elliptic potential in (6.1) in the complex z-plane, with ℏ∈R+ and m = 0.9 in the plot.
The brown (darker) region is where Re V (z) > 0, while the blue (lighter) region is where Re V (z) < 0.
us begin with na¨ıve steepest-descent analysis. There are three critical points of the potential
V (z) = sd2(z|m),
(6.2)
given by the zeroes of the sd(z), cd(z), and nd(z) subsidiary Jacobian elliptic functions. They
are located at, respectively,
z∗
0 = 0,
z∗
1 = K,
and
z∗
2 = i K′.
(6.3)
These critical points lead to V (z∗
0) = 0 and to the (real) instanton actions
V (z∗
1) = 1
m′ ≡A1
and
V (z∗
2) = −1
m ≡A2.
(6.4)
In this way, the critical point at the origin, z∗
0, corresponds to the standard perturbative saddle;
the critical point which sits on the positive real axis, z∗
1, leads to a positive-real instanton action;
and the critical point which sits on the positive imaginary axis, z∗
2, ﬁnally leads to a negative-real
instanton action (at least when ℏ∈R+). Further, due to their dependence upon the (squared)
modulus m, both these instanton actions are tunable (i.e., they vary with m). We will later see
how speciﬁc choices of m will either display, or not, a resonant structure.
At this stage we may already guess the form of the partition-function transseries as (compare
with (2.23))
Z(ℏ, σ0, σ1, σ2) = σ0 Φ0(ℏ) + σ1 e−A1
ℏΦ1(ℏ) + σ2 e−A2
ℏΦ2(ℏ)
(6.5)
= σ0 Φ0(ℏ) + σ1 e−
1
ℏm′ Φ1(ℏ) + σ2 e+ 1
ℏm Φ2(ℏ).
(6.6)
The Φi(ℏ) are formal asymptotic series in ℏand the σi are the transseries parameters. Recalling
the discussion in section 2, it is natural to assume that each of these asymptotic series is associated
to speciﬁc—and distinct—steepest-descent contours.
In order to understand which are these
admissible choices for Γ in (6.1), we will next follow the ideas introduced in subsection 2.1, and
formalised in section 3 in terms of Picard–Lefschetz theory, in order to construct the steepest-
descent contours, or Lefschetz thimbles, associated to each saddle. This will further provide a
geometrical perspective on the Stokes phenomenon.
– 102 –
