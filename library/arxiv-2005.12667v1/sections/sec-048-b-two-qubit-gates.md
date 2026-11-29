---
doc_id: arxiv-2005.12667v1
doc_title: "Circuit Quantum Electrodynamics"
section_id: sec-048-b-two-qubit-gates
section_title: "B Two-qubit gates"
section_number: null
pages: 44-44
source_pdf: 2005.12667v1.pdf
source_sha256: abb05ed2a9b721fd
toc_source: outline
doc_brief: "Circuit Quantum Electrodynamics — 80 sections: Circuit Quantum Electrodynamics; Contents; I Introduction"
---
Two-qubit gates are generally more challenging to re-
alize than single-qubit gates.
Error rates for current
two-qubit gates are typically around one to a few per-
cent, which is an order of magnitude higher than those
of single-qubit gates. Recent experiments are, however,
closing this gap (Foxen et al., 2020). Improving two-qubit
gate ﬁdelities at short gate times is a very active area
of research, and a wide variety of approaches have been
developed. A key challenge in realizing two-qubit gates is
the ability to rapidly turn interactions on and oﬀ. While
for single-qubit gates this is done by simply turning on
and oﬀa microwave drive, two-qubit gates require turn-
ing on a coherent qubit-qubit interaction for a ﬁxed time.
Achieving large on/oﬀratios is far more challenging in
this situation.
Broadly speaking, one can divide two-qubit gates into
diﬀerent categories depending on how the qubit-qubit in-
teraction is activated. The main approaches discussed in
the following are illustrated schematically in Fig. 29. An
important distinction between these diﬀerent schemes is
whether they rely on frequency-tunable qubits or not. Fre-
quency tunability is convenient because it can be used to
controllably tune qubits into resonance with one another
qubit or with a resonator. Using ﬂux-tunable transmons
has led to some of the fastest and highest ﬁdelity two-
qubit gates to date, see Fig. 29(a,b) (Arute et al., 2019;
Barends et al., 2014; Chen et al., 2014). However, as men-
tioned previously this leads to additional qubit dephasing
due to ﬂux noise. An alternative are all-microwave gates
which only use microwave drives, either on the qubits
or on a coupler bus such as a resonator, to activate an
eﬀective qubit-qubit interaction, see Fig. 29(c). Finally,
yet another category of gates are parametric gates where
a system parameter is modulated in time at a frequency
which bridges an energy gap between the states of two
qubits. Parametric gates can be all-microwave but, in
some instances, involve modulating system frequencies
using external magnetic ﬂux, see Fig. 29(d).
