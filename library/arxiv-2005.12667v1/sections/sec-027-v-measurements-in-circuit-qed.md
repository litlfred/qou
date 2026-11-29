---
doc_id: arxiv-2005.12667v1
doc_title: "Circuit Quantum Electrodynamics"
section_id: sec-027-v-measurements-in-circuit-qed
section_title: "V Measurements in circuit QED"
section_number: null
pages: 25-25
source_pdf: 2005.12667v1.pdf
source_sha256: abb05ed2a9b721fd
toc_source: outline
doc_brief: "Circuit Quantum Electrodynamics — 80 sections: Circuit Quantum Electrodynamics; Contents; I Introduction"
---
Before the development of circuit QED, the quantum
state of superconducting qubits was measured by fab-
ricating and operating a measurement device, such as
a single-electron transistor, in close proximity to the
qubit (Makhlin et al., 2001). A challenge with such an
approach is that the readout circuitry must be strongly
coupled to the qubit during measurement so as to ex-
tract information on a time scale much smaller than T1,
while being well decoupled from the qubit when the mea-
surement is turned oﬀto avoid unwanted back-action.
Especially given that measurement necessarily involves
dissipation (Landauer, 1991), simultaneously satisfying
these two requirements is challenging. Circuit QED, how-
ever, has several advantages to oﬀer over the previous
approaches. Indeed, as discussed in further detail in this
section, qubit readout in this architecture is realized by
measuring scattering of a probe tone oﬀan oscillator cou-
pled to the qubit. This approach ﬁrst leads to an excellent
measurement on/oﬀratio since qubit readout only occurs
in the presence of the probe tone. A second advantage
is that the necessary dissipation now occurs away from
the qubit, essentially at a voltage meter located at room
temperature, rather than in a device fabricated in close
proximity to the qubit. Unwanted energy exchange is
300 K
4 K
10 mK
IQ Mixer
Circulator
HEMT amp.  
Q-limited amp.
Attenuator
LO
RF
IF
Att.
Att. Att.
FPGA ADC
ˆbout
ˆbin
ˆbin
ˆaamp
Signal gen.
FIG. 14
Schematic representation of the microwave mea-
surement chain for ﬁeld detection in circuit QED, with the
resonator depicted as a Fabry-Perot cavity. The signal (RF)
from a microwave source is applied to the input port of the
resonator ﬁrst passing through attenuators to reduce the level
of thermal radiation. After passing through a circulator, the
resonator’s output ﬁeld is ﬁrst ampliﬁed by a quantum-limited
ampliﬁer, such as a JPA or a JTWPA, and then by an HEMT
ampliﬁer. The signal is then mixed with a local oscillator
(LO). The signal at the output of the mixer is digitized with
an analog-to-digital converter (ADC) and can be further pro-
cessed by a ﬁeld-programmable gate array (FPGA). The two
lines at the output of the mixer correspond to the two quadra-
tures of the ﬁeld. The temperature at which the diﬀerent
components are operated is indicated.
moreover inhibited when working in the dispersive regime
where the eﬀective qubit-resonator interaction Eq. (42) is
such that even the probe-tone photons are not absorbed
by the qubit. As a result, the backaction on the qubit is
to a large extent limited to the essential dephasing that
quantum measurements must impart on the measured
system leading, in principle, to a quantum non-demolition
(QND) qubit readout.
Because of the small energy of microwave photons with
respect to optical photons, single-photon detectors in the
microwave frequency regime are still being developed, see
Sec. VIII.F. Therefore, measurements in circuit QED rely
on ampliﬁcation of weak microwave signals followed by
detection of ﬁeld quadratures using heterodyne detection.
Before discussing qubit readout, the objective of the next
subsection is to explain these terms and go over the main
challenges related to such measurements in the quantum
regime.
