---
doc_id: arxiv-1407.1950v1
doc_title: "An addressable quantum dot qubit with fault-tolerant control ﬁdelity"
section_id: page-001
section_title: "Page 1"
section_number: null
pages: 1-1
source_pdf: 1407.1950v1.pdf
source_sha256: f2aea089fbe26a6a
toc_source: undetermined
doc_brief: "An addressable quantum dot qubit with fault-tolerant control ﬁdelity — 10 sections: Page 1; Page 2; Page 3"
---
An addressable quantum dot qubit with fault-tolerant control ﬁdelity
M. Veldhorst,1 J.C.C. Hwang,1 C.H. Yang,1 A.W. Leenstra,2 B. de Ronde,2 J.P.
Dehollain,1 J.T. Muhonen,1 F.E. Hudson,1 K.M. Itoh,3 A. Morello,1 and A.S. Dzurak1
1Centre for Quantum Computation and Communication Technology,
School of Electrical Engineering and Telecommunications,
The University of New South Wales, Sydney, NSW 2052, Australia
2University of Twente, PO Box 217, 7500 AE Enschede, The Netherlands
3School of Fundamental Science and Technology, Keio University,
3-14-1 Hiyoshi, Kohoku-ku, Yokohama 223-8522, Japan.
(Dated: July 9, 2014)
Exciting progress towards spin-based quantum computing[1, 2] has recently been made with qubits realized
using nitrogen-vacancy (N-V) centers in diamond and phosphorus atoms in silicon[3], including the demonstra-
tion of long coherence times made possible by the presence of spin-free isotopes of carbon[4] and silicon[5].
However, despite promising single-atom nanotechnologies[6], there remain substantial challenges in coupling
such qubits and addressing them individually. Conversely, lithographically deﬁned quantum dots have an ex-
change coupling that can be precisely engineered1, but strong coupling to noise has severely limited their de-
phasing times and control ﬁdelities. Here we combine the best aspects of both spin qubit schemes and demon-
strate a gate-addressable quantum dot qubit in isotopically engineered silicon with a control ﬁdelity of 99.6%,
obtained via Clifford based randomized benchmarking and consistent with that required for fault-tolerant quan-
tum computing[7, 8]. This qubit has orders of magnitude improved coherence times compared with other
quantum dot qubits, with T ∗
2 = 120 µs and T2 = 28 ms. By gate-voltage tuning of the electron g∗-factor, we can
Stark shift the electron spin resonance (ESR) frequency by more than 3000 times the 2.4 kHz ESR linewidth,
providing a direct path to large-scale arrays of addressable high-ﬁdelity qubits that are compatible with existing
manufacturing technologies.
The seminal work by Loss and DiVincenzo[1] to encode
quantum information using the spin states of semiconductor
quantum dots generated great excitement, as it fulﬁlled what
were then understood to be the key criteria[2] for quantum
computation, and has already led to the realization of 2-qubit
operations such as the
√
SWAP[9, 10] and CPHASE[11].
However, the limited lifetime and the associated ﬁdelity of
the quantum state represent a signiﬁcant hurdle for the semi-
conductor quantum dot qubits realized thus far. A dephasing
time up to T ∗
2 = 37 ns[12], improved to T ∗
2 = 94 ns[13] using
nuclear spin bath control, has been recorded for quantum dot
spin qubits in GaAs/AlGaAs. A longer T ∗
2 = 360 ns has been
achieved using Si/SiGe quantum dots[14]. The main strat-
egy to improve these times has involved applying pulse se-
quences developed for bulk magnetic resonance, and we can
specify a T2 according to the applied pulse sequence. Us-
ing a Hahn echo sequence the coherence time of GaAs-based
qubits has been extended to T H
2 = 440 ns[12], with T H
2 = 30 µs
achieved via pulse optimization[15], while the use of a Carr-
Purcell-Meiboom-Gill (CPMG) pulse sequence has enabled a
T CP MG
2
= 200 µs[15]. Here, by realizing a quantum dot qubit
in isotopically enriched silicon (28Si), we remove the dephas-
ing effect of the nuclear spin bath present in these previous
studies, and show that all of the above coherence times can
be improved by orders of magnitude. These long coherence
times, in particular the dephasing time T ∗
2 , lead to low con-
trol error rates and the high ﬁdelities that will be required for
large-scale, fault tolerant quantum computing[7, 8].
In contrast with quantum dots, electron spin qubits local-
ized on atoms or defects have been realized in almost spin-
free environments, showing coherence times approaching[4]
and even exceeding seconds[5].
However, coupling multi-
ple qubits and addressing them individually will be highly
non-trivial for these systems, but remain as key requirements
for scalable quantum computation. While a recent proposal
suggests that addressability might be possible using atom
clusters[16], we demonstrate here a qubit that can be ad-
dressed and tuned via a simple gate voltage. Strong spin-orbit
coupling in InAs has enabled qubits to be realized in dou-
ble quantum dots with distinct electron g-factors[17], but in
silicon the spin-orbit coupling is much smaller[18]. Despite
this, the highly tunable quantum dot presented here allows
us to vary the internal electric ﬁeld by as much as 3 MV/m,
resulting in a Stark shift that can tune the electron spin res-
onance (ESR) frequency by > 8 MHz. Also, the long T ∗
2
available in isotopically enriched silicon results in a narrow
ESR linewidth of 2.4 kHz. Consequently, we can tune the
qubit operation frequency by more than 3000 times the mini-
mum linewidth. These results, together with the inherent scal-
ability of gated quantum dot qubits, open the possibility for
large-scale and gate-voltage addressable qubit systems. Such
systems can utilize existing technology for the manufacture
of metal-oxide-semiconductor ﬁeld-effect-transistors (MOS-
FETs) that constitute todays computer processors.
Figure 1a and 1b show an SEM-image and the schematic
design of the device, fabricated using a multi-level gate-stack
silicon MOS technology[19]. The device is fabricated on an
epitaxially grown, isotopically puriﬁed 28Si epilayer with a
residual concentration of 29Si at 800 ppm[20]. We incorpo-
rated an on-chip transmission line[21] to manipulate the spin-
states of the dot using ESR pulses. The single electron tran-
sistor (SET) adjacent to the quantum dot structure is used as
arXiv:1407.1950v1  [cond-mat.mes-hall]  8 Jul 2014
