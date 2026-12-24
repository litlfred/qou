---
doc_id: arxiv-1604.08082v5
doc_title: "The QCD Running Coupling"
section_id: sec-front-matter
section_title: "Front matter"
section_number: null
pages: 1-6
source_pdf: 1604.08082v5.pdf
source_sha256: d14351349b433fa3
toc_source: outline
doc_brief: "The QCD Running Coupling — 122 sections: Front matter; Preamble; Phenomenological overview: QCD and"
---
JLAB-PHY-16-2199
SLAC–PUB–16448
The QCD Running Coupling
Alexandre Deur
Thomas Jeﬀerson National Accelerator Facility, Newport News, VA 23606, USA
Stanley J. Brodsky
SLAC National Accelerator Laboratory, Stanford University, Stanford, CA 94309, USA
Guy F. de T´eramond
Universidad de Costa Rica, San Jos´e, Costa Rica
May 5, 2023
deurpam@jlab.org,
sjbth@slac.stanford.edu,
gdt@asterix.crnet.cr,
(Invited review article to be published in Progress in Particle and Nuclear Physics)
arXiv:1604.08082v5  [hep-ph]  4 May 2023
Abstract
We review the present theoretical and empirical knowledge for αs, the fundamental
coupling underlying the interactions of quarks and gluons in Quantum Chromodynam-
ics (QCD). The dependence of αs(Q2) on momentum transfer Q encodes the underlying
dynamics of hadron physics –from color conﬁnement in the infrared domain to asymp-
totic freedom at short distances. We review constraints on αs(Q2) at high Q2, as pre-
dicted by perturbative QCD, and its analytic behavior at small Q2, based on models
of nonperturbative dynamics. In the introductory part of this review, we explain the
phenomenological meaning of the coupling, the reason for its running, and the chal-
lenges facing a complete understanding of its analytic behavior in the infrared domain.
In the second, more technical, part of the review, we discuss the behavior of αs(Q2) in
the high momentum transfer domain of QCD. We review how αs is deﬁned, including
its renormalization scheme dependence, the deﬁnition of its renormalization scale, the
utility of eﬀective charges, as well as “Commensurate Scale Relations” which connect
the various deﬁnitions of the QCD coupling without renormalization-scale ambiguity.
We also report recent signiﬁcant measurements and advanced theoretical analyses which
have led to precise QCD predictions at high energy. As an example of an important
optimization procedure, we discuss the “Principle of Maximum Conformality”, which
enhances QCD’s predictive power by removing the dependence of the predictions for
physical observables on the choice of theoretical conventions such as the renormaliza-
tion scheme. In the last part of the review, we discuss the challenge of understanding
the analytic behavior αs(Q2) in the low momentum transfer domain. We survey var-
ious theoretical models for the nonperturbative strongly coupled regime, such as the
light-front holographic approach to QCD. This new framework predicts the form of the
quark-conﬁnement potential underlying hadron spectroscopy and dynamics, and it gives
a remarkable connection between the perturbative QCD scale Λ and hadron masses. One
can also identify a speciﬁc scale Q0 which demarcates the division between perturbative
and nonperturbative QCD. We also review other important methods for computing the
QCD coupling, including lattice QCD, the Schwinger–Dyson equations and the Gribov–
Zwanziger analysis. After describing these approaches and enumerating their conﬂicting
predictions, we discuss the origin of these discrepancies and how to remedy them. Our
aim is not only to review the advances in this diﬃcult area, but also to suggest what
could be an optimal deﬁnition of αs(Q2) in order to bring better unity to the subject.
2
Contents
1
Preamble
6
2
Phenomenological overview: QCD and the behavior of αs
9
3
The strong coupling αs in the perturbative domain
16
3.1
Purpose of the running coupling . . . . . . . . . . . . . . . . . . . . . . .
17
3.2
The evolution of αs in perturbative QCD
. . . . . . . . . . . . . . . . .
18
3.3
Quark thresholds . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
23
3.4
Computation of the pQCD eﬀective coupling
. . . . . . . . . . . . . . .
24
3.5
Renormalization group . . . . . . . . . . . . . . . . . . . . . . . . . . . .
27
3.6
The Landau pole and the QCD parameter Λ
. . . . . . . . . . . . . . .
28
3.7
Improvement of the perturbative series . . . . . . . . . . . . . . . . . . .
29
3.7.1
Eﬀective charges and commensurate scale relations
. . . . . . . .
29
3.7.2
The Brodsky, Lepage and Mackenzie procedure and its extensions
32
3.7.3
Principle of maximum conformality . . . . . . . . . . . . . . . . .
34
3.8
Other optimization procedures
. . . . . . . . . . . . . . . . . . . . . . .
36
3.9
Determination of the strong coupling αs(M 2
Z) or the QCD scale Λ . . . .
37
3.9.1
Deep Inelastic Scattering
. . . . . . . . . . . . . . . . . . . . . .
39
3.9.2
Observables from e+e−collisions . . . . . . . . . . . . . . . . . . .
41
3.9.3
Observables from pp collisions . . . . . . . . . . . . . . . . . . . .
44
3.9.4
Lattice QCD
. . . . . . . . . . . . . . . . . . . . . . . . . . . . .
45
3.9.5
Heavy quarkonia
. . . . . . . . . . . . . . . . . . . . . . . . . . .
51
3.9.6
Holographic QCD . . . . . . . . . . . . . . . . . . . . . . . . . . .
51
3.9.7
Pion decay constant
. . . . . . . . . . . . . . . . . . . . . . . . .
53
3.9.8
Grand uniﬁcation . . . . . . . . . . . . . . . . . . . . . . . . . . .
54
3.9.9
Comparison and discussion . . . . . . . . . . . . . . . . . . . . . .
54
3
4
The strong coupling in the nonperturbative domain
56
4.1
Eﬀective charges
. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
61
4.1.1
Measurement of the eﬀective charge from the Bjorken sum rule.
.
63
4.1.2
Measurement of the eﬀective charge deﬁned from e+e−annihilation. 66
4.1.3
Sudakov eﬀective charges
. . . . . . . . . . . . . . . . . . . . . .
66
4.2
AdS/CFT and Holographic QCD . . . . . . . . . . . . . . . . . . . . . .
68
4.3
The eﬀective potential approach . . . . . . . . . . . . . . . . . . . . . . .
73
4.3.1
The static Q–Q potential . . . . . . . . . . . . . . . . . . . . . . .
73
4.3.2
Constraints on the running coupling from the hadron spectrum
.
74
4.4
The Schwinger–Dyson formalism
. . . . . . . . . . . . . . . . . . . . . .
77
4.4.1
The QCD coupling deﬁned from Schwinger–Dyson equations . . .
78
4.4.2
Gauge choices
. . . . . . . . . . . . . . . . . . . . . . . . . . . .
79
4.4.3
Classes of solutions in the IR domain . . . . . . . . . . . . . . . .
80
4.4.4
The massive gluon propagator
. . . . . . . . . . . . . . . . . . .
84
4.4.5
The coupling deﬁned from the ghost–gluon vertex . . . . . . . . .
88
4.4.6
Couplings deﬁned from the 3-gluon and 4-gluon vertices
. . . . .
90
4.4.7
Including quarks
. . . . . . . . . . . . . . . . . . . . . . . . . . .
92
4.4.8
Gauge dependence
. . . . . . . . . . . . . . . . . . . . . . . . . .
93
4.5
Lattice gauge theory
. . . . . . . . . . . . . . . . . . . . . . . . . . . . .
94
4.5.1
Lattice results for αs in the IR . . . . . . . . . . . . . . . . . . . .
96
4.6
Functional renormalization group equations
. . . . . . . . . . . . . . . .
99
4.7
The Gribov–Zwanziger approach . . . . . . . . . . . . . . . . . . . . . . . 101
4.8
Stochastic quantization
. . . . . . . . . . . . . . . . . . . . . . . . . . . 103
4.9
Analytic and dispersive approaches
. . . . . . . . . . . . . . . . . . . . 104
4.9.1
Analytic approach
. . . . . . . . . . . . . . . . . . . . . . . . . . 105
4.9.2
Dispersive approach
. . . . . . . . . . . . . . . . . . . . . . . . . 109
4.10 Background perturbation theory
. . . . . . . . . . . . . . . . . . . . . . 110
4.11 Optimized perturbation theory
. . . . . . . . . . . . . . . . . . . . . . . 112
4.12 quark–hadron duality
. . . . . . . . . . . . . . . . . . . . . . . . . . . . 112
4.13 The IR mapping of λφ4 to Yang–Mills theories . . . . . . . . . . . . . . . 113
4.14 The Bogoliubov compensation principle . . . . . . . . . . . . . . . . . . . 113
4.15 Curci–Ferrari model
. . . . . . . . . . . . . . . . . . . . . . . . . . . . . 113
5
Comparison and discussion
114
5.1
Validity of the comparison . . . . . . . . . . . . . . . . . . . . . . . . . . 114
4
5.2
Inﬂuence of the renormalization scheme
. . . . . . . . . . . . . . . . . . 119
5.3
The contributions of nonperturbative terms to αs(Q2) . . . . . . . . . . . 121
5.4
Listing of the multiple IR-behavior found in the literature
. . . . . . . . 125
6
Conclusions
133
A Lexicon
137
5
Chapter 1
