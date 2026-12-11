---
doc_id: arxiv-2005.12667v1
doc_title: "Circuit Quantum Electrodynamics"
section_id: sec-051-b-resonator-mediated-coupling
section_title: "b Resonator mediated coupling"
section_number: null
pages: 46-47
source_pdf: 2005.12667v1.pdf
source_sha256: abb05ed2a9b721fd
toc_source: outline
doc_brief: "Circuit Quantum Electrodynamics — 80 sections: Circuit Quantum Electrodynamics; Contents; I Introduction"
---
An alternative to the
above approach is to use a resonator as a quantum
bus mediating interactions between two qubits, see
Fig. 29(b) (Blais et al., 2007, 2004; Majer et al., 2007). An
advantage compared to direct coupling is that the qubits
do not have to be fabricated in close proximity to each
other. With the qubits coupled to the same resonator,
and in the absence of any direct coupling between the
qubits, the Hamiltonian describing this situation is
ˆH = ˆHq1 + ˆHq2 + ℏωrˆa†ˆa +
2
X
i=1
ℏgi(ˆa†ˆbi + ˆaˆb†
i).
(136)
One way to make use of this pairwise interaction is, as-
suming the resonator to be in the vacuum state, to ﬁrst
tune one of the two qubits in resonance with the resonator
for half a vacuum Rabi oscillation cycle, swapping an ex-
citation from the qubit to the resonator, before tuning it
back out of resonance. The second qubit is then tuned
in resonance mapping the excitation from the resonator
to the second qubit (Sillanp¨a¨a et al., 2007). While this
sequence of operations can swap the quantum state of the
ﬁrst qubit to the second, clearly demonstrating the role
of the resonator as a quantum bus, it does not correspond
to an entangling two-qubit gate.
Alternatively, a two-qubit gate can be performed by
only virtually populating the resonator mode by work-
ing in the dispersive regime where both qubits are far
detuned from the resonator (Blais et al., 2007, 2004; Ma-
jer et al., 2007). Building on the results of Sec. III.C,
in this situation the eﬀective qubit-qubit interaction is
revealed by using the approximate dispersive transforma-
tion ˆU = exp
hP
i
gi
∆i

ˆa†ˆbi −ˆaˆb†
i
i
on Eq. (136). Making
use of the Baker-Campbell-Hausdorﬀexpansion Eq. (B2)
to second order in gi/∆i, we ﬁnd
ˆH′ = ˆH′
q1 + ˆH′
q2 + ℏJ(ˆb†
1ˆb2 + ˆb1ˆb†
2)
+ ℏ˜ωrˆa†ˆa +
2
X
i=1
ℏχabiˆa†ˆaˆb†
iˆbi
+
X
i̸=j
ℏΞijˆb†
iˆbi

ˆb†
jˆbi + ˆb†
iˆbj

,
(137)
with H′
qi ≃ℏ˜ωqiˆb†
iˆbi −ECi
2 (ˆb†
i)2ˆb2
i the transmon Hamilto-
nians, χabi ≃−2ECig2
i /∆2
i a cross-Kerr coupling between
the resonator and the ith qubit. The frequencies ˜ωqi and
˜ωr include the Lamb shift. The last line can be understood
as an excitation number dependent exchange interaction
with Ξij = ECigigj/(2∆i∆j). Since this term is much
smaller than the J-coupling it can typically be neglected.
Note that we have not included a self-Kerr term of order
χabi on the resonator. This term is of no practical con-
sequences in the dispersive regime where the resonator
is only virtually populated.
The resonator-induced J
|0, 0, 0
|0, 1, 0
|1, 0, 0
|1, 1, 0
|2, 0, 0
|0, 2, 0
15
16
17
18
15
16
17
18
Frequency (GHz)
10
12
14
16
18
Second qubit frequency (GHz)
5
6
7
8
9
10
Frequency (GHz)
2g
2J
ζ
FIG. 30
Spectrum of two transmon qubits coupled to a com-
mon resonator as a function of the frequency of the second
qubit in the (a) 2-excitation and (b) 1-excitation manifold.
The full lines are obtained by numerical diagonalization of
Eq. (136) in the charge basis with 5 transmon levels and 5 res-
onator levels, and with parameters adapted from DiCarlo et al.
(2009): EJ1(2)/h = 28.48(42.34) GHz, EC1(2)/h = 317(297)
MHz and g1(2)/2π = 199(190) MHz. In the one-excitation
manifold, both the 2g anticrossing of the ﬁrst qubit with the
resonator and the 2J anticrossing of the two qubits are vis-
ible. In the two-excitation manifold, the 11-02 anticrossing
of magnitude ζ can be seen. Notice the change in horizon-
tal scale between the two panels. The states are labelled as
|1st qubit, 2nd qubit, resonator⟩. The dashed light blue lines
are guides to the eye following the bare frequency of the ﬁrst
qubit.
coupling in ˆH′ takes the form
J = g1g2
2
 1
∆1 + 1
∆2

(138)
and reveals itself in the frequency domain by an anticross-
ing of size 2J between the qubit states |01⟩and |10⟩. This
is illustrated in Fig. 30(b) which shows the eigenenergies
of the Hamiltonian Eq. (136) in the 1-excitation manifold.
In this ﬁgure, the frequency of qubit 1 is swept while that
of qubit 2 is kept constant at ∼8 GHz with the resonator
at ∼7 GHz. From left to right, we ﬁrst see the vacuum
Rabi splitting of size 2g at ωq1 = ωr, followed by a smaller
anticrossing of size 2J at the qubit-qubit resonance. It is
worth mentioning that the above expression for J is only
valid for single-mode oscillators and is renormalized in the
presence of multiple modes (Filipp et al., 2011; Solgun
et al., 2019).
To understand the consequence of the J-coupling in
the time domain, it is useful to note that, if the resonator
is initially in the vacuum state, it will remain in that
state under the inﬂuence of ˆH′.
In other words, the
resonator is only virtually populated by its dispersive
interaction with the qubits. For this reason, with the
resonator initialized in the vacuum state, the second line
of Eq. (137) can for all practical purposes be ignored and
we are back to the form of the direct coupling Hamiltonian
of Eq. (133). Consequently, when both qubits are tuned
in resonance with each other, but still dispersive with
respect to the resonator, the latter acts as a quantum bus
mediating interactions between the qubits. An entangling
gate can thus be performed in the same way as with direct
capacitive coupling, either by tuning the qubits in and out
of resonance with each other (Majer et al., 2007) or by
making the couplings gi tunable (Gambetta et al., 2011a;
Srinivasan et al., 2011).
