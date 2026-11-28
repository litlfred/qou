---
doc_id: arxiv-2005.12667v1
doc_title: "Circuit Quantum Electrodynamics"
section_id: sec-004-a-the-quantum-lc-resonator
section_title: "A The quantum LC resonator"
section_number: null
pages: 4-5
source_pdf: 2005.12667v1.pdf
source_sha256: abb05ed2a9b721fd
toc_source: outline
doc_brief: "Circuit Quantum Electrodynamics — 80 sections: Circuit Quantum Electrodynamics; Contents; I Introduction"
---
An LC oscillator is characterized by its inductance
L and capacitance C or, equivalently, by its angular
frequency ωr = 1/
√
LC and characteristic impedance
Zr =
p
L/C. The total energy of this oscillator is given
by the sum of its charging and inductive energy
HLC = Q2
2C + Φ2
2L,
(1)
where Q is the charge on the capacitor and Φ the ﬂux
threading the inductor, see Fig. 1. Charge is related to cur-
rent, I, from charge conservation by Q(t) =
R t
t0 dt′ I(t′),
and ﬂux to voltage from Faraday’s induction law by
Φ(t) =
R t
t0 dt′ V (t′), where we have assumed that the
voltage and current are zero at an initial time t0, often
taken to be in the distant past (Vool and Devoret, 2017).
It is instructive to rewrite HLC as
HLC = Q2
2C + 1
2Cω2
rΦ2.
(2)
This form emphasizes the analogy of the LC oscillator
with a mechanical oscillator of coordinate Φ, conjugate
momentum Q, and mass C. With this analogy in mind,
quantization proceeds in a manner that should be well
known to the reader: The charge and ﬂux variables are
promoted to non-commuting observables satisfying the
commutation relation
[ˆΦ, ˆQ] = iℏ.
(3)
It is further useful to introduce the standard annihilation
ˆa and creation ˆa† operators of the harmonic oscillator.
With the above mechanical analogy in mind, we choose
these operators as
ˆΦ = Φzpf(ˆa† + ˆa),
ˆQ = iQzpf(ˆa† −ˆa),
(4)
0
−5
0
5
δ/κ
|0
|1
|2
V (Φ) (arb. units)
κ
L
C
Response (arb. units)
ωr
Φ/Φ0
FIG. 1 (Left) Harmonic potential versus ﬂux of the LC circuit
with Φ0 = h/2e the ﬂux quantum. (Right) Response of the
oscillator to an external perturbation as a function of the
detuning δ of the perturbation from the oscillator frequency.
Here κ = ωr/Q, with Q the oscillator’s quality factor, is the
full width at half maximum (FWHM) of the oscillator response.
Equivalently, 1/κ is the average lifetime of the single-photon
state |1⟩before it decays to |0⟩. (Inset) Lumped-element LC
oscillator of inductance L and capacitace C.
with Φzpf
=
p
ℏ/2ωrC
=
p
ℏZr/2 and Qzpf
=
p
ℏωrC/2 =
p
ℏ/2Zr the characteristic magnitude of
the zero-point ﬂuctuations of the ﬂux and the charge, re-
spectively. With these deﬁnitions, the above Hamiltonian
takes the usual form
ˆHLC = ℏωr(ˆa†ˆa + 1/2),
(5)
with eigenstates that satisfy ˆa†ˆa|n⟩= n|n⟩for n =
0, 1, 2, . . . In the rest of this review, we follow the con-
vention of dropping from the Hamiltonian the factor of
1/2 corresponding to zero-point energy. The action of
ˆa† =
p
1/2ℏZr(ˆΦ −iZr ˆQ) is to create a quantized exci-
tation of the ﬂux and charge degrees of freedom of the
oscillator or, equivalently of the magnetic and electric
ﬁelds. In other words, ˆa† creates a photon of frequency
ωr stored in the circuit.
While formally correct, one can wonder if this quanti-
zation procedure is relevant in practice. In other words,
is it possible to operate LC oscillators in a regime where
quantum eﬀects are important? For this to be the case, at
least two conditions must be satisﬁed. First, the oscillator
should be suﬃciently well decoupled from uncontrolled
degrees of freedom such that its energy levels are consid-
erably less broad than their separation. In other words,
we require the oscillator’s quality factor Q = ωr/κ, with
κ the oscillator linewidth or equivalently the photon loss
rate, to be large. An approach to treat the environment
of a quantum system is described in Sec. IV. Because
losses are at the origin of level broadening, superconduc-
tors are ideal to reach the quantum regime. In practice,
most circuit QED devices are made of thin aluminum
ﬁlms evaporated on low-loss dielectric substrates such as
sapphire or high-resistivity silicon wafers. Mainly for its
larger superconducting gap, niobium is sometimes used
in place of aluminum. In addition to internal losses in
the metals forming the LC circuit, care must also be
taken to minimize the eﬀect of coupling to the external
circuitry that is essential for operating the oscillator. As
will be discussed below, large quality factors ranging from
Q ∼103 to 108 can be obtained in the laboratory (Bruno
et al., 2015; Frunzio et al., 2005; Reagor et al., 2016).
Given that your microwave oven has a quality factor
approaching 104 (Vollmer, 2004), it should not come as
a surprise that large Q-factor oscillators can be realized
in state-of-the-art laboratories. Relation to kitchen ap-
pliances, however, stops here with the second condition
requiring that the energy separation ℏωr between adja-
cent eigenstates be larger than thermal energy kBT. Since
1 GHz×h/kB ∼50 mK, the condition ℏωr ≫kBT can be
satisﬁed easily with microwave frequency circuits operated
at ∼10 mK in a dilution refrigerator. These circuits are
therefore operated at temperatures far below the critical
temperature (∼1 −10 K) of the superconducting ﬁlms
from which they are made.
With these two requirements satisﬁed, an oscillator
with a frequency in the microwave range can be operated
in the quantum regime.
This means that the circuit
can be prepared in its quantum-mechanical ground state
|n = 0⟩simply by waiting for a time of the order of a
few photon lifetimes Tκ = 1/κ. It is also crucial to note
that the vacuum ﬂuctuations in such an oscillator can
be made large. For example, taking reasonable values
L ∼0.8 nH and C ∼0.4 pF, corresponding to ωr/2π ∼8
GHz and Zr ∼50 Ω, the ground state is characterized by
vacuum ﬂuctuations of the voltage of variance as large
as ∆V0 = [⟨ˆV 2⟩−⟨ˆV ⟩2]1/2 =
p
ℏωr/2C ∼1 µV, with
ˆV = ˆQ/C. As will be made clear later, this leads to large
electric ﬁeld ﬂuctuations and therefore to large electric-
dipole interactions when coupling to an artiﬁcial atom.
