---
doc_id: arxiv-cond-mat-0407325v1
doc_title: "arXiv:cond-mat/0407325v1 [cond-mat.mes-hall] 13 Jul 2004"
section_id: page-001
section_title: "Page 1"
section_number: null
pages: 1-1
source_pdf: 0407325v1.pdf
source_sha256: 0ec28195e5ddb1cd
toc_source: undetermined
doc_brief: "arXiv:cond-mat/0407325v1 [cond-mat.mes-hall] 13 Jul 2004 — 8 sections: Page 1; Page 2; Page 3"
---
arXiv:cond-mat/0407325v1  [cond-mat.mes-hall]  13 Jul 2004
Circuit Quantum Electrodynamics:
Coherent Coupling of a Single Photon to a Cooper Pair Box
A. Wallraﬀ, D. Schuster, A. Blais, L. Frunzio, R.-S. Huang,∗J. Majer, S. Kumar, S. M. Girvin, and R. J. Schoelkopf
Departments of Applied Physics and Physics, Yale University, New Haven, CT 06520
(Dated: December 2, 2024, accepted for publication in Nature (London))
Under appropriate conditions, superconducting electronic circuits behave quantum mechanically,
with properties that can be designed and controlled at will. We have realized an experiment in which
a superconducting two-level system, playing the role of an artiﬁcial atom, is strongly coupled to a
single photon stored in an on-chip cavity. We show that the atom-photon coupling in this circuit
can be made strong enough for coherent eﬀects to dominate over dissipation, even in a solid state
environment. This new regime of matter light interaction in a circuit can be exploited for quantum
information processing and quantum communication. It may also lead to new approaches for single
photon generation and detection.
The interaction of matter and light is one of the fun-
damental processes occurring in nature. One of its most
elementary forms is realized when a single atom interacts
with a single photon. Reaching this regime has been a
major focus of research in atomic physics and quantum
optics1 for more than a decade and has created the ﬁeld of
cavity quantum electrodynamics2 (CQED). In this article
we show for the ﬁrst time that this regime can be realized
in a solid state system, where we have experimentally
observed the coherent interaction of a superconducting
two-level system with a single microwave photon. This
new paradigm of circuit quantum electrodynamics may
open many new possibilities for studying the strong in-
teraction of light and matter.
In atomic cavity QED an isolated atom with electric
dipole moment d interacts with the vacuum state electric
ﬁeld E0 of a cavity. The quantum nature of the electro-
magnetic ﬁeld gives rise to coherent oscillations of a single
excitation between the atom and the cavity at the vac-
uum Rabi frequency νRabi = 2dE0/h, which can be ob-
served experimentally when νRabi exceeds the rates of re-
laxation and decoherence of both the atom and the ﬁeld.
This eﬀect has been observed both in the time domain us-
ing large dipole moment Rydberg atoms in 3D microwave
cavities3 and spectroscopically using alkali atoms in very
small optical cavities with large vacuum ﬁelds4,5.
Our experimental implementation of cavity quantum
electrodynamics in a circuit consists of a fully electrically
controllable superconducting quantum two-level system,
the Cooper pair box6, coupled to a single mode of the
quantized radiation ﬁeld in an on-chip cavity formed by
a superconducting transmission line resonator. Coher-
ent quantum eﬀects have been recently observed in sev-
eral superconducting circuits7,8,9,10,11,12, making these
systems well suited for use as quantum bits (qubits)
for quantum information processing13,14.
Of these su-
perconducting qubits, the Cooper pair box is especially
well suited for cavity QED because of its large eﬀec-
tive electric dipole moment d, which can be made more
than 104 times larger than in an alkali atom in the
ground state and still 10 times larger than in a typi-
cal Rydberg atom.
In addition, the small size of the
quasi one-dimensional transmission line cavity used in
our experiments generates a large vacuum electric ﬁeld
E0. As suggested in our earlier theoretical study15, the
simultaneous combination of large dipole moment and
large ﬁeld strength in our implementation is ideal for
reaching the strong coupling limit of cavity QED in a
circuit.
Other solid state analogs of strong coupling
cavity QED have been envisaged by many authors in
superconducting16,17,18,19,20,21,22,23, semiconducting24,25
and even micro-mechanical systems26,27.
First steps
towards realizing such a regime have been made for
semiconductors24,28,29. Our experiments constitute the
ﬁrst experimental observation of strong coupling cavity
QED with a single artiﬁcial atom and a single photon in
a solid state system.
I.
THE CAVITY QED CIRCUIT
The on-chip cavity is realized as a distributed transmis-
sion line resonator patterned into a thin superconducting
ﬁlm deposited on the surface of a silicon chip. The quasi-
one-dimensional coplanar waveguide resonator30 consists
of a narrow center conductor of length l and two nearby
lateral ground planes, see Fig. 1a. Its full wave resonance
occurs at a frequency of νr = 6.04 GHz. Close to its res-
onance frequency ωr = 2πνr = 1/
√
LC the resonator can
be modelled as a parallel combination of a capacitor C
and an inductor L (a resistor R can be omitted since the
internal losses are small). This simple resonant circuit
behaves as a harmonic oscillator described by the Hamil-
tonian Hr = ¯hωr(a†a + 1/2), where a† (a) is the creation
(annihilation) operator for a single photon in the electro-
magnetic ﬁeld and ⟨a†a⟩= ⟨bn⟩= n is the average photon
number. Cooling such a resonator down to temperatures
well below T ⋆= ¯hωr/kB ≈300 mK, the average pho-
ton number n can be made very small. At our operating
temperatures of T < 100 mK the thermal occupancy is
n < 0.06, so the resonator is near its quantum ground
state. The vacuum ﬂuctuation energy stored in the res-
onator in the ground state gives rise to an eﬀective rms
voltage of Vrms =
p
¯hωr/2C ≈1 µV on its center conduc-
