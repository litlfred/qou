---
doc_id: arxiv-1604.08082v5
doc_title: "The QCD Running Coupling"
section_id: sec-000-1-preamble
section_title: "Preamble"
section_number: 1
pages: 6-9
source_pdf: 1604.08082v5.pdf
source_sha256: d14351349b433fa3
toc_source: outline
doc_brief: "The QCD Running Coupling — 122 sections: Front matter; Preamble; Phenomenological overview: QCD and"
---
We review the status of the coupling αs(Q2), the function which sets the strength of
the interactions involving quarks and gluons in quantum chromodynamics (QCD), the
fundamental gauge theory of the strong interactions, as a function of the momentum
transfer Q.
It is necessary to understand the behavior and magnitude of the QCD
coupling over the complete Q2 range in order to describe hadronic interactions at both
long and short distances. At high Q2 (short distances) precise knowledge of αs(Q2) is
needed to match the growing accuracy of hadron scattering experiments as well as to test
high-energy models unifying strong and electroweak forces. For example, uncertainties
in the value of αs(Q2) contribute to the total theoretical uncertainty in the physics
probed at the Large Hadron Collider, such as Higgs production via gluon fusion. It
is also necessary to know the behavior of αs at low Q2 (long distances), such as the
scale of the proton mass, in order to understand hadronic structure, quark conﬁnement
and hadronization processes. For example, processes involving the production of heavy
quarks near threshold require the knowledge of the QCD coupling at low momentum
scales. Even reactions at high energies may involve the integration of the behavior of the
strong coupling over a large domain of momentum scales. Understanding the behavior of
αs at low Q2 also allows us to reach a long-sought goal of hadron physics: to establish an
explicit relation between the long distance domain characterized by quark conﬁnement,
and the short-distance regime where perturbative calculations are feasible. For such
endeavor, a major challenge is to relate the parameter Λ, which controls the predictions
of perturbative QCD (pQCD) at short distances, to the mass scale of hadrons. We will
show later in this review how new theoretical insights into the behavior of QCD at large
distances lead to an analytical relation between hadronic masses and Λ. This problem
also involves one of the fundamental questions of QCD: How the mass scale for hadrons,
6
such as the proton and ρ meson, can emerge in the limit of zero-quark masses since no
explicit mass scale appears in the QCD Lagrangian.
The origin and phenomenology of the behavior of αs(Q2) at small distances, where
asymptotic freedom appears, is well understood and explained in many textbooks on
Quantum Field Theory and Particle Physics. Numerous reviews exist; see e.g. Refs.
[1, 2, 3], some of which cover the long-distance behavior as well, e.g. Ref. [2]. However,
standard explanations often create an apparent conundrum, as will be addressed in this
review. Other questions remain even in this well understood regime: a signiﬁcant issue
is how to identify the scale Q which controls a given hadronic process, especially if it
depends on many physical scales. A fundamental requirement –called “renormalization
group invariance”– is that physical observables cannot depend on the choice of the renor-
malization scale. We will brieﬂy describe a new method, “the Principle of Maximum
Conformality” (PMC), which can be used to set the renormalization scale unambigu-
ously order-by-order in pQCD, while satisfying renormalization group invariance. The
PMC method reduces, in the Abelian limit NC →0, to the standard Gell-Mann–Low
method which is used to obtain precise predictions for QED. Although αs is well un-
derstood at small distances, it is much less so at long distances where it is related to
color conﬁnement. As Grunberg has emphasized [4], the QCD coupling can be deﬁned
from any physical observable which is perturbatively calculable. This is in analogy with
QED, where the conventional Gell-Mann–Low coupling α(Q2) is deﬁned from the po-
tential underlying the scattering amplitude of two heavy charged particles. Couplings
deﬁned following Grunberg’s prescription are called “eﬀective charges”. They can be
related to each other analytically via “Commensurate Scale Relations” and can be used
at low Q2. We will also review other possible deﬁnitions. An important example of a well
measured eﬀective charge, is the coupling αg1(Q2), which is deﬁned from the Bjorken
sum rule for polarized deep inelastic lepton–proton scattering.
We will start this review with a phenomenological description of the behavior of
αs(Q2). We will then continue with a theoretical discussion of its behavior at small dis-
tances based on the renormalization group equations and various approaches which can
improve the standard formalism. We conclude this ﬁrst section with the experimental
and numerical measurements of αs at short distances. We then discuss αs at long dis-
tances, and survey several nonperturbative approaches which have been used to predict
its behavior. We conclude this section with a comparison and discussion of the various
approaches.
The level of this review is aimed for the main part at non-specialists and advanced
7
graduate students. In that spirit, a lexicon speciﬁc to the study of the QCD running
coupling and related topics is given in the Appendix. Words from this list are italicized.
We have endeavored to be as extensive as possible in this review, but since the study
of αs has been a very broad and active subject of research, the thousands of articles
relevant to αs quickly quench any ambition of an exhaustive review. Some topics closely
related to αs, such as studies of the gluon propagator, renormalon phenomena, and
higher-twist eﬀects will only be mentioned; each of these topic deserves a review on its
own. Likewise, αs at ﬁnite temperature or in the time-like domain will not be discussed.
Our choice of topics is subjective, and we apologize in advance to the specialists whose
work has not been covered; there is no implication regarding their importance and
validity. As usual, natural units ℏ= c = 1 are used.
8
Chapter 2
