---
doc_id: arxiv-1604.08082v5
doc_title: "The QCD Running Coupling"
section_id: sec-024-4-the-strong-coupling-in-the-nonperturbative-dom
section_title: "The strong coupling in the nonperturbative domain"
section_number: 4
pages: 56-61
source_pdf: 1604.08082v5.pdf
source_sha256: d14351349b433fa3
toc_source: outline
doc_brief: "The QCD Running Coupling — 122 sections: Front matter; Preamble; Phenomenological overview: QCD and"
---
nonperturbative domain
As mentioned in the Preamble, knowing the strong coupling in the nonperturba-
tive domain is necessary to understand both high energy and hadronic phenomena. An
example is the calculation of the Sivers function [140] encountered in single-spin pseudo-
T-odd semi-inclusive DIS. In addition, the renormalization scale at arbitrarily small
momenta q2 ∼v2S is required to evaluate heavy quark production as one approaches
threshold [141]. Finally, knowing the IR-behavior of αs is important to understand the
mechanisms for dynamical chiral symmetry breaking [142]. The following references pro-
vide other examples of phenomena for which knowing the IR-behavior of αs is required:
[143, 144, 145, 146, 147, 148, 149]. In addition, the review [151, 150] provides a concise
description of the impact of αs on our understanding of hadron dynamics. Additional
reviews on αs in the IR regime are given in [2, 152, 153].
Studying αs in the IR is more challenging than in the UV domain since the pertur-
bative formalism involving the fundamental QCD ﬁelds cannot be used. Consequently,
a number of approaches have been explored. Each approach has its beneﬁts, justiﬁca-
tions and limitations. In this second part of this review, we will explore the insights
brought by the various approaches. Since there is still no consensus on how αs should
be deﬁned, such discussion is necessary for several reasons: 1) the diﬀerent deﬁnitions,
and consequently meanings, of αs need to be understood; 2) the approximations used
and the arbitrary choices made (e.g., the RS and gauge) need to be noted; 3) the con-
nections between the diﬀerent approaches need to be identiﬁed; 4) it illustrates how this
challenging problem can be approached by a variety of methods; 5) it acknowledges the
theoretical contributions, early or recent, toward solving the problem of the IR-behavior
56
of αs; 6) ﬁnally, the variety of approaches to αs in the IR domain can allow a cross-check
of the conclusions.
Although there are important results and constraints obtained from experiments,
most investigations of the IR-behavior of αs have been theoretical. Some of the insightful
theoretical approaches address theories which are closely related to QCD, including
pure gluonic Yang–Mills theory (without quark ﬁelds), spaces of diﬀerent Minkowsky or
Euclidean dimensions, as well as SU(NC) with various numbers of colors NC. In that
last context, it is useful to note that one recovers Abelian theory in the limit NC →0
at ﬁxed αsCF = α where CF =
N2
C−1
2NC
[155].
Perturbative QCD, via Eq. (3.24), evidently predicts that αs(Q2) diverges at the
Landau pole, when Q2 →Λ2. However, this is not a meaningful prediction since it occurs,
by deﬁnition, outside the domain of pQCD’s validity.
As we will discuss in Section
5.3, the absence of nonperturbative terms in the series (3.24) is responsible for this
unphysical prediction. Consequently, the Landau singularity cannot be cured by simply
adding more perturbative terms to Eq. (3.24). In fact, they can worsen the situation; for
example, a typical quantum ﬁeld theory perturbative approximant is a Poincar´e series
(asymptotic series) which diverges beyond the order given approximately by the inverse
of the expansion coeﬃcient [156]. At Q2 = 1 GeV2, this is typically αs/π ≃0.2. Thus,
the perturbative approximant of an observable will start diverging after n ≃5. Since
the β−series is expanded in powers of ℏ, this discussion does not directly concern its
convergence, except that one traditionally chooses the βi order in Eq. (3.24) to be the
same as the αs order in the approximant series. Thus, the βi and αs orders are linked.
It is often heard that the diverging behavior of the perturbatively calculated αs is
responsible for quark conﬁnement. This ignores the fact that the Landau pole is un-
physical and that Eq. (3.24) does not include important diagrams which connect quarks
via multi-gluon exchange such as the “H” diagrams, see Fig. 2.2(d). Such diagrams
must be included for large distances calculations. Nevertheless, one can consider the
possibility that αs diverges as 1/Q2 in the Q2 →0 limit, or one can argue that a large
value for the coupling is an ingredient for conﬁnement, but conﬁnement does not require
αs to diverge. For example, according to lattice gauge theory simulations, the static
Q–Q potential continues to rise linearly well after the coupling has reached a maximum
value, typically at distances larger than 0.4 fm. The predicted QCD potential continues
to rise linearly for Q–Q separations of order 1.3 fm [158] or even larger distances for
quenched calculations [159]. Furthermore, the IR value of ⟨αs⟩=
1
E
R E
0 dQαs(Q2) ob-
tained from analyzing jet shape observables in e+e−annihilation and DIS is ﬁnite and
57
typically modest: ⟨αs⟩= 0.47±0.07 for E = 2 GeV [160]. In the stochastic vacuum
model approach to high-energy scattering [161], it is found that αs ≃0.81 in the IR.
In another approach, Gribov showed that light quarks are super-critically bound if the
averaged coupling has a moderate value of 0.43 at large distances [162].
Most deﬁnitions of αs in the IR attempt to generalize the pQCD deﬁnition to include
QCD’s conﬁning eﬀects. Thus, the question of the IR-behavior of αs is intimately linked
to the topic of conﬁnement. Consequently, conﬁnement needs also to be addressed here.
In the approaches that we will discuss, αs is deﬁned from the behavior of quark, gluon,
and/or ghost propagators which are believed to be directly relevant to conﬁnement. Such
deﬁnitions of αs are used in the Schwinger–Dyson framework (Section 4.4), the lattice
technique (Sections 3.9.4 and 4.5), the Gribov–Zwanziger approach (Section 4.7), the
Functional Renormalization Group framework (Section 4.6) and Stochastic Quantization
(Section 4.8).
A popular picture of conﬁnement, ﬁrst put forth by Gribov [163] and then developed
by Zwanziger (Section 4.7), is supported by the diﬀerent framework just mentioned. It is
useful to have such conﬁnement picture in mind in order to understand the implications
of the IR-behavior of αs. In the Gribov–Zwanziger scenario, the gluon propagator is
IR-suppressed compared to an extrapolation of the 1/Q2 UV-behavior. Meanwhile, the
ghost propagator is IR-enhanced.
Consequently, in this picture, conﬁnement results
from the long-distance propagations of ghosts. Thus, the behavior of the ghost and
gluon propagators dictate the IR-evolution of αs.
Since ghosts are unphysical artifacts reﬂecting gauge choices and introduced to force
the gluon propagator to be transverse (see Eqs. (3.28) and (3.29) and the discussion in
between), a more intuitive but equivalent view is provided by the Stochastic Quantization
framework in which there are no ghosts. Their role is played by longitudinal gluons in
this formalism (see Section 4.8).
At distances close to a color charge where pQCD
rules and where spherical symmetry is not yet disturbed by the presence of another
color charge, short wavelength gluons can be represented by plane waves (on-shell; i.e.,
transversely polarized gluons). At distances relevant to the large distance separation
of the two color charges, the gluon ﬁeld becomes highly asymmetric and is postulated
to collapse into a ﬂux tube.
Consequently, the plane waves are fully distorted and
longitudinally-polarized oﬀ-shell gluons dominate. Furthermore, it was shown that the
ghost propagator (a manifestation of longitudinal gluons) in Landau gauge, ∂µAµ = 0,
is related to the instantaneous Coulomb propagator in the Coulomb gauge, ∇· A = 0.
The Coulomb propagator is thus enhanced at large distance [164], which leads to a linear
58
Q–Q potential [165, 166, 167]. A dominating longitudinal gluon propagator indicates
oﬀ-shell gluons, and thus the concept of eﬀectively massive gluons becomes relevant (see
Section 4.4.4).
This picture of conﬁnement implies a speciﬁc IR-behavior of αs, namely that αs
loses its Q2−dependence in the IR regime. In other words, it eﬀectively has a conformal
behavior, freezing at a given value: an infrared ﬁxed point. Such behavior appears to be
supported by measurements and calculations using diﬀerent techniques as we will see in
the rest of the review.
However, the Gribov–Zwanziger scenario described above has been challenged, as will
be further discussed in Section 4.4.3. In fact, as we already said, there is no agreement on
the IR-behavior of αs. The only certitude is that the Landau pole is unphysical. Rather
than validating the conformal scenario, some studies indicate that αs(Q2) reaches its
maximum in the IR-UV transition region and then vanishes in the deep IR. Other
investigations point to a divergence of αs(Q2) when Q2 →0, where this divergence is
unrelated to the Landau pole.
There are several reasons for these diﬀerent conclusions. First and foremost, multiple
deﬁnitions of αs(Q2) in the IR exist.
Second, approximations are not always under
control, and thus they may lead to unphysical artifacts. Third, there is no agreement on
the more suitable form (instant form or front form) [129], gauge, and RS to use. Finally,
since some of the results are model-dependent, some assumptions on which the model
rests may not be systematically valid.
In the next sections, we will review the diﬀerent approaches used or developed to
study the low IR-behavior of αs, as listed by the theoretical techniques. Then we will
compare the various results and discuss their diﬀerences.
First, we will brieﬂy expand the discussion on the possible types of IR-behaviors for
αs. The possibility that αs(Q2) loses its Q2-dependence in the IR; i.e., β(Q2) →0 in
the IR domain, was pointed out in the early days of QCD [16, 168, 169]. A general ar-
gument, given in Refs. [5, 6], provides a physical explanation: color conﬁnement implies
that long wavelengths of partons in hadrons are cut oﬀ. Consequently, at this maximum
wavelength corresponding to the typical hadron size, the eﬀects of loops in propagators
and vertex corrections disappear. Since these quantum eﬀects are at the origin of the
running of αs, it should freeze at the typical hadronic scale, provided that no other
phenomena are included in the IR-deﬁnition of αs: an infrared ﬁxed point becomes a
natural consequence of conﬁnement. In fact, a number of theories and models that in-
clude conﬁnement eﬀects produce this feature, but their predictions of αs do not freeze
59
at a same value, and/or at the same momentum scale. The concept that αs freezes is im-
portant since it allows one to compute quantities involving integrals over the IR domain
of the coupling constant. It also permits the use of conformal ﬁeld theory for nonper-
turbative QCD calculations. This connects to the AdS/CFT approach (Sections 3.9.6
and 4.2), including the extension of the CSR (Section 3.7.1 and Refs. [170] and [171]).
In fact, the success of the AdS/CFT predictions may be an indication that αs, with a
deﬁnition relevant to IR phenomenology, freezes in the IR. Experimental measurements
of eﬀective charges, results from lattice gauge theory, the Schwinger–Dyson formalism,
the phenomenology of the hadron mass spectrum, the Gribov–Zwanziger conﬁnement
scenario and other approaches, also support this behavior.
Alternatively, the QCD running coupling may diverge as 1/Q2, as suggested by the
behavior of the Q–Q static potential at large distances. Yet another possibility is a
monotonic increase of αs(Q2) as Q2 becomes small, but without any divergence; i.e.
β(Q2) remains non-zero and signiﬁcantly negative. This is exempliﬁed by the “ analytic
coupling”, see Section 4.9.1.
Finally, αs may vanish in the IR. Several models, see
e.g.
Refs. [160, 172, 173] and some Schwinger–Dyson and Lattice results indicate such
behavior. Some experimental results [174] are also suggestive of this behavior.
In the remaining part of this review, we will use αs as a generic designation for the
strong coupling, and α∗∗∗for speciﬁc couplings, where “∗∗∗” indicates the method, au-
thors or schemes, deﬁning αs. We will start by discussing eﬀective charges and related
deﬁnitions such as the coupling from holographic QCD and Sudakov charges. Then
we will discuss the coupling from the static Q–Q potential and the information that
the hadron spectrum provides on the IR-behavior of αs. The Schwinger–Dyson, lat-
tice, functional renormalization group, Gribov–Zwanziger and stochastic quantization
approaches will be discussed thereafter. These approaches use the same deﬁnition of
the coupling. Finally, we will describe other frameworks, the most developed being the
analytic/dispersive approaches.
Although the diﬀerent approaches are organized in diﬀerent sections for the sake
of clarity, there are of course interrelations.
For example, the eﬀective coupling of
Dokshitzer et al. (Section 4.9.2) is related to the eﬀective charge approach of Grunberg
(Section 4.1) and to the Shirkov et al. analytic approach (Section 4.9.1). Dokshitzer’s
coupling can be interpreted in terms of eﬀectively massive gluon ﬁelds, which ties it
to the Schwinger–Dyson framework (Section 4.4), the lattice results (Section 4.5) and
other approaches addressing the IR-behavior of αs, since IR-regularizations are often
associated with the emergence of a mass scale. The relevant mass scale can be interpreted
60
as:
• the mass scale characterizing the harmonic oscillator potential in the light-front
Schr´’odinger equation underlying quark bound states. Equivalently, it is also the
factor distorting the AdS space in AdS/QCD (Section 4.2);
• the QCD string tension σ (Section 4.3);
• an eﬀective gluon mass (Sections 4.4.4, 4.5 and 4.9.1);
• a dispersive variable (“dispersive mass”) (Section 4.9.2);
• the regulator which is introduced in the functional renormalization group method
(Section 4.6);
• the Gribov mass (Section 4.7);
• a glueball mass (Sections 4.9.1 and 4.10).
These scales are thus all related and typically take values of order 0.5 GeV≃1.5 ΛMS.
In addition, all of these approaches have to connect to the phenomenological Q–Q linear
potential. While the existence of such relations is physically suggestive, the explicit
connection between the various strong couplings αs in the infrared is however often
unknown.
