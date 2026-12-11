---
doc_id: arxiv-2005.12667v1
doc_title: "Circuit Quantum Electrodynamics"
section_id: sec-002-i-introduction
section_title: "I Introduction"
section_number: null
pages: 2-4
source_pdf: 2005.12667v1.pdf
source_sha256: abb05ed2a9b721fd
toc_source: outline
doc_brief: "Circuit Quantum Electrodynamics — 80 sections: Circuit Quantum Electrodynamics; Contents; I Introduction"
---
2
II. Superconducting quantum circuits
4
A. The quantum LC resonator
4
B. 2D resonators
5
1. Quantized modes of the transmission line
resonator
7
C. 3D resonators
8
D. The transmon artiﬁcial atom
9
E. Flux-tunable transmons
12
F. Other superconducting qubits
12
III. Light-matter interaction in circuit QED
13
A. Exchange interaction between a transmon and an
oscillator
13
B. The Jaynes-Cummings spectrum
14
C. Dispersive regime
15
1. Schrieﬀer-Wolﬀapproach
15
2. Bogoliubov approach
16
D. Josephson junctions embedded in multimode
electromagnetic environments
17
E. Beyond the transmon: multilevel artiﬁcial atom
19
F. Alternative coupling schemes
19
IV. Coupling to the outside world: The role of the
environment
19
A. Wiring up quantum systems with transmission lines 20
B. Input-output theory in electrical networks
21
C. Qubit relaxation and dephasing
22
D. Dissipation in the dispersive regime
23
E. Multi-mode Purcell eﬀect and Purcell ﬁlters
24
F. Controlling quantum systems with microwave drives 24
V. Measurements in circuit QED
25
A. Microwave ﬁeld detection
25
B. Phase-space representations and their relation to ﬁeld
detection
28
C. Dispersive qubit readout
29
1. Steady-state intra-cavity ﬁeld
29
2. Signal-to-noise ratio and measurement ﬁdelity
31
3. Other approaches
33
VI. Qubit-resonator coupling regimes
34
A. Resonant regime
35
1. Bad-cavity limit
35
2. Bad-qubit limit
35
3. Strong coupling regime
36
B. Dispersive regime
38
1. Qubit Spectroscopy
38
2. AC-Stark shift and measurement-induced
broadening
39
C. Beyond strong coupling: ultrastrong coupling regime 41
VII. Quantum computing with circuit QED
42
A. Single-qubit control
42
B. Two-qubit gates
44
1. Qubit-qubit exchange interaction
44
2. Flux-tuned 11-02 phase gate
47
3. All-microwave gates
47
4. Parametric gates
49
C. Encoding a qubit in an oscillator
51
VIII. Quantum optics on a chip
53
A. Intra-cavity ﬁelds
54
B. Quantum-limited ampliﬁcation
54
C. Propagating ﬁelds and their characterization
56
1. Itinerant single and multi-photon states
56
2. Squeezed microwave ﬁelds
56
D. Remote Entanglement Generation
58
E. Waveguide QED
59
F. Single microwave photon detection
60
IX. Outlook
61
Acknowledgments
62
A. Hamiltonian of a voltage biased transmon
62
1. Classical gate voltage
62
2. Coupling to an LC oscillator
63
B. Unitary transformations
63
1. Schrieﬀer-Wolﬀperturbation theory
64
2. Schrieﬀer-Wolﬀfor a multilevel system coupled to an
oscillator in the dispersive regime
64
a. The transmon
65
b. The Jaynes-Cummings model
65
3. Bogoliubov approach to the dispersive regime
66
4. Oﬀ-resonantly driven transmon
67
C. Input-output theory
67
References
69
I. INTRODUCTION
Circuit quantum electrodynamics (QED) is the study
of the interaction of nonlinear superconducting circuits,
acting as artiﬁcial atoms or as qubits for quantum infor-
mation processing, with quantized electromagnetic ﬁelds
in the microwave frequency domain. Inspired by cav-
ity QED (Haroche and Raimond, 2006; Kimble, 1998),
a ﬁeld of research originating from atomic physics and
quantum optics, circuit QED has led to advances in the
fundamental study of light-matter interaction, in the de-
velopment of quantum information processing technology
(Blais et al., 2020; Clarke and Wilhelm, 2008; Kjaergaard
et al., 2019; Krantz et al., 2019; Wendin, 2017), and in
the exploration of novel hybrid quantum systems (Clerk
et al., 2020; Xiang et al., 2013).
First steps toward exploring the quantum physics of
superconducting circuits were made in the mid-1980’s. At
that time, the question arose whether quantum phenom-
ena, such as quantum tunneling or energy level quantiza-
tion, could be observed in macroscopic systems of any kind
(Leggett, 1980, 1984b). One example of such a macro-
scopic system is the Josehphson tunnel junction (Joseph-
son, 1962; Tinkham, 2004) formed by a thin insulating
barrier at the interface between two superconductors and
in which macroscopic quantities such as the current ﬂow-
ing through the junction or the voltage developed across
it are governed by the dynamics of a macroscopic or-
der parameter (Eckern, 1984). This macroscopic order
parameter relates to the density and common phase of
Bose-condensed Cooper pairs of electrons. The ﬁrst ex-
perimental evidences for quantum eﬀects in these circuits
(Clarke et al., 1988) were the observation of quantum
tunneling of the phase degree of freedom of a Joseph-
son junction (Devoret et al., 1985), rapidly followed by
the measurement of quantized energy levels of the same
degree of freedom (Martinis et al., 1985).
While the possibility of observation of coherent quan-
tum phenomena in Josephson junction-based circuits, such
as coherent oscillations between two quantum states of the
junction and the preparation of quantum superpositions
was already envisaged in the 1980’s (Tesche, 1987), the
prospect of realizing superconducting qubits for quantum
computation revived interest in the pursuit of this goal
(Bocko et al., 1997; Bouchiat et al., 1998; Makhlin et al.,
2001, 1999; Shnirman et al., 1997). In a groundbreaking
experiment, time-resolved coherent oscillations with a
superconducting qubit were observed in 1999 (Nakamura
et al., 1999). Further progress resulted in the observation
of coherent oscillations in coupled superconducting qubits
(Pashkin et al., 2003; Yamamoto et al., 2003) and in signif-
icant improvements of the coherence times of these devices
by exploiting symmetries in the Hamiltonian underlying
the description of the circuits (Vion et al., 2002a).
In parallel to these advances, in atomic physics and
quantum optics, cavity QED developed into an excel-
lent setting for the study of the coherent interactions
between individual atoms and quantum radiation ﬁelds
(Brune et al., 1996; Haroche and Kleppner, 1989; Rempe
et al., 1987; Thompson et al., 1992), and its application
to quantum communication (Kimble, 2008) and quantum
computation (Haroche and Raimond, 2006; Kimble, 1998).
In the early 2000’s, the concept of realizing the physics of
cavity QED with superconducting circuits emerged with
proposals to coherently couple superconducting qubits
to microwave photons in open 3D cavities (Al-Saidi and
Stroud, 2001; Yang et al., 2003; You and Nori, 2003),
in discrete LC oscillators (Buisson and Hekking, 2001;
Makhlin et al., 2001), and in large Josephson junctions
(Blais et al., 2003; Marquardt and Bruder, 2001; Plas-
tina and Falci, 2003). The prospect of realizing strong
coupling of superconducting qubits to photons stored in
high-quality coplanar waveguide resonators, together with
suggestions to use this approach to protect qubits from
decoherence, to read out their state, and to couple them
to each other in a quantum computer architecture ad-
vanced the study of cavity QED with superconducting
circuits (Blais et al., 2004). This possibility of exploring
both the foundations of light-matter interaction and ad-
vancing quantum information processing technology with
superconducting circuits motivated the rapid advance in
experimental research, culminating in the ﬁrst experi-
mental realization of a circuit QED system achieving the
strong coupling regime of light-matter interaction where
the coupling overwhelms damping (Chiorescu et al., 2004;
Wallraﬀet al., 2004).
Circuit QED combines the theoretical and experimental
tools of atomic physics, quantum optics and the physics
of mesoscopic superconducting circuits not only to further
explore the physics of cavity QED and quantum optics in
novel parameter regimes, but also to allow the realization
of engineered quantum devices with technological applica-
tions. Indeed, after 15 years of continuous development,
circuit QED is now a leading architecture for quantum
computation. Simple quantum algorithms have been im-
plemented (DiCarlo et al., 2009), cloud-based devices are
accessible, demonstrations of quantum-error correction
have approached or reached the so-called break-even point
(Hu et al., 2019; Ofek et al., 2016), and devices with sev-
eral tens of qubits have been operated with claims of
quantum supremacy (Arute et al., 2019).
More generally, circuit QED is opening new research
directions. These include the development of quantum-
limited ampliﬁers and single-microwave photon detectors
with applications ranging from quantum information pro-
cessing to the search for dark matter axions, to hybrid
quantum systems (Clerk et al., 2020) where diﬀerent
physical systems such as NV centers (Kubo et al., 2010),
mechanical oscillators (Aspelmeyer et al., 2014), semicon-
ducting quantum dots (Burkard et al., 2020), or collec-
tive spin excitations in ferromagnetic crystals (Lachance-
Quirion et al., 2019) are interfaced with superconducting
quantum circuits.
In this review, we start in Sec. II by introducing the two
main actors of circuit QED: high-quality superconduct-
ing oscillators and superconducting artiﬁcial atoms. The
latter are also known as superconducting qubits in the con-
text of quantum information processing. There are many
types of superconducting qubits and we choose to focus on
the transmon (Koch et al., 2007). This choice is made be-
cause the transmon is not only the most widely used qubit
but also because this allows us to present the main ideas
of circuit QED without having to delve into the very rich
physics of the diﬀerent types of superconducting qubits.
Most of the material presented in this review applies to
other qubits without much modiﬁcation. Section III is
devoted to light-matter coupling in circuit QED including
a discussion of the Jaynes-Cummings model and its dis-
persive limit. Diﬀerent methods to obtain approximate
eﬀective Hamiltonians valid in the dispersive regime are
presented. Section IV addresses the coupling of supercon-
ducting quantum circuits to their electromagnetic environ-
ment, considering both dissipation and coherent control.
In Sec. V, we turn to measurements in circuit QED with
an emphasis on dispersive qubit readout. Building on
this discussion, Sec. VI presents the diﬀerent regimes of
light-matter coupling which are reached in circuit QED
and their experimental signatures. In the last sections,
we turn to two applications of circuit QED: quantum
computing in Sec. VII and quantum optics in Sec. VIII.
Our objective with this review is to give the reader
a solid background on the foundations of circuit QED
rather than showcasing the very latest developments of
the ﬁeld. We hope that this introductory text will allow
the reader to understand the recent advances of the ﬁeld
and to become an active participant in its development.
