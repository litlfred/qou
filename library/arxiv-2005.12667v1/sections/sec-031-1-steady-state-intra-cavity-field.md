---
doc_id: arxiv-2005.12667v1
doc_title: "Circuit Quantum Electrodynamics"
section_id: sec-031-1-steady-state-intra-cavity-field
section_title: "Steady-state intra-cavity field"
section_number: 1
pages: 29-31
source_pdf: 2005.12667v1.pdf
source_sha256: abb05ed2a9b721fd
toc_source: outline
doc_brief: "Circuit Quantum Electrodynamics — 80 sections: Circuit Quantum Electrodynamics; Contents; I Introduction"
---
As discussed in Sec. III.C, in the dispersive regime the
transmon-resonator Hamiltonian is well approximated by
ˆHdisp ≈ℏ(ωr + χˆσz) ˆa†ˆa + ℏωq
2 ˆσz.
(107)
To simplify the discussion, here we have truncated the
transmon Hamiltonian to its ﬁrst two levels, absorbed
Lamb shifts in the system frequencies, and neglected a
transmon-induced nonlinearity of the cavity [Ka appear-
ing in Eq. (50)]. As made clear by the ﬁrst term of the
above expression, in the dispersive regime, the resonator
frequency becomes qubit-state dependent: If the qubit
is in |g⟩then ⟨ˆσz⟩= −1 and the resonator frequency is
ωr −χ. On the other hand, if the qubit is in |e⟩, ⟨ˆσz⟩= 1
and ωr is pulled to ωr + χ. In this situation, driving the
cavity results in a qubit-state dependent coherent state,
|αg,e⟩. Thus, if the qubit is initialized in the superpo-
sition cg|g⟩+ ce|e⟩, the system evolves to an entangled
qubit-resonator state of the form
cg|g, αg⟩+ ce|e, αe⟩.
(108)
To interpret this expression, let us recall the paradigm
of the Stern-Gerlach experiment. There, an atom passes
through a magnet and the ﬁeld gradient applies a spin-
dependent force to the atom that entangles the spin state
of the atom with the momentum state of the atom (which
in turn determines where the atom lands on the detector).
The experiment is usually described as measuring the
spin of the atom, but in fact it only measures the ﬁnal
P(x)
Signal
Vacuum
noise
(a)
a
b
c
(b)
(c)
(d)
0
5
10
15
20
2χ/κ
0
0.2
0.4
0.6
0.8
1.0
SNR/2ϵ

τm/(κ/2)
x
-2
-1
1
2
p
-1.0
-0.5
x
-2
-1
1
2
αg
αe
0.2
0.4
Error
x
p
p-0.4
0.4
-1
0
1
-2
-1
0
FIG. 18 (a) Path in phase space leading up to steady-state
of the intra-cavity pointer states αg and αe for 2χ/κ = 1, a
measurement drive at the bare cavity frequency with an ampli-
tude leading to one measurement photon at steady-state, and
assuming inﬁnite qubit relaxation time. (top). Corresponding
marginals along x with the signal, noise and error deﬁned
in the text (bottom). The circles of radius 1/
√
2 represent
vacuum noise. (b) Path in phase space for 2χ/κ = 10 and (c)
2χ/κ = 0.2. (d) Signal-to-noise ratio as a function of 2χ/κ for
an integration time τm/κ = 200 (dark blue) and τm/κ = 10
(light blue). The maximum of the SNR at short integration
time is shifted away from 2χ/κ. The letters correspond to the
ratio 2χ/κ of the three previous panels.
position of that atom on the detector. However, since the
spin and position are entangled, we can uniquely infer
the spin from the position, provided there is no overlap
in the ﬁnal position distributions for the two spin states.
In this case we have eﬀectively performed a projective
measurement of the spin.
By analogy, if the spin-dependent coherent states of
the microwave ﬁeld, αe,g, can be resolved by heterodyne
detection, then they act as pointer states in the qubit
measurement. Moreover, since ˆHdisp commutes with the
observable that is measured, ˆσz, this is a QND (quantum
non-demolition) measurement (Braginsky et al., 1980)
(in contrast to the Stern-Gerlach measurement which is
destructive). Note that for a system initially in a superpo-
sition of eigenstates of the measurement operator, a QND
measurement does in fact change the state by randomly
collapsing it onto one of the measurement eigenstates.
The true test of ‘QNDness’ is that subsequent measure-
ment results are not random but simply reproduce the
ﬁrst measurement result.
The objective in a qubit measurement is to maximize
the readout ﬁdelity in the shortest possible measurement
time. To see how this goal can be reached, it is useful to
ﬁrst evaluate more precisely the evolution of the intra-
cavity ﬁeld under such a measurement. The intra-cavity
ﬁeld is obtained from the Langevin equation Eq. (75)
with ˆHS = ˆHdisp and by taking into account the cavity
drive as discussed in Sec. IV.F. Doing so, we ﬁnd that the
complex ﬁeld amplitude ⟨ˆa⟩σ = ασ given that the qubit
is in state σ = {g, e} satisﬁes
˙αe(t) = −iε(t) −(δr + χ)αe(t) −καe(t)/2,
(109a)
˙αg(t) = −iε(t) −(δr −χ)αg(t) −καg(t)/2,
(109b)
with δr = ωr −ωd the detuning of the measurement
drive to the bare cavity frequency. The time evolution
of these two cavity ﬁelds in phase space are illustrated
for three diﬀerent values of 2χ/κ by dashed gray lines in
Fig. 18(a-c).
Focusing for the moment on the steady-state ( ˙ασ = 0)
response
αs
e/g =
−ε
(δr ± χ) −iκ/2,
(110)
with + for e and −for g, results in the steady-state
intra-cavity quadratures
⟨ˆX⟩2
e/g =
ε(δr ± χ)
(δr ± χ)2 + (κ/2)2 ,
(111a)
⟨ˆP⟩2
e/g =
εκ/2
(δr ± χ)2 + (κ/2)2 .
(111b)
When driving the cavity at its bare frequency, δr = 0,
information about the qubit is only contained in the X
quadrature, see Fig. 18(a-c).
It is also useful to deﬁne the steady-state amplitude
As
e/g =
q
⟨ˆX⟩2
e/g + ⟨ˆP⟩2
e/g =
2ε
p
(κ/2)2 + (δr ± χ)2
(112)
and phase
φs
e/g = arctan
 
