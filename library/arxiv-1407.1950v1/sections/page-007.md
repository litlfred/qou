---
doc_id: arxiv-1407.1950v1
doc_title: "An addressable quantum dot qubit with fault-tolerant control ﬁdelity"
section_id: page-007
section_title: "Page 7"
section_number: null
pages: 7-7
source_pdf: 1407.1950v1.pdf
source_sha256: f2aea089fbe26a6a
toc_source: undetermined
doc_brief: "An addressable quantum dot qubit with fault-tolerant control ﬁdelity — 10 sections: Page 1; Page 2; Page 3"
---
Supplementary Information
An addressable quantum dot qubit with fault-tolerant control ﬁdelity
Experimental methods
The device is fabricated on an epitaxially grown, isotopi-
cally puriﬁed 28Si epilayer with a residual concentration of
800 ppm of 29Si[20]. Using a multi-level gate-stack silicon
MOS technology[19], three layers of Al-gates are fabricated
with a thickness of 25, 50 and 80 nm, separated by thermally
grown AlO.
The measurements were conducted in a dilution refrigera-
tor with base temperature Tbath ≈50 mK. DC voltages were
applied using battery-powered voltages sources and added
through resistive voltage dividers/combiners to voltage pulses
using an arbitrary waveform generator (LeCroy ArbStudio
1104). Filters were included for slow and fast lines (10Hz to
80MHz). ESR pulses were delivered by an Agilent E8257D
microwave analog signal generator and a 3dBm attenuator at
the 4K plate. The stability diagram is obtained using a double
lock-in technique (Stanford Research Systems SR830) with
dynamic voltage compensation[22].
All our qubit statistics are based on counting the spin states
of the quantum dot, which is operated with an occupancy of
one electron (N = 1). Each data point represents the average
of 500 up to 10000 single shot read outs, taken in 5 to 200
sweeps to compensate for small drifts.
1. Device structure
Figure 1a of the main text shows an SEM-image of the de-
vice. The device can be separated into four parts: the ESR line
(purple), the SET (brown), the quantum dot structure (green
and red) and the electron reservoir (red). The quantum dot
structure is deﬁned by gates C and G1-4. Here, we operate
the device in the single quantum dot regime, with the quan-
tum dot formed under G4. The conﬁnement gate C surrounds
gate G4. This allows us to change the gate voltage on one
of the two gates and compensate with the other gate, thereby
keeping the same electron occupancy while tuning the electric
ﬁeld (i.e. the size of the dot). In the single quantum dot mode,
G2 and G1 are set to a high potential, such that a continuous
2-DEG is formed underneath these gates and the reservoir, R.
The SET is used to measure charge transitions between the
quantum dot and the reservoir and the ESR line is used to cre-
ate an ac magnetic ﬁeld to rotate the spin of the electron in the
quantum dot.
2. Single-Shot Readout
The readout of the spin state of the quantum dot is per-
formed using a spin to energy conversion[23] method. In this
scheme, the readout is performed with the spin-up level above
the Fermi energy EF of the reservoir, and the spin-down level
below EF . At this bias position, only a spin-up electron can
tunnel out from the dot to the reservoir, followed by the tun-
neling into the dot of a spin-down electron. In Fig. S1 we
show a 2D-map of the SET readout signal ISET obtained by
applying a 3-level pulse sequence (load, read and empty) to
gate G4. The white tail, ≈100 µs after the load pulse, corre-
sponds to spin-dependent tunneling. Individual traces of the
0
1
2
3
4
-1.5
-1.0
-0.5
0.0
0.5
1.0
1.5
 
Read level (mV)
Time (ms)
I
(nA)
SET
0.3    0.2    0.1     0
FIG. 6:
Single-shot readout of the last electron. 2D color map
showing the SET readout signal ISET when a 3-pulse sequence ap-
plied to G4, consisting of a load, read and empty phase. The read
phase level is tuned from -1.5 to 1.5 mV around the Fermi energy
of the reservoir R. At 0 mV the Zeeman spin-split levels straddle
the Fermi energy, and only a spin-up electron can tunnel out from
the dot, followed by the tunneling in of a spin-down electron. The
white tail in the middle of the data map corresponds to the presence
of single-shot spin readout events.
readout signal ISET are shown in Fig 1d of the main text.
For the qubit control we use a 2-level pulse sequence on G4,
consisting of the load and read phase. At the end of the read
phase, the electron will be in the spin-down state, which we
use as initialization of our qubit.
3. Minimum ESR Linewidth
At high ESR powers, the ESR linewidth is strongly power
broadened. By lowering the ESR power (to -20 dBm) we have
been able to narrow the ESR linewidth down to δν = (2.4 ±
0.2) kHz, as shown in Fig. S2. This corresponds to a T ∗
2 =
1/πδν = (130 ± 10) µs, close to the value of T ∗
2 = 120 µs
obtained in the Ramsey experiment. This ESR linewidth is by
far the narrowest obtained line width in any realized quantum
dot qubit, and is the direct result of the long dephasing time in
puriﬁed 28Si.
4. Qubit Fidelity Analysis
The ﬁdelity of our qubit can be divided into a measure-
ment, initialization, and control ﬁdelity. We have calculated
the measurement and initialization ﬁdelity according to the
model of Pla et al. [25]. We have obtained the control ﬁdelity
using randomized benchmarking. Here we explain brieﬂy the
results.
Measurement, initialization and intrinsic control ﬁdelity
Our analysis is based on the Rabi measurement shown in
Fig. 2c of the main text. Figure S3a shows a histogram of
the spin readout as a function of the peak current after assign-
ing a spin state to a single-shot readout trace (black dotted
data). We have modeled these results using a simulation that
includes readout errors due to white noise and thermal broad-
