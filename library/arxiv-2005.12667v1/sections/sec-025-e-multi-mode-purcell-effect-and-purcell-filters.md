---
doc_id: arxiv-2005.12667v1
doc_title: "Circuit Quantum Electrodynamics"
section_id: sec-025-e-multi-mode-purcell-effect-and-purcell-filters
section_title: "E Multi-mode Purcell effect and Purcell filters"
section_number: null
pages: 24-24
source_pdf: 2005.12667v1.pdf
source_sha256: abb05ed2a9b721fd
toc_source: outline
doc_brief: "Circuit Quantum Electrodynamics — 80 sections: Circuit Quantum Electrodynamics; Contents; I Introduction"
---
Up to now we have considered dissipation for a qubit
dispersively coupled to a single-mode oscillator. Replacing
the latter with a multi-mode resonator leads to dressing
of the qubit by all of the resonator modes and there-
fore to a modiﬁcation of the Purcell decay rate.
Fol-
lowing the above discussion, one may then expect the
contributions to add up, leading to the modiﬁed rate
P∞
m=0(gm/∆m)2κm, with m the mode index. However,
when accounting for the frequency dependence of κm, gm
and ∆m, this expression diverges (Houck et al., 2008). It
is possible to cure this problem using a more reﬁned model
including the ﬁnite size of the transmon and the frequency
dependence of the impedance of the resonator’s input and
output capacitors (Bourassa, 2012; Malekakhlagh et al.,
2017).
Given that damping rates in quantum electrical circuits
are set by classical system parameters (Leggett, 1984b),
a simpler approach to compute the Purcell rate exists.
It can indeed be shown that γκ = Re[Y (ωq)]/CΣ, with
Y (ω) = 1/Z(ω) the admittance of the electromagnetic
environment seen by the transmon (Esteve et al., 1986;
Houck et al., 2008). This expression again makes it clear
that relaxation probes the environment (here represented
by the admittance) at the system frequency. It also sug-
gests that engineering the admittance Y (ω) such that it is
purely reactive at ωq can cancel Purcell decay (see the in-
set of Fig. 13). This can be done, for example, by adding
a transmission-line stub of appropriate length and termi-
nated in an open circuit at the output of the resonator,
something which is known as a Purcell ﬁlter (Reed et al.,
2010b). Because of the increased freedom in optimizing
the system parameters (essentially decoupling the choice
of κ from the qubit relaxation rate), various types of
Purcell ﬁlters are commonly used experimentally (Bronn
et al., 2015; Jeﬀrey et al., 2014; Walter et al., 2017).
