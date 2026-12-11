---
doc_id: arxiv-1407.1950v1
doc_title: "An addressable quantum dot qubit with fault-tolerant control ﬁdelity"
section_id: page-008
section_title: "Page 8"
section_number: null
pages: 8-8
source_pdf: 1407.1950v1.pdf
source_sha256: f2aea089fbe26a6a
toc_source: undetermined
doc_brief: "An addressable quantum dot qubit with fault-tolerant control ﬁdelity — 10 sections: Page 1; Page 2; Page 3"
---
-20
-15
-10
-5
0
5
10
15
0.05
0.10
0.15
0.20
0.25
0.30
0.35
 
Spin-up fraction, fu-u0 (kHz)
FWHM = 2.4 ± 0.2 kHz
FIG. 7: Minimum ESR linewidth. At -20 dBm we ﬁnd the narrow-
est ESR linewidth of (2.4 ± 0.2) kHz. This ESR linewidth is by far
the narrowest obtained line width in any realized quantum dot qubit
thus far and is the direct result of the long dephasing time in puriﬁed
28Si.
ening [25] and a small ﬁnite acoustic noise that is present in
the measurement setup. The blue dashed, green dashed and
red solid correspond to the respective simulations of the spin-
up, spin-down and total spin states. From this simulation, we
can extract the spin-down, spin-up and total error as a function
of the current threshold, shown in Fig. S3b. The lowest total
error we ﬁnd is γ = 0.127, where γ↓= 0.106. These values, to-
gether with the probability α = 0.037 of a spin-down electron
tunneling to the reservoir, thus creating a read out error, results
in a measurement ﬁdelity FM = 1−(γ+α(1−γ↓))/2 = 92%.
From the simulation of the spin readout histogram, we can ex-
tract the probability of erroneously initializing with a spin-up
electron given by β = 0.053. This results in an initialization
ﬁdelity of FI = 95 %. The initialization error is created by a
small random telegraph signal (RTS).
Control ﬁdelity via randomized benchmarking
We have investigated the qubit control by measuring the
spin-up fraction decay as a function of the number of π-pulses
in a CP sequence, shown in Fig. S4a. A single π-rotation cor-
responds here to 2.2 µs and the waiting time τw = 500 ns,
such that the decay due to T2 (=28 ms) is negligible through-
out the experiment. The decay observed over more than 400
rotations is ﬁtted with f↑= A + Be(−(N/N ∗)α), where we
have left α as a ﬁtting parameter (α is found to be 1.3). From
the ﬁt we extract a characteristic decay N ∗= 140 oscillations,
longer than a phosphorus electron qubit in 28Si and compara-
ble to the results of the associated nuclear spin qubit[29]. In
the inset of Fig. S4a we also show the spin-up fraction af-
ter applying two π/2 pulses with increasing phase difference,
demonstrating that the full Bloch sphere can be assessed with
high ﬁdelity.
To obtain the control ﬁdelity we have employed a random-
0
500
1000
1500
2000
2500
0.0
0.2
0.4
0.6
0.8
1.0
 
Normalized probabillity density
Peak current, IP (pA) 
0
500
1000
1500
2000
2500
0.00
0.25
0.50
0.75
1.00
g¯
gError
Current threshold, IT (pA) 
g=0.127
0
100
200
300
400
0
5
10
15
20
1/G,in= 127 ms
 
Counts (x10
3)
Tunnel-in time, t (ms)
0
100
200
300
400
0
5
10
15
20
25
30
1/G,out= 22 ms
 
Counts (x10
3)
Tunnel-out time, t (ms)
 c
a
b
d
FIG. 8:
Peak histogram and tunnel times of single-shot read-
out. We have used the same data as for the Rabi oscillations shown
in Fig. 2c, to calculate the qubit ﬁdelities. a Peak histogram as a
function of the current. The black dotted line corresponds to the
measurement, and the blue short-dashed, green dashed, and red solid
line are simulations of the spin-down, spin-up, and total spin statis-
tics, respectively. b From the simulation we can infer the spin-down,
spin-up and total error. c Tunnel-out time of the electron from the
quantum dot to the reservoir. d Tunnel-in time of an electron from
the reservoir to the quantum dot.
ized benchmarking technique[25] based on Clifford gates[31],
shown in Fig. 4 of the main text and Fig. S4b. Each data
point in the ﬁgure comprises 50 single shot readout events
with 50 sweeps to average and 10 randomization sequences,
corresponding to a total of 25000 records.
The last Clif-
ford gate of the randomization sequences ensures an outcome
of either spin up or spin down.
In this experiment, a π-
rotation corresponds to 1.6 µs and a waiting time of 500 ns
between pulses has been used. The sequence ﬁdelity is ob-
tained by taking the difference between the measured spin
up and down states, such that any offset in the readout (due
to initialization errors) is removed and the sequence ﬁdelity
at sequence length m = 0 is the visibility A = 0.72.
We
have ﬁtted the data using f↑= Ae−(bm)α, with b the se-
quence decay. We ﬁnd α = 0.61, indicating time dependent
errors[31,32]. This statement is reinforced by the observa-
tion that the π-pulses have higher ﬁdelity then the π/2-pulses.
This indicates that the ﬁdelity can be further improved using
composite and shaped pulses and decreasing the waiting time
between pulses. As depolarization occurs half the time and
the reference ﬁdelity has average single qubit length 1.875,
Fref = 1 −b/(2 × 1.875) = 99.57%. The individual gate
ﬁdelities are obtained after subtracting the reference ﬁdelity.
The average gate ﬁdelity is obtained by averaging all 24 Clif-
ford ﬁdelities and is F = 99.59%. All ﬁdelities have a stan-
