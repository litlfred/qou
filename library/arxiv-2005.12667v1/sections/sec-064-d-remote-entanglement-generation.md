---
doc_id: arxiv-2005.12667v1
doc_title: "Circuit Quantum Electrodynamics"
section_id: sec-064-d-remote-entanglement-generation
section_title: "D Remote Entanglement Generation"
section_number: null
pages: 58-59
source_pdf: 2005.12667v1.pdf
source_sha256: abb05ed2a9b721fd
toc_source: outline
doc_brief: "Circuit Quantum Electrodynamics — 80 sections: Circuit Quantum Electrodynamics; Contents; I Introduction"
---
Several approaches to entangle nearby qubits have been
discussed in Sec. VII. In some instances it can, however,
be useful to prepare entangled states of qubits separated
by larger distances.
Together with protocols such as
quantum teleportation, entanglement between distant
quantum nodes can be the basis of a ‘quantum internet’
(Kimble, 2008). Because optical photons can travel for rel-
atively long distances in room temperature optical ﬁber
while preserving their quantum coherence, this vision
appears easier to realize at optical than at microwave fre-
quencies. Nevertheless, given that superconducting cables
at millikelvin temperatures have similar losses per meter
as optical ﬁbers (Kurpiers et al., 2017), there is no reason
to believe that complex networks of superconductor-based
quantum nodes cannot be realized. One application of
this type of network is a modular quantum computer
architecture where the nodes are relatively small-scale
error-corrected quantum computers connected by quan-
tum links (Chou et al., 2018; Monroe et al., 2014).
One approach to entangle qubits fabricated in distant
cavities relies on entanglement by measurement, which
is easy to understand in the case of two qubits coupled
to the same cavity. Assuming the qubits to have the
same dispersive shift χ due to coupling to the cavity, the
dispersive Hamiltonian in a doubly rotating frame takes
the form
H = χ(ˆσz1 + ˆσz2)ˆa†ˆa.
(164)
Crucially, the cavity pull associated with odd-parity states
{|01⟩, |10⟩} is zero while it is ±2χ for the even-parity states
{|00⟩, |11⟩}. As a result, for χ ≫κ, a tone at the bare
cavity frequency leads to a large cavity ﬁeld displacement
for the even-parity subspace. On the other hand, the
displacement is small or negligible for the odd-parity sub-
space. Starting with a uniform unentangled superposition
of the states of the qubits, homodyne detection therefore
stochastically collapses the system to one of these sub-
spaces thereby preparing an entangled state of the two
qubits (Lalumi`ere et al., 2010), an idea that was realized
experimentally (Rist`e et al., 2013).
The same concept was used by Roch et al. (2014) to
entangle two transmon qubits coupled to two 3D cavities
separated by more than a meter of coaxial cable. There,
the measurement tone transmitted through the ﬁrst cav-
ity is sent to the second cavity, only after which it is
measured by homodyne detection. In this experiment,
losses between the two cavities – mainly due to the pres-
ence of a circulator preventing any reﬂection from the
second cavity back to the ﬁrst cavity – as well as ﬁnite
detection eﬃciency was the main limit to the acheivable
concurrence, a measure of entanglement, to 0.35.
While the above protocol probabilistically entangles a
pair of qubits, a more powerful but also more experimen-
tally challenging approach allows, in principle, to realize
this in a fully deterministic fashion (Cirac et al., 1997).
Developed in the context of cavity QED, this scheme
relies on mapping the state of an atom strongly coupled
to a cavity to a propagating photon. By choosing its wave
packet to be time-symmetric, the photon is absorbed with
unit probability by a second cavity also containing an
atom. In this way, it is possible to exchange a quantum
state between the two cavities. Importantly, this protocol
relies on having a unidirectional channel between the cav-
ities such that no signal can propagate from the second to
the ﬁrst cavity. At microwave frequencies, this is achieved
by inserting a circulator between the cavities. By ﬁrst
entangling the emitter qubit to a partner qubit located
in the same cavity, the quantum-state transfer protocol
can be used to entangle the two nodes.
Variations on this more direct approach to entangle
remote nodes have been implemented in circuit QED (Ax-
line et al., 2018; Campagne-Ibarcq et al., 2018; Kurpiers
et al., 2018). All three experiments rely on producing
time-symmetric propagating photons by using the interac-
tion between a transmon qubit and cavity mode. Multiple
approaches to shape and catch propagating photons have
been developed in circuit QED. For example, Wenner et al.
(2014) used a transmission-line resonator with a tunable
input port to catch a shaped microwave pulse with over
99% probability. Time-reversal-symmetric photons have
been created by Srinivasan et al. (2014) using 3-island
transmon qubits (Gambetta et al., 2011a; Srinivasan et al.,
2011) in which the coupling to a microwave resonator is
controlled in time so as to shape the mode function of
spontaneously emitted photons.
In a similar fashion,
shaped single photons can be generated by modulating
the boundary condition of a semi-inﬁnite transmission line
using a SQUID (Forn-D´ıaz et al., 2017) which eﬀectively
controls the spontaneous emission rate of a qubit coupled
to the line and emitting the photon.
Alternatively, the remote entanglement generation ex-
periment of Kurpiers et al. (2018) rather relies on a
microwave-induced amplitude- and phase-tunable cou-
pling between the qubit-resonator |f0⟩and |g1⟩states,
akin to the fg-ge gate already mentioned in Sec. VII.B.3
(Zeytino˘glu et al., 2015). Exciting the qubit to its |f⟩
state followed by a π-pulse on the f0 −g1 transition
transfers the qubit excitation to a single resonator photon
which is emitted as a propagating photon. This single-
photon wave packet can be shaped to be time-symmetric
by tailoring the envelope of the f0 −g1 pulse (Pechal
et al., 2014). By inducing the reverse process with a time-
reversed pulse on a second resonator also containing a
transmon, the itinerant photon is absorbed by this second
transmon. In this way, an arbitrary quantum state can
be transferred with a probability of 98.1% between the
two cavities separated by 0.9 m of coaxial line bisected by
a circulator (Kurpiers et al., 2018). By rather preparing
the emitter qubit in a (|e⟩+ |f⟩)/
√
2 superposition, the
same protocol deterministically prepares an entangled
state of the two transmons with a ﬁdelity of 78.9% at a
rate of 50 kHz (Kurpiers et al., 2018). The experiments
of Axline et al. (2018) and Campagne-Ibarcq et al. (2018)
reported similar Bell-state ﬁdelities using diﬀerent ap-
proaches to prepare time-symmetric propagating photons
(Pfaﬀet al., 2017). The ﬁdelity reported by the three
experiments suﬀered from the presence of a circulator
bisecting the nearly one meter-long coaxial cable sepa-
rating the two nodes. Replacing the lossy commercial
circulator by an on-chip quantum-limited version could
improve the ﬁdelity (Chapman et al., 2017; Kamal et al.,
2011; Metelmann and Clerk, 2015). By taking advantage
of the multimode nature of a meter long transmission line,
it was also possible to deterministically entangle remote
qubits without the need of a circulator. In this way, a
bidirectional communication channel between the nodes
is established and deterministic Bell pair production with
79.3% ﬁdelity has been reported (Leung et al., 2019).
