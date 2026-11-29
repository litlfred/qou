---
doc_id: arxiv-2005.12667v1
doc_title: "Circuit Quantum Electrodynamics"
section_id: sec-043-1-qubit-spectroscopy
section_title: "Qubit Spectroscopy"
section_number: 1
pages: 38-39
source_pdf: 2005.12667v1.pdf
source_sha256: abb05ed2a9b721fd
toc_source: outline
doc_brief: "Circuit Quantum Electrodynamics — 80 sections: Circuit Quantum Electrodynamics; Contents; I Introduction"
---
To simplify the discussion, we ﬁrst consider spectro-
scopically probing the qubit assuming that the oscillator
remains in its vacuum state. This is done by applying a
coherent ﬁeld of amplitude αd and frequency ωd to the
qubit, either via a dedicated voltage gate on the qubit or
to the input port of the resonator. Ignoring the resonator
−10
0
10
δq/2π (MHz)
−40
−30
−10
0
−20
phase, φ (deg)
0.0
0.5
1.0
0.0
0.2
0.4
Pe
1
0
0
2
(ΩR/2π)2 (MHz2)
(ΩR/2π)2 (MHz2)
(b)
(c)
(a)
γq/2π (MHz)
FIG. 24 Power broadening of the qubit line. (a) Excited qubit
population (left vertical axis) and phase (right vertical axis)
as a function of the drive detuning δq for the Rabi amplitudes
ΩR/2π = 0.1 MHz (light blue), 0.5 MHz (blue) and 1 MHz
(dark blue). The phase is obtained from φ = arctan(2χ⟨ˆσz⟩/2),
with 2χ/κ = 1. (b) Excited qubit population and phase at
δq = 0 and as a function of Ω2
R. The horizontal dashed gray
line corresponds to qubit saturation, Pe = 1/2. (c) Qubit
linewidth as a function of Ω2
R. All three panels have been
obtained from numerical simulations of the dispersive qubit
master equation with γ1/2π = 0.1 MHz and γϕ/2π = 0.1 MHz,
to the exception of the dashed blue lines in panels (b) and
(c) that correspond to the analytical expressions found in the
text.
for the moment, this situation is described by the Hamil-
tonian δqˆσz/2 + ΩRˆσx/2, where δq = (ωq + χ) −ωd is
the detuning between the Lamb-shifted qubit transition
frequency and the drive frequency, and ΩR ∝αd is the
Rabi frequency. Under this Hamiltonian and using the
master equation Eq. (79) projected on two levels of the
qubit, the steady-state probability Pe = (⟨ˆσz⟩s + 1)/2 for
the qubit to be in its excited state (or, equivalently, the
probability to be in the ground state, Pg) is found to be
(Abragam, 1961)
Pe = 1 −Pg = 1
2
Ω2
R
γ1γ2 + δ2qγ1/γ2 + Ω2
R
.
(127)
The Lorantzian lineshape of Pe as a function of the drive
frequency is illustrated in Fig. 24(a).
In the limit of
strong qubit drive, i.e. large Rabi frequency ΩR, the
steady-state qubit population reaches saturation with
Pe = Pg = 1/2, see Fig. 24(b). Moreover, as the power
increases, the full width at half maximum (FWHM) of
the qubit lineshape evolves from the bare qubit linewidth
given by γq = 2γ2 to 2
p
1/T 2
2 + Ω2
RT1/T2, something that
is known as power broadening and which is illustrated in
Fig. 24(c). In practice, the unbroadenend dephasing rate
γ2 can be determined from spectroscopic measurements
by extrapolating to zero spectroscopy tone power the
linear dependence of ν2
HWHM. This quantity can also be
determined in the time domain from a Ramsey fringe
experiment (Vion et al., 2002a).9
In typical optical spectroscopy of atoms in a gas, one
directly measures the absorption of photons by the gas
as a function of the frequency of the photons. In circuit
QED, one typically performs quantum jump spectroscopy
by measuring the probability that an applied microwave
drive places the qubit into its excited state. The variation
in qubit population with qubit drive can be measured
by monitoring the change in response of the cavity to
the spectroscopy drive. As discussed in Sec. V.C, this is
realized using two-tone spectroscopy by measuring the
cavity transmission, or reﬂection, of an additional drive
of frequency close to ωr. In the literature, this second
drive is often referred to as the probe or measurement
tone, while the spectroscopy drive is also known as the
pump tone. As shown by Eq. (113), the phase of the
transmitted probe tone is related to the qubit population.
In particular, with the probe tone at the bare cavity
frequency and in the weak dispersive limit χ ≪κ, this
phase is simply proportional to the qubit population,
φs = arctan(2χ⟨ˆσz⟩s/2) ≈2χ⟨ˆσz⟩s/κ. Monitoring φs as
a function of the spectroscopy tone frequency therefore
directly reveals the Lorentzian qubit lineshape (Schuster
et al., 2005).
