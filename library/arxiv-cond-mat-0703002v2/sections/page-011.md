---
doc_id: arxiv-cond-mat-0703002v2
doc_title: "Charge insensitive qubit design derived from the Cooper pair box"
section_id: page-011
section_title: "Page 11"
section_number: null
pages: 11-11
source_pdf: 0703002v2.pdf
source_sha256: d46c9a6a9e5a1c09
toc_source: undetermined
doc_brief: "Charge insensitive qubit design derived from the Cooper pair box — 21 sections: Page 1; Page 2; Page 3"
---
particularly interesting for qubit operations and readout.
It is not completely obvious from the outset that the
straddling regime can be occupied without either violat-
ing the dispersive constraint g01/ |∆0| , g01/ |∆0 + α| ≪
1, or losing strong coupling which requires g ≫Γ =
max{κ, γ}. Here, κ and γ denote the cavity and qubit
decay rates, respectively. In the following, using realis-
tic values for the relevant parameters, we demonstrate
that the straddling regime can indeed be accessed in the
strong-coupling and dispersive regime, and that it can
lead to larger overall dispersive shifts χ.
Based on data from a recent experiment [22], decay
rates of the order of Γ/2π = 2 MHz are achievable. This
is much lower than the strong coupling g/2π ≃100 MHz
demonstrated in experiments with the qubit operated at
a transition frequency of ω01/2π ≃7 GHz. We argue that
the charging energy cited in Ref. [22] can be be further
lowered to values of the order of EC/h = 300 MHz.
First, we consider the case of negative detuning,
∆0/2π = −150 MHz, i.e. the cavity frequency is higher
than all transmon transition frequencies.
Assuming a
coupling strength of g01/2π = 20 MHz, the conditions
for strong coupling and the dispersive limit are met,
and we obtain a negative dispersive frequency shift of
χ ≈−1.4 MHz. This should be contrasted with the situ-
ation of positive detuning ∆0/2π = 150 MHz in the strad-
dling regime, i.e. the cavity frequency is located between
the transition frequencies ω01 and ω12. Very remarkably,
this sign change of the detuning leads to an increase of
the dispersive frequency shift to χ = 3.4 MHz. We have
also conﬁrmed the validity of the dispersive straddling
regime by a numerical diagonalization of the full Jaynes-
Cummings Hamiltonian.
IV.
ESTIMATES FOR THE TRANSMON’S
RELAXATION TIME (T1)
We have argued that a main advantage of the trans-
mon as compared to other existing solid-state qubits is
its remarkable insensitivity to charge noise. In this and
the following section, we investigate in detail the sensitiv-
ity of the transmon to various noise channels and discuss
its performance in terms of the projected relaxation and
dephasing times.
A.
Relaxation by spontaneous emission
The fact that the transmon qubit couples to the elec-
tromagnetic ﬁeld inside the transmission line resonator
indicates that radiative decay of the transmon is one in-
evitable relaxation channel. We can estimate the order of
magnitude of the resulting T1 by a simple semi-classical
argument, which agrees with the quantum result from
Fermi’s golden rule. The average power emitted into free
space from an electric dipole with dipole moment d, os-
cillating at angular frequency ω is given by
P =
1
4πǫ0
d2ω4
3c3 ,
(4.1)
see e.g. [41]. We can obtain an estimate for the trans-
mon’s dipole moment from the distance a Cooper pair
travels when tunneling between the two superconducting
islands. In a recent experiment approaching the trans-
mon limit [22], this distance is of the order of L ∼15 µm.
Hence, as an estimate for the dipole moment we obtain
d = 2eL.
As a result, the decay time for the excited
transmon level due to emission of radiation is given by
T rad
1
= ℏω01/P = 12πǫ0ℏc3
d2ω3
01
.
(4.2)
For a realistic qubit frequency ω01/2π = 8 GHz this leads
to relaxation times of the order of 0.3 ms and a corre-
sponding Q factor of 107.
B.
The Purcell Eﬀect
When a system is placed inside a resonator, its spon-
taneous emission rate is altered.
This eﬀect is known
as the Purcell eﬀect [42]. It has been observed in mi-
crowave cavities using Rydberg atoms [43], and recently
also in electrical circuits [23]. For the transmon coupled
to a transmission line resonator, the same eﬀect will oc-
cur and each transmon level will experience a diﬀerent
change to its spontaneous relaxation rate. In this section
we compute these rates.
The simplest way to obtain estimates for the decay
rates is to apply Fermi’s golden rule to the Hamiltonian
that describes the interaction of the resonator with its
bath. This Hamiltonian is
Hκ = ℏ
X
k
λk
h
ˆb†
kˆa + ˆa†ˆbk
i
(4.3)
where ˆbk and ˆb†
k are the bath operators for mode k, and
λk determines the coupling strength of the resonator to
this bath mode. Using Fermi’s golden rule and perform-
ing a continuum limit, the rate for a transition from an
eigenstate | i ⟩of the Hamiltonian (3.6) to the ﬁnal state
| f ⟩is
γ(f,i)
κ
= 2π
ℏp(ωk)
⟨1k, f | ℏ
X
k′
λk′
h
ˆb†
k′ˆa + ˆa†ˆbk′
i
| 0, i ⟩

2
,
(4.4)
here exempliﬁed for the case of the loss of one photon
with energy ℏωk = Ei −Ef to the bath.
The reser-
voir’s density of states at energy ℏωk is denoted by p(ωk).
Deﬁning κ = 2πℏp(ωk)|λk|2, this can be written as
γ(f,i)
κ
= κ |⟨f | ˆa | i ⟩|2 .
(4.5)
