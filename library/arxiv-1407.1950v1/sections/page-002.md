---
doc_id: arxiv-1407.1950v1
doc_title: "An addressable quantum dot qubit with fault-tolerant control ﬁdelity"
section_id: page-002
section_title: "Page 2"
section_number: null
pages: 2-2
source_pdf: 1407.1950v1.pdf
source_sha256: f2aea089fbe26a6a
toc_source: undetermined
doc_brief: "An addressable quantum dot qubit with fault-tolerant control ﬁdelity — 10 sections: Page 1; Page 2; Page 3"
---
FIG. 1:
Silicon quantum dot qubit with SET readout and on-chip microwave spin control. a SEM colored image and b schematic
diagram of the device. The quantum dot structure (labels C and G) can be operated as a single or double quantum dot by appropriate biasing
of gate electrodes G1-G4. The conﬁnement gate C runs underneath the gates G2-G4 and conﬁnes the quantum dot on all sides except on
the reservoir side. Here, we operate the system in the single quantum dot mode, with the dot deﬁned under G4 and tunnel coupled via G3 to
the reservoir R. This provides maximum ﬂexibility and the largest readout signal, as the dot is then closest to the SET (labels ST, LB and
RB). c Charge stability diagram. The SET is used as charge detector and a feedback loop is included to obtain maximum sensitivity. A square
pulse of 40 mV peak-to-peak at 174 Hz is applied to G4. Grey-scale indicates the excess electron occupancy (δN) in the dot for each charge
addition. d By changing the voltage on G4, we can load and empty the quantum dot, performing spin readout in a single-shot measurement via
energy-selective tunneling. All measurements were performed in a dilution refrigerator with base temperature T ≈50 mK and a dc magnetic
ﬁeld B0 = 1.4 T.
a sensor to monitor the electron occupancy within the quan-
tum dot, as previously reported[22]. The stability diagram for
the quantum dot (Fig. 1c) is obtained by combining charge
sensing with a feedback loop to keep maximum sensitivity
and gate pulsing. The depletion of the last electron in the
dot is observed in Fig. 1c, with no further charge transitions
for VG4 < 1.6 V. In Fig. 1d, we show typical examples of
single-shot spin readout measurements for the last electron,
using spin-to-energy conversion[23]. Further details of the
spin readout measurements are provided in the Supplemen-
tary Information. All qubit spin statistics have been obtained
via this method.
To control and read the qubit state we make use of a two-
level pulse sequence as shown in Fig. 2a. The tunnel coupling
between dot and reservoir is tuned using the barrier gate G3 to
yield a tunnel time t ≈100 µs during the read phase. There is
almost no coupling in the control phase because the Zeeman-
split spin states are plunged well below the Fermi level in the
reservoir. We apply microwave pulses to the on-chip trans-
mission line to create an ac magnetic ﬁeld B1 which drives
transitions between the spin-down and spin-up states of the
quantum dot[24]. When B = 1.400 T, we ﬁnd the resonance
frequency ν0 = (g∗µB/h)Bdc ≈39.1408 GHz, resulting in
g∗= 1.998. The qubit demonstrates coherent oscillations
that coincide with f↑= AΩ2/Ω2
R sin2(ΩRτ/2), describing
a qubit without decay and a visibility of A = 0.7.
Figure
2b shows sinusoidal Rabi oscillations obtained by varying the
pulse length τp and Fig. 2c shows the oscillations while vary-
ing the frequency νESR. Conﬁrmation that these are Rabi os-
cillations follows from the dependence fRabi ∝B1 ∝P 1/2
ESR
(see inset Fig. 2c), where PESR is the applied microwave
source power and also from the increase in the Rabi frequency
for non-zero detuning frequency (see Fig. 2d).
When the detuning frequency is non-zero, coherent oscilla-
tions known as Ramsey fringes arise when the spin is pointing
in the x−y plane of the Bloch sphere. We detect these fringes
by applying two π/2-pulses separated by a delay time τ, fol-
lowed by readout of the spin state. The resulting oscillations
are shown in Fig. 3a and we extract a characteristic decay
time T ∗
2 = 120 µs. The corresponding linewidth 1/πT ∗
2 = 2.6
kHz is close to the smallest measured ESR peak width δν =
(2.4 ± 0.2) kHz measured at PESR = -20 dBm (see Fig. S2).
Slow environmental changes between individual single-shot
readout events are one of the main factors leading to the de-
