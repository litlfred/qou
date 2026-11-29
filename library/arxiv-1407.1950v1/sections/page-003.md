---
doc_id: arxiv-1407.1950v1
doc_title: "An addressable quantum dot qubit with fault-tolerant control ﬁdelity"
section_id: page-003
section_title: "Page 3"
section_number: null
pages: 3-3
source_pdf: 1407.1950v1.pdf
source_sha256: f2aea089fbe26a6a
toc_source: undetermined
doc_brief: "An addressable quantum dot qubit with fault-tolerant control ﬁdelity — 10 sections: Page 1; Page 2; Page 3"
---
FIG. 2: Electron spin resonance (ESR) and Rabi oscillations. a Pulsing scheme for qubit control and readout. The Zeeman-split electron
spin levels are plunged to an energy EP using gate G4 and ESR pulses are applied to rotate the spin on the Bloch sphere. Subsequently, the
electron levels are increased to straddle the Fermi energy of the reservoir R, enabling spin readout. After readout the qubit is automatically
initialized in the spin-down state. b Electron spin-up fraction f↑as a function of the microwave burst duration τp, with PESR = 5 dBm. c
Electron spin-up fraction f↑as a function of ESR frequency around the resonance frequency, ν0 = 39.1408 GHz, with τp = 8.56 µs (corre-
sponding to the peak of the 3rd Rabi oscillation). d Color map of measured spin-up fraction f↑, showing Rabi oscillations as a function of
τp for different microwave detuning frequencies. Inset: Corresponding calculated Rabi oscillations. All data in b-d is ﬁtted by assuming no
decay in time and using f↑= AΩ2/Ω2
R sin2(ΩRτ/2), with Ωand ΩR the Rabi and total Rabi frequency, respectively. The visibility A = 0.7,
determined from the experimental data.
cay of the Ramsey coherence fringes. To remove the effects of
this noise we have applied a Hahn-echo technique, where a πx
pulse is applied exactly in between two πx/2 pulses - see Fig.
3b. From this we measure a spin coherence time T H
2
= 1.2
ms. The Hahn echo amplitude decays with an exponent η =
2.2, indicating that the dominant source of decoherence is 1/f
noise. We can further increase the coherence time by applying
a CPMG sequence, where a series of πy pulses are applied to
refocus the signal. Figure 3c shows an echo decay obtained
by applying 500 πy pulses, with a resulting coherence time
of T CP MG
2
= 28 ms. We now turn to the qubit ﬁdelities (see
the Supplementary Information for full details). The measure-
ment ﬁdelity FM = 92% and initialization ﬁdelity FI = 95 %
are primarily limited by broadening in the electron reservoir.
We have characterized the control ﬁdelity of the qubit via ran-
domized benchmarking[25] on Clifford gates, shown in Fig.
4. In this protocol, the ﬁdelity of an individual Clifford gate
is obtained by interleaving it with random Clifford gates and
measuring the decay with increasing sequence length. The
protocol ends with a ﬁnal random recovery Clifford, such that
the outcome is either spin up or spin down. A reference se-
quence without interleaved gates is performed to observe the
decay due to the random Cliffords. By analyzing the data we
ﬁnd an average control ﬁdelity of FC = 99.59%, with all gates
having an error rate below the 1% tolerance requirement for
quantum error correction using surface codes[8]. We note that
the decay is slightly non-exponential, indicating dependent er-
rors from a dephasing limited ﬁdelity, which can possibly be
removed by using composite and shaped pulse sequences, as
routinely employed in NMR experiments.
The vertical electric ﬁeld Fz in our quantum dot can be
tuned over a large range by increasing the voltage on G4,
while reducing the voltage on C to maintain an electron oc-
cupancy of N = 1. Recent experiments on silicon dots have
observed an anticrossing of the spin and valley states (see in-
set to Fig. 5a) due to spin-orbit coupling, which occurs in
a small energy window of neV to µeV, depending on the in-
terface roughness[26, 27]. Using a recently developed hot-
spot spin relaxation technique[26] we have measured (Fig.
S5) the magnitude of the valley splitting Evs as a function
of gate voltage (Fig.
5a) and ﬁnd a linear dependence of
Evs upon Fz that differs by only 12% from a device reported
