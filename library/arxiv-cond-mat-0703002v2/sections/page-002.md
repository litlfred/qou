---
doc_id: arxiv-cond-mat-0703002v2
doc_title: "Charge insensitive qubit design derived from the Cooper pair box"
section_id: page-002
section_title: "Page 2"
section_number: null
pages: 2-2
source_pdf: 0703002v2.pdf
source_sha256: d46c9a6a9e5a1c09
toc_source: undetermined
doc_brief: "Charge insensitive qubit design derived from the Cooper pair box — 21 sections: Page 1; Page 2; Page 3"
---
CPB, one can greatly reduce charge noise sensitivity in
the qubit while only sacriﬁcing a small amount of anhar-
monicity. In fact, the charge dispersion can be so strongly
suppressed that the qubit becomes practically insensitive
to charge. This eliminates the need for individual electro-
static gates and tuning to a charge sweet spot, and avoids
the susceptibility to quasiparticle poisoning, which both
beneﬁt the scaling to larger numbers of qubits. Amaz-
ingly, the transmon can at the same time increase the
strength of electrical coupling between qubits, or between
a qubit and a transmission line cavity serving as a bus.
Although the transmon has an EJ/EC ratio in between
that of typical charge qubits and typical phase qubits, it
is important to emphasize that the transmon is very dif-
ferent from both the CPB and phase qubits, including
the capacitively shunted phase qubit proposed recently
by Steﬀen et al. [17]. In the transmon, it is the natural
anharmonicity of the cosine potential which allows qubit
operations, whereas in the phase qubit, the EJ/EC ratio
is so large that the required anharmonicity can only be
restored by driving a current I very close to IC through
the system, creating a washboard potential, see Refs. [5],
[6] and [7] for recent reviews. The device presented in
Ref. [17] operated at an energy ratio of EJ/EC ∼2×104,
whereas the transmon will typically involve ratios of the
order of several tens up to several hundreds and is op-
erated without the need for any dc connections to the
rest of the circuit.
Thus, the transmon is a new type
of superconducting qubit that should ﬁx the main weak-
ness of the CPB by featuring an exponential gain in the
insensitivity to charge noise. The favorable insensitivity
of CPBs to other noise sources such as critical current
and ﬂux noise is maintained (and further improved) in
the transmon system, rendering it a very promising can-
didate for the next generation of qubits (see Table I). A
complementary proposal for using a capacitor to modify
the EJ/EC ratio in superconducting ﬂux qubits is put
forward in Ref. [18].
The outline of the paper is as follows. In Section II A,
we introduce the transmon and its eﬀective quantum
circuit. The solution of the corresponding Schr¨odinger
equation and an analysis of its asymptotics enable a
quantitative discussion of the charge dispersion and the
anharmonicity in Sections II B and II C, respectively.
Section II E provides additional information about the
ﬂux degree of freedom in the split transmon, and the
role of asymmetry in the two Josephson junctions. The
circuit quantum electrodynamics (circuit-QED) physics
[19] of the transmon is investigated in Section III, where
we show that despite the smallness of the charge dis-
persion, the transmon is expected to reach the strong-
coupling limit of circuit QED. That is, we show that
even though the transmon energy levels are insensitive
to low frequency voltages, transitions between levels can
strongly be driven by resonant radiation. We discuss in
detail the modiﬁcations of the dispersive limit and the
Purcell eﬀect due to the increased EJ/EC ratio.
The
subsequent Sections IV and V are devoted to the investi-
FIG. 1: (Color online) (a) Eﬀective circuit diagram of the
transmon qubit. The two Josephson junctions (with capaci-
tance and Josephson energy CJ and EJ) are shunted by an
additional large capacitance CB, matched by a comparably
large gate capacitance Cg.
(b) Simpliﬁed schematic of the
transmon device design (not to scale), which consists of a tra-
ditional split Cooper-pair box, shunted by a short (L ∼λ/20)
section of twin-lead transmission line, formed by extending
the superconducting islands of the qubit. This short section
of line can be well approximated as a lumped-element capac-
itor, leading to the increase in the capacitances Cg1, Cg2 and
C′
B and hence in the eﬀective capacitances CB and Cg in the
circuit.
gation of noise in the transmon system and its projected
eﬀect on relaxation (T1) and dephasing (T2) times. We
conclude our paper with a summary and a comprehensive
comparison of the transmon with existing superconduct-
ing qubits in Section VI.
II.
FROM THE COOPER PAIR BOX TO THE
TRANSMON
A.
Model
In close resemblance to the ordinary CPB (see e.g.
Ref. [6]), the transmon consists of two superconduct-
ing islands coupled through two Josephson junctions,
but isolated from the rest of the circuitry.
This dc-
SQUID setup allows for the tuning of the Josephson en-
ergy EJ = EJ,max |cos(πΦ/Φ0)| by means of an external
magnetic ﬂux Φ. For simplicity, we initially assume that
both junctions are identical. (The discussion of the gen-
eral case including junction asymmetry is postponed un-
til Section II E.) Schematics of the device design and the
eﬀective quantum circuit for the transmon are depicted
in Fig. 1.
As usual, the eﬀective oﬀset charge ng of the device,
measured in units of the Cooper pair charge 2e, is con-
