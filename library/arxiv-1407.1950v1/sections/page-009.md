---
doc_id: arxiv-1407.1950v1
doc_title: "An addressable quantum dot qubit with fault-tolerant control ﬁdelity"
section_id: page-009
section_title: "Page 9"
section_number: null
pages: 9-9
source_pdf: 1407.1950v1.pdf
source_sha256: f2aea089fbe26a6a
toc_source: undetermined
doc_brief: "An addressable quantum dot qubit with fault-tolerant control ﬁdelity — 10 sections: Page 1; Page 2; Page 3"
---
0
100 200 300 400 500
0.5
0.6
0.7
0.8
0.9
1.0
Norm. echo amplitude
Number of p-pulses, N
a
b
N
(π/2)x
(π/2)x
τ /2
w
(π)x
(π/2)θ
0
1
fN,Rotation angle, q (rad)
0
2π
4π
6π
(π/2)x
τ
τ /2
w
Crandom
Ctest
Crecovery
0
25
50
75 100 125 150
0.0
0.1
0.2
0.3
0.4
0.5
0.6
0.7
 
Sequence fidelity
Number of Cliffords, M
90%
Visibility = 0.72
98%
99%
Faverage = 99.57%
M
FIG. 9:
Clifford based randomized benchmarking and CP se-
quences. a The spin up fraction (normalized with respect to the
visibility) is measured as a function of number of π-pulses in a CP
sequence. Inset: two π/2 pulses are applied with increasing phase
difference, demonstrating that the full Bloch sphere can be assessed
with high ﬁdelity.
Scatter in the data is due to read out errors,
but the frequency can be accurately determined. b Clifford based
randomized benchmarking.
The data is the same as in the main
text, but now plotted without shift and compared to different ﬁdelity
lines. The ﬁdelity lines with corresponding ﬁdelity F are deﬁned as
f↑= 0.72e−(2(1−F )m)0.62 and subtracting the measured reference
ﬁdelity.
dard deviation below 0.1.
5. Valley Anticrossing Hot-Spot Measurements
The ﬁnite spin-orbit coupling present in silicon causes an
anticrossing of the two Γ valleys [26]. Recently, Yang et al.
[26] demonstrated that the valley splitting energy can be con-
trolled via the gate-tuned vertical electric ﬁeld. Thereby, the
magnetic ﬁeld at which the two valleys have their anticross-
ing can be controlled using the gate voltages C and G4. This
valley anticrossing is important, as it mixes the spin states.
Since spin is no longer a good quantum number close to the
anticrossing point, the relaxation rate drastically increases in
this regime, where it is only limited by the pure valley relax-
ation rate. This can be modeled in a two level system with
the spin-orbit induced anticrossing gap δa at the off-diagonal
axis, resulting in the following relaxation rates [26]:
(i) for magnetic ﬁelds where the Zeeman energy is smaller
than the valley splitting (EZ <EV S):
Γ¯21 = (
p
δ2 + δ2a −δ)/(2
p
δ2 + δ2a)Γv′,v;
(ii) and for magnetic ﬁelds where EZ >EV S:
Γ = Γ¯31 + Γ ¯
32 =
(
p
δ2 + δ2a + δ)/(2
p
δ2 + δ2a)Γv′,v + (
p
δ2 + δ2a −
δ)/(2
p
δ2 + δ2a)(
p
δ2 + δ2a + δ)/(2
p
δ2 + δ2a)Γv′,v.
Here, δ = (EV S - EZ), and Γv′,v is the valley relaxation
rate corresponding to the relevant transition. For large ﬁeld
variations, Γv′,v results in B5 and B7 dependencies, but close
to the hot-spot, the spin-valley mixing terms dominate the re-
laxation rate dependence. Figure S5 shows a relaxation rate
1.2
1.4
1.6
1.8
2.0
2.2
0.1
1
10
100
1000
EZ<EVS
Relaxation rate, G1(kHz)
Magnetic field, B(T)
EZ<EVS
v+
v-
EZ
EVS
Γ21
Γ31
Γ32
FIG. 10: Hot-spot relaxation rate Γ1 measurements to determine
the valley anticrossing point. By measuring the magnetic ﬁeld de-
pendence of the relaxation rate, we can determine the valley splitting
energy EV S. Using gate voltages C and G4 we can tune the valley
splitting to be larger or smaller than the Zeeman energy, as shown in
Fig. 4a of the main text. From the ﬁtting we infer a valley splitting
energy with EV S/gµB = 1.72 T, an anticrossing gap δa = 3×10−2
EV S, and a pure valley relaxation rate Γv′,v = 2×107 s−1, in agree-
ment with recent experiments[26, 27].
experiment to determine the hot-spot, showing a valley split-
ting energy EV S/gµB = 1.72 T, an anticrossing gap δa = 3 ×
10−2 EV S, and a pure valley relaxation rate Γv′,v = 2 × 107
s−1, in agreement with recent experiments[26, 27]. We have
found that T1 is also dependent on both the plunge level and
the exact voltages of the other gates, but we have veriﬁed that
in all our experiments T1 is the longest timescale.
6. Tunability of the ESR Resonance Frequency
In Fig. 5B of the main text we show the ESR resonance
frequency dependence on the conﬁnement gate C, while com-
pensating G4 in order to keep an electron occupancy of N =
1. We ﬁnd that the resonance frequency can be tuned over 8
MHz, linearly varying with C, which is proportional to the
electric ﬁeld. We note that G4 and C are approximately lin-
early related in this regime as well, but we have adjusted the
other gates slightly to improve the readout during the mea-
surements, so that C represents the electric ﬁeld with the high-
est accuracy. In principle, coupling to a nearby trap or a nu-
clear spin could cause a shift in the ESR resonance frequency
via exchange (J) coupling and hyperﬁne (A) coupling, re-
spectively. We rule out coupling to the reservoir, as changing
the tunnel coupling over an order of magnitude (determined
in the read phase) has no observable impact and the coupling
should be well below 10 kHz during the control phase. From
the stability diagram we observe a low level of disorder in
the quantum dot. Furthermore, if the resonance frequency
shift would be caused by coupling to a trap or a nuclear spin,
we would expect to observe a shift when there is a spin-ﬂip
(and tunneling in the trap scenario). During the measurements
