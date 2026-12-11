---
doc_id: arxiv-2005.12667v1
doc_title: "Circuit Quantum Electrodynamics"
section_id: sec-050-a-direct-capacitive-coupling
section_title: "a Direct capacitive coupling"
section_number: null
pages: 44-46
source_pdf: 2005.12667v1.pdf
source_sha256: abb05ed2a9b721fd
toc_source: outline
doc_brief: "Circuit Quantum Electrodynamics — 80 sections: Circuit Quantum Electrodynamics; Contents; I Introduction"
---
One of the conceptually sim-
plest ways to realize two-qubit gates is through direct
capacitive coupling between the qubits, see Fig. 29(a). In
analogy with Eq. (32), the Hamiltonian describing this
situation reads
ˆH = ˆHq1 + ˆHq2 + ℏJ(ˆb†
1ˆb2 + ˆb1ˆb†
2),
(133)
where ˆHqi = ℏωqiˆb†
iˆbi −ECi(ˆb†
i)2ˆb2
i /2 is the Hamiltonian
of the ith transmon and ˆbi the corresponding annihilation
Qubit 1
Q1
Qubit 2
Coupler
g1
g2 Q2
C
Qubit 1
Qubit 2
g1
g2
Q1
Q2
C
J
Tunable
qubit 1
Tunable
qubit 2
Q1
Q2
Tunable
qubit 1
Tunable
qubit 2
Coupler
g1
g2
Q1
Q2
C
(a)
(b)
(c)
(d)
FIG. 29
Schematic illustration of some of the two-qubit gate schemes discussed in the text. Exchange interaction between two
qubits (a) from direct capacitive coupling or (b) mediated by a coupler such as a bus resonator. The qubits are tuned in and
out of resonance with each other to activate and deactivate the interaction, respectively. (c) All-microwave gates activated by
microwave drives on the qubits and/or a coupler such as a bus resonator. In this scheme, the qubits can have a ﬁxed frequency.
(d) Parametric gates involving modulating a system parameter, such a tunable coupler. Inspired from Yan et al. (2018).
operator. The interaction amplitude J takes the form
ℏJ = 2EC1EC2
ECc
 EJ1
2EC1
× EJ2
2EC2
1/4
,
(134)
with EJi and ECi the transmon Josephson and charg-
ing energies, and ECc = e2/2Cc the charging energy of
the coupling capacitance labelled Cc. This beam-splitter
Hamiltonian describes the coherent exchange of an exci-
tation between the two qubits. In the two-level approxi-
mation, assuming tuned to resonance qubits, ωq1 = ωq2,
and moving to a frame rotating at the qubit frequency,
Eq. (133) takes the familiar form
ˆH′ = ℏJ(ˆσ+1ˆσ−2 + ˆσ−1ˆσ+2).
(135)
Evolution under this Hamiltonian for a time π/(4J) leads
to an entangling
√
iSWAP gate which, up to single-
qubit rotations, is equivalent to a controlled NOT gate
(CNOT) (Loss and DiVincenzo, 1998).
As already mentioned, to precisely control the evolution
under ˆH′ and therefore the gate time, it is essential to be
able to vary the qubit-qubit interaction with a large on/oﬀ
ratio. There are essentially two approaches to realizing
this. The most straightforward way is to tune the qubits
in resonance to perform a two-qubit gate, and to strongly
detune them to stop the coherent exchange induced by
ˆH′ (Bialczak et al., 2010; Blais et al., 2003; Dewes et al.,
2012). Indeed, for J/∆12 ≪1 where ∆12 = ωq1 −ωq2
is the detuning between the two qubits, the coherent ex-
change J is suppressed and can be dropped from Eq. (133)
under the RWA. A more careful analysis following the
same arguments and approach used to describe the dis-
persive regime (cf. Sec. III.C) shows that, to second order
in J/∆12, a residual qubit-qubit interaction of the form
(J2/∆12)ˆσz1ˆσz2 remains. This unwanted interaction in
the oﬀstate of the gate leads to a conditional phase ac-
cumulation on the qubits. As a result, the on-oﬀratio
of this direct coupling gate is estimated to be ∼∆12/J.
In practice, this ratio cannot be made arbitrarily small
because increasing the detuning of one pair of qubits in
a multi-qubit architecture might lead to accidental reso-
nance with a third qubit. This direct coupling approach
was implemented by Barends et al. (2014) using frequency
tunable transmons with a coupling J/2π = 30 MHz and
an on/oﬀratio of 100. We note that the unwanted phase
accumulation due to the residual ˆσz1ˆσz2 can in principle
be eliminated using refocusing techniques borrowed from
nuclear magnetic resonance (Slichter, 1990).
Another approach to turn on and oﬀthe swap interac-
tion is to make the J coupling itself tunable in time. This
is conceptually simple, but requires more complex cou-
pling circuitry typically involving ﬂux-tunable elements
that can open additional decoherence channels for the
qubits. One advantage is, however, that tuning a coupler
rather than qubit transition frequencies helps in reducing
the frequency crowding problem. This approach is used,
for example, by (Chen et al., 2014) where two transmon
qubits are coupled via a ﬂux-tunable inductive coupler.
In this way, it was possible to realize an on/oﬀratio of
1000, with a maximum coupling of 100 MHz correspond-
ing to a
√
iSWAP gate in 2.5 ns. A simpler approach
based on a frequency tunable transmon qubit acting as
coupler, as suggested in Yan et al. (2018), was also used
to tune qubit-qubit coupling from 5 MHz to −40 MHz
going through zero coupling with a gate time of ∼12 ns
and a gate inﬁdelity of ∼0.5% (Arute et al., 2019).