⟨ˆX⟩e/g
⟨ˆP⟩e/g
!
= arctan
δr ± χ
κ/2

.
(113)
These two quantities are plotted in Fig. 19. As could
already have been expected from the form of ˆHdisp, a
coherent tone of frequency ωr ± χ on the resonator is
largely transmitted if the qubit is in the ground (excited)
state, and mostly reﬂected if the qubit is in the excited
(ground) state. Alternatively, driving the resonator at its
bare frequency ωr leads to a diﬀerent phase accumulation
for the transmitted signal depending on the state of the
qubit. In particular, on resonance with the bare resonator,
δr = 0, the phase shift of the signal associated to the two
qubit states is simply ± arctan(2χ/κ). As a result, in
the dispersive regime, measuring the amplitude and/or
the phase of the transmitted or reﬂected signal from the
Transmission (arb. units)
Phase shift (degrees)
Frequency
ωr −χ ωr + χ
ωq
∆
|g
|e
90
−
90
45
−45
0
FIG. 19 Resonator transmission (dashed lines) and corre-
sponding phase shifts (full lines) for the two qubit states
(blue: ground; red: excited). When driving the resonator close
to its pulled frequencies, the resonator response strongly de-
pends on the state of the qubit. Adapted from (Blais et al.,
2007).
resonator reveals information about the qubit state (Blais
et al., 2004). On the other hand, when driving the res-
onator at the qubit frequency, for example, to realize a
logical gate discussed further in Sec. VII.A, the phase
shift of the resonator ﬁeld only negligibly depends on
the qubit state. This results in negligible entanglement
between the resonator, and consequently on negligible
measurement-induced dephasing on the qubit.
It is very important to note that for purposes of sim-
pliﬁcation, all of the above discussion has been couched
in terms of the amplitude and phase of the oscillating
electric ﬁeld internal to the microwave resonator. In prac-
tice, we can typically only measure the ﬁeld externally
in the transmission line(s) coupled to the resonator. The
relation between the two is the subject of input-output
theory discussed in Sec. IV and Appendix C. The main
ideas can be summarized rather simply.
Consider an
asymmetric cavity with one port strongly coupled to the
environment and one port weakly coupled. If driven from
the weak port, nearly all of the information about the
state of the qubit is in the ﬁeld radiated by the cavity
into the strongly coupled port. The same is true if the
cavity is driven from the strongly coupled side, but now
the output ﬁeld is a superposition of the directly reﬂected
drive plus the ﬁeld radiated by the cavity. If the drive
frequency is swept across the cavity resonance, the signal
undergoes a phase shift of π in the former case and 2π
in the latter. This aﬀects the sensitivity of the output
ﬁeld to the dispersive shift induced by the qubit. If the
cavity is symmetric, then half the information about the
state of the qubit appears at each output port so this
conﬁguration is ineﬃcient. Further details can be found
in (Clerk et al., 2010).
