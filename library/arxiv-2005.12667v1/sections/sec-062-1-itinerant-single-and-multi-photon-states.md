---
doc_id: arxiv-2005.12667v1
doc_title: "Circuit Quantum Electrodynamics"
section_id: sec-062-1-itinerant-single-and-multi-photon-states
section_title: "Itinerant single and multi-photon states"
section_number: 1
pages: 56-56
source_pdf: 2005.12667v1.pdf
source_sha256: abb05ed2a9b721fd
toc_source: outline
doc_brief: "Circuit Quantum Electrodynamics — 80 sections: Circuit Quantum Electrodynamics; Contents; I Introduction"
---
In addition to using qubits to prepare and characterize
quantum states of intra-cavity ﬁelds, it is also possible to
take advantage of the strong nonlinearity provided by a
qubit to prepare states of propagating ﬁelds at the output
of a cavity. This can be done, for example, in a cavity
with relatively large decay rate κ by tuning a qubit into
and out of resonance with the cavity (Bozyigit et al., 2011)
or by applying appropriatly chosen drive ﬁelds (Houck
et al., 2007). Alternatively, it is also possible to change
the cavity decay rate in time to create single-photon
states (Sete et al., 2013; Yin et al., 2013).
The ﬁrst on-chip single-photon source in the microwave
regime was realized with a dispersively coupled qubit en-
gineered such that the Purcell decay rate γκ dominates
the qubit’s intrinsic non-radiative decay rate γ1 (Houck
et al., 2007). In this situation, exciting the qubit leads
to rapid qubit decay by photon emission. In the absence
of single-photon detectors working at microwave frequen-
cies, the presence of a photon was observed by using a
nonlinear circuit element (a diode) whose output signal is
proportional to the square of the electric ﬁeld, ∝(ˆa† +ˆa)2,
and therefore indicative of the average photon number,
⟨ˆa†ˆa⟩, in repeated measurements.
Rather than relying on direct power measurements,
techniques have also been developed to reconstruct arbi-
trary correlation functions of the cavity output ﬁeld from
the measurement records of the ﬁeld qudratures (Men-
zel et al., 2010; da Silva et al., 2010). These approaches
rely on multiple detection channels with uncorrelated
noise to quantify and subtract from the data the noise
introduced by the measurement chain. In this way, it is
possible to extract, for example, ﬁrst- and second-order
coherence functions of the microwave ﬁeld. Remarkably,
with enough averaging, this approach does not require
quantum-limited ampliﬁers, although the number of re-
quired measurement runs is drastically reduced when such
ampliﬁers are used when compared to HEMT ampliﬁers.
This approach was used to measure second-order coher-
ence functions, G2(t, t + τ) = ⟨ˆa†(t)ˆa†(t + τ)ˆa(t + τ)ˆa(t)⟩,
in the ﬁrst demonstration of antibunching of a pulsed
single microwave-frequency photon source (Bozyigit et al.,
2011). The same technique also enabled the observation
of resonant photon blockade at microwave frequencies
(Lang et al., 2011) and, using two single photon sources
at the input of a microwave beam splitter, the indistin-
guishability of microwave photons was demonstrated in a
Hong-Ou-Mandel correlation function measurement (Lang
et al., 2013). Moreover, a similar approach was used to
characterize the blackbody radiation emitted by a 50 Ω
load resistor (Mariantoni et al., 2010).
Building on these results, it is also possible to recon-
struct the quantum state of itinerant microwave ﬁelds
from measurement of the ﬁelds moments. This technique
relies on interleaving two types of measurements: mea-
surements on the state of interest and ones in which the
ﬁeld is left in the vacuum as a reference to subtract away
the measurement chain noise (Eichler et al., 2011b). In
this way, the Wigner function of arbitrary superpositions
of vacuum and one-photon Fock states have been recon-
structed (Eichler et al., 2011b; Kono et al., 2018). This
technique was extended to propagating modes containing
multiple photons (Eichler et al., 2012a). Similarly, entan-
glement between a (stationary) qubit and a propagating
mode was quantiﬁed in this approach with joint state to-
mography (Eichler et al., 2012a,b). Quadrature-histogram
analysis also enabled, for example, the measurement of
correlations between radiation ﬁelds (Flurin et al., 2015),
and the observation of entanglement of itinerant photon
pairs in waveguide QED (Kannan et al., 2020).
