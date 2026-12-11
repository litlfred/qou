---
doc_id: arxiv-cond-mat-0703002v2
doc_title: "Charge insensitive qubit design derived from the Cooper pair box"
section_id: page-017
section_title: "Page 17"
section_number: null
pages: 17-17
source_pdf: 0703002v2.pdf
source_sha256: d46c9a6a9e5a1c09
toc_source: undetermined
doc_brief: "Charge insensitive qubit design derived from the Cooper pair box — 21 sections: Page 1; Page 2; Page 3"
---
Noise source
transmon
CPB
EJ/EC = 85
EJ/EC = 1
dephasing
1/f amplitude
T2 [ns]
T2 [ns]
charge
A = 10−4 −10−3e [51]
400,000
1,000∗
ﬂux
A = 10−6 −10−5Φ0 [52, 54]
3,600,000∗
1,000,000∗
crit. current
A = 10−7 −10−6I0 [53]
35,000
17,000
TABLE I: Comparison of dephasing times for the transmon and Cooper pair box qubits. Contributions to T2 are theoretical
predictions based on Section V. Entries in bold face mark the dominant noise channel. For the CPB second-order charge noise
at the sweet spot is most likely limiting the performance of the qubit. In contrast, for the transmon dephasing is suppressed
to an extent that coherence times should be limited by relaxation (T1) processes only. All times are given in ns, which is close
to the clock cycle used in experiments. Typical qubit frequencies are of the order of 1–10 GHz, pulse durations usually range
between 1 and 10 ns.
∗These values are are evaluated at a sweet spot (i.e. second-order noise).
improvement of the CPB qubit, which provides its un-
derlying quantum circuit.
The realization of the vision of quantum computing de-
pends crucially on the design of physical systems which
satisfy the DiVincenzo criteria [55], in particular the re-
quirements of suﬃciently long coherence time and scala-
bility. Remarkably, the transmon should oﬀer signiﬁcant
improvements with respect to both of these requirements:
(i) we predict a strong improvement of insensitivity with
respect to charge noise in comparison to the CPB, see
Table I; (ii) the drastically improved charge insensitivity
should make locking to the charge degeneracy point un-
necessary, thus simplifying the setup of multi-qubit sys-
tems signiﬁcantly.
As we have shown, the key to the
favorable properties of the transmon lies in the combi-
nation of exponential decrease of the charge dispersion,
the slow power-law decay of the anharmonicity, and the
realization of strong coupling to the transmission line res-
onator. In addition, the dispersive regime of the coupled
system is described by an ac-Stark shift Hamiltonian in
complete analogy to the regular CPB, allowing for the
transfer of control and readout protocols from the CPB
to the transmon system.
The eﬀort to reduce the noise susceptibility in solid-
state qubits based on Josephson junctions has lead to a
variety of diﬀerent qubit types. Usually, these designs
achieve a noise suppression in one particular channel,
oftentimes accompanied by a tradeoﬀwith respect to
noise in other channels.
Flux qubits [10, 11] operate
at EJ/EC ratios similar to those of the transmon, i.e.
EJ/EC ≈102 −103. Accordingly, ﬂux qubits reach an
insensitivity to charge noise comparable to the transmon.
However, ﬂux qubits will typically show a signiﬁcantly
larger susceptibility to ﬂux noise, especially when oper-
ated away from the ﬂux sweet spot. Phase qubits [12]
trade in a slight increase in critical-current noise sensi-
tivity for a drastic suppression of charge noise. Recent
devices using inductive coupling to establish a current
bias [17] may also face increased ﬂux sensitivity.
Remarkably, the transmon achieves its exponential
insensitivity to 1/f charge noise without incurring a
penalty in the form of increased sensitivity to either
ﬂux or critical-current noise. This advantage can be il-
lustrated by comparing the transmon to the traditional
CPB, as shown in Table I. As discussed above, the trans-
mon is in fact comparatively less sensitive to ﬂux and
critical-current noise than the CPB. In fact, even without
any reduction in the canonical 1/f noise intensities, we
predict that a transmon qubit operated at the ﬂux sweet
spot should be limited only by the eﬀects of relaxation.
In conclusion, we are conﬁdent that the transmon will be-
long to a new generation of superconducting qubits with
signiﬁcantly improved coherence times and scalability.
Acknowledgments
We would like to thank Robert Willett for useful in-
put on surface acoustic waves, and Patrice Bertet, Hans
Mooij, John Martinis, Luigi Frunzio, and Blake Johnson
for valuable discussions. This work was supported in part
by Yale University via a Quantum Information and Meso-
scopic Physics Fellowship (JK and AAH), by the Depart-
ment of Defense (TMY), by NSERC, FQRNT and CIAR
(AB), by NSA under ARO contract number W911NF-
05-1-0365, and the NSF under grants ITR-0325580 and
DMR-0603369.
APPENDIX A: FULL NETWORK ANALYSIS
For completeness, we describe the modeling of the
transmon device starting from an analysis of the full
capacitance network [56].
This network is depicted in
Fig. 12(a). It is based on the capacitances between the
various conducting islands, see Fig. 12(b). For a minimal
model, we take into account the two ground planes and
center pin of the transmission line resonator as well as the
two islands connected through the Josephson junctions.
In the actual device, the dc bias is supplied via an addi-
tional capacitance to the center pin. For simplicity, we
restrict our network to ﬁve islands in Fig. 12, consider-
