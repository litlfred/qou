---
doc_id: arxiv-2005.12667v1
doc_title: "Circuit Quantum Electrodynamics"
section_id: sec-041-3-strong-coupling-regime
section_title: "Strong coupling regime"
section_number: 3
pages: 36-38
source_pdf: 2005.12667v1.pdf
source_sha256: abb05ed2a9b721fd
toc_source: outline
doc_brief: "Circuit Quantum Electrodynamics — 80 sections: Circuit Quantum Electrodynamics; Contents; I Introduction"
---
We now turn to the case where the coupling strength
overwhelms the qubit and cavity decay rates, g > κ, γ2.
In this regime, light-matter interaction is strong enough
for a single quantum to be coherently exchanged between
the electromagnetic ﬁeld and the qubit before it is ir-
reversibly lost to the environment. In other words, at
resonance ∆= 0 the splitting 2g between the two dressed
eigenstates {|g, 1⟩, |e, 0⟩} of Eq. (121) is larger than their
linewidth κ/2 + γ2 and can be resolved spectroscopically.
We note that, with the eigenstates being half-photon and
half-qubit8, the above expression for the dressed-state
linewidth is simply the average of the cavity and of the
qubit linewitdh (Haroche, 1992). Figure 20(f) shows cav-
ity transmission for (κ, γ1, γϕ)/g = (0.1, 0.1, 0) and at low
excitation power such that, on average, there is signiﬁ-
cantly less than one photon in the cavity. The resulting
doublet of peaks located at ωr ± g is the direct signature
of the dressed-states {|g, 1⟩, |e, 0⟩} and is known as the
vacuum Rabi splitting. The observation of this doublet is
the hallmark of the strong coupling regime.
The ﬁrst observation of this feature in cavity QED
with a single atom and a single photon was reported
by (Thompson et al., 1992). In this experiment, the num-
ber of atoms in the cavity was not well controlled and it
could only be determined that there was on average one
atom in interaction with the cavity ﬁeld. This distinction
is important because, in the presence of N atoms, the
collective interaction strength is g
√
N and the observed
splitting correspondingly larger (Fink et al., 2009; Tavis
and Cummings, 1968). Atom number ﬂuctuation is obvi-
ously not a problem in circuit QED and, with the very
strong coupling and relatively small linewidths that can
routinely be experimentally achieved, reaching the strong
coupling regime is not particularly challenging in this
system. In fact, the very ﬁrst circuit QED experiment
of Wallraﬀet al. (2004) reported the observation of a
clear vacuum Rabi splitting with 2g/(κ/2 + γ2) ∼10, see
Fig. 21(a). This ﬁrst demonstration used a charge qubit
which, by construction, has a much smaller coupling g
than typical transmon qubits. As a result, more recent
experiments with transmon qubits can display ratios of
peak separation to linewidth in the several hundred, see
Fig. 21(b) (Schoelkopf and Girvin, 2008).
8 According to some authors, these dressed states should therefore
be referred to as quton and phobit (Schuster, 2007).
Probe frequency (GHz)
Probe frequency (GHz)
Transmission
Transmission
6.02
6.03
6.04
6.05
6.06
6.07
0
0.1
0.08
0.06
0.04
0.02
0.12
0.08
0.04
0.00
7.05
6.95
6.85
6.75
(a)
(b)
FIG. 21
(a) Transmission-line resonator transmission versus
probe frequency in the ﬁrst observation of vacuum Rabi split-
ting in circuit QED (full blue line). The qubit is a Cooper
pair box qubit with EJ/h ≈8 GHz and EC/h ≈5.2 GHz. The
full red line is a calculated spectra with 2g/2π ≈11.6 MHz,
κ/2π ≈0.8 MHz and γ2/2π ≈0.7 MHz. As a reference, the
dashed light blue line is the measured transmission with the
qubit strongly detuned from the resonator. Adapted from
Wallraﬀet al. (2004). (b) Resonator transmission with a trans-
mon qubit. The vacuum Rabi splitting is even more resolved
with 2g/2π = 350 MHz, κ/2π ∼800 kHz and γ2/2π ∼200
kHz. Notice the change in probe frequency range from panel
(a). Adapted from Schoelkopf and Girvin (2008).
Figure 22 shows the qubit-oscillator spectrum as a
function of probe frequency, as above, but now also as a
function of the qubit frequency allowing to see the full
qubit-resonator avoided crossing. The horizontal dashed
line corresponds to the bare cavity frequency while the
diagonal dashed line is the bare qubit frequency. The
vacuum Rabi splitting of Fig. 20(f) is obtained from a
linecut (dotted vertical line) at resonance between the
bare qubit frequency ωq and the bare cavity frequency ωr.
Because it is the cavity that is probed here, the response
is larger when the dressed-states are mostly cavity-like
and disappears away from the cavity frequency where the
cavity no longer responds to the probe (Haroche, 1992).
It is interesting to note that the splitting predicted by
Eq. (124) for the transmitted homodyne signal is in fact
smaller than 2g in the presence of ﬁnite relaxation and
dephasing. Although not signiﬁcant in circuit QED with
transmon qubits, this correction can become important in
systems such as charge qubits in quantum dots that are
not very deep in the strong coupling regime. We also note
that the observed splitting can be smaller when measured
in reﬂection rather than in transmission.
Rather than spectroscopic measurements, strong light-
|⟨ˆa⟩|2
4600
4800
5000
5200
5400
Qubit frequency (MHz)
4900
5000
5100
Probe frequency (MHz)
0.005
0.010
0.015
0.020
0.025
0.030
ωq
ωr
FIG. 22
Vacuum Rabi splitting revealed in numerical simula-
tions of the cavity transmission A2 = |⟨ˆa⟩|2 as a function of
probe frequency and qubit transition frequency for the same
parameters as in Fig. 20(f) The bare cavity and qubit fre-
quencies are indicated by the horizontal and diagonal dashed
lines, respectively. The vacuum Rabi splitting of Fig. 20(f)
is obtained at resonance (ωr = ωq) along the vertical dotted
line.
matter coupling can also be displayed in time-resolved
measurements (Brune et al., 1996). Starting from the
qubit-oscillator ground state, this can be done, for exam-
ple, by ﬁrst pulsing the qubit to its ﬁrst excited state and
then bringing it on resonance with the cavity. As illus-
trated in Fig. 20(e), this results in oscillations in the qubit
and cavity populations at the vacuum Rabi frequency 2g.
Time-resolved vacuum Rabi oscillations in circuit QED
were ﬁrst performed with a ﬂux qubit coupled to a discrete
LC oscillator realized in the bias circuitry of the device
(Johansson et al., 2006). This experiment was followed
by a similar observation with a phase qubit coupled to a
coplanar waveguide resonator (Hofheinz et al., 2008).
In the limit of weak excitation power which we have
considered so far, the coupled qubit-oscillator system is
indistinguishable from two coupled classical linear oscil-
lators.
As a result, while the dressed-states that are
probed in these experiments are entangled, the observa-
tion of an avoided crossing cannot be taken as a conclusive
demonstration that the oscillator ﬁeld is quantized or of
qubit-oscillator entanglement. Indeed, a vacuum Rabi
splitting can be interpreted as the familiar normal mode
splitting of two coupled classical oscillators.
A clear signature of the quantum nature of the system
can, however, be obtained by probing the √n dependence
of the spacing of the higher excited states of the Jaynes-
Cummings ladder already discussed in Sec. III.B. This
dependence results from the matrix element of the opera-
tor ˆa and is consequently linked to the quantum nature of
the ﬁeld (Carmichael et al., 1996). Experimentally, these
transitions can be accessed in several ways including by
two-tone spectroscopy (Fink et al., 2008), by increasing
the probe tone power (Bishop et al., 2009), or by increas-
ing the system temperature (Fink et al., 2010). The light
blue line in Fig. 20(f) shows cavity transmission with a
thermal photon number of ¯nκ = 0.35 rather than ¯nκ = 0
√
2g
2
2g
|g, 1
|g, 2
|e, 0
|e, 1
|g, 0
FIG. 23
Ground state and ﬁrst two doublets of the Jaynes-
Cummings ladder. The dark blue arrows correspond to the
transitions that are probed in a vacuum Rabi experiment. The
transitions illustrated with light blue arrows lead to additional
peaks at transition frequencies lying inside of the vacuum Rabi
doublet at elevated temperature or increased probe power. On
the other hand, the matrix element associated with the red
transitions would lead to response at transition frequencies
outside of the vacuum Rabi doublet. Those transition are,
however, suppressed and are not observed (Rau et al., 2004).
(dark blue line). At this more elevated temperature, ad-
ditional pairs of peaks with smaller separation are now
observed in addition to the original peaks separated by
2g. As illustrated in Fig. 23, these additional structures
are due to multi-photon transitions and their √n scaling
reveal the anharmonicity of the Jaynes-Cummings ladder.
Interestingly, the matrix elements of transitions that lie
outside of the original vacuum Rabi splitting peaks are
suppressed and these transitions are therefore not ob-
served, see the red arrow in Fig. 23 (Rau et al., 2004). We
also note that, at much larger power or at elevated tem-
perature, the system undergoes a quantum-to-classical
transition and a single peak at the resonator frequency
ωr is observed (Fink et al., 2010). In short, the impact
of the qubit on the system is washed away in the corre-
spondence limit. This is to be expected from the form of
the Jaynes-Cummings Hamiltonian Eq. (34) where the
qubit-cavity coupling ℏg(ˆa†ˆσ−+ ˆaˆσ+) with its √n scaling
is overwhelmed by the free cavity Hamiltonian ℏωrˆa†ˆa
which scales as n. This is the same mechanism that leads
to the high-power readout discussed in Sec. V.C.3.
Beyond this spectroscopic evidence, the quantum na-
ture of the ﬁeld and qubit-oscillator entanglement was
also demonstrated in a number of experiments directly
measuring the joint density matrix of the dressed states.
For example, Eichler et al. (2012b) have achieved this
by creating one of the entangled states {|g, 1⟩, |e, 0⟩} in
a time-resolved vacuum Rabi oscillation experiment and,
subsequently, measuring the qubit state in a dispersive
measurement and the photon state using a linear detec-
tion method (Eichler et al., 2012a). A range of experi-
ments used the ability to create entanglement between
a qubit and a photon through the resonant interaction
with a resonator, e.g. in the context of quantum computa-
tion (Mariantoni et al., 2011b), for entangling resonator
modes (Mariantoni et al., 2011a), and transferring quan-
tum states (Sillanp¨a¨a et al., 2007).
