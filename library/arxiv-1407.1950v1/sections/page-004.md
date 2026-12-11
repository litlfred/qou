---
doc_id: arxiv-1407.1950v1
doc_title: "An addressable quantum dot qubit with fault-tolerant control ﬁdelity"
section_id: page-004
section_title: "Page 4"
section_number: null
pages: 4-4
source_pdf: 1407.1950v1.pdf
source_sha256: f2aea089fbe26a6a
toc_source: undetermined
doc_brief: "An addressable quantum dot qubit with fault-tolerant control ﬁdelity — 10 sections: Page 1; Page 2; Page 3"
---
0.1
1
10
0.5
0.6
0.7
0.8
0.9
1.0
Norm. echo amplitude
Total delay time, t (ms)
T2
H =1.2 ms
exponent = 2.2
0
25
50
75
100
0.0
0.2
0.4
0.6
0.8
1.0
 
Norm. spin-up fraction, fN,Total delay time, t (ms)
T2
* =  0.12 ms 
a
b
1
10
100
0.4
0.5
0.6
0.7
0.8
0.9
1.0
1.1
 
Norm. echo amplitude
Total delay time, t (ms)
T2
CPMG = 28 ms
exponent = 1.7
c
N=500
(π/2)x
(π/2)x
(π/2)x
(π/2)x
(π)y
(π/2)x
(π/2)x
(π)x
τ /2
w
τ /2
w
τ /2
w
τ /2
w
τ /2
w
FIG. 3:
Qubit coherence. The spin state statistics are normalized with respect to the visibility to account for ﬂuctuations between
different measurements. a By varying the delay time τw between two πx/2 pulses (see inset), Ramsey oscillations arise in the spin-up
fraction f↑. Fitting the decay with fN, = e−[τ/T ∗
2 ]α, with α = 1.3, we deduce a dephasing time T ∗
2 = 120 µs. b A Hahn-echo pulse sequence
incorporates an additional π-pulse (inset), and compensates for slow drifts in the environment. The resulting spin-up fraction f↑decay gives
the spin coherence time T H
2
= 1.2 ms. c By applying a CPMG pulse sequence (inset) we can further enhance the coherence time, giving
T CP MG
2
= 28 ms.
previously[26].
The same internal electric ﬁeld that we use to tune the val-
ley splitting can also be used to tune the qubit resonance fre-
quency by more than 8 MHz (Fig. 5b, and Supplementary
Information), corresponding to more than 3000 times the min-
imum observed ESR linewidth. This tunability, which is re-
markable for a system with these long coherence times, pro-
vides encouraging prospects for scalability. We can operate
our device in regimes both above and below the spin-valley
anticrossing with no discernable impact on the ESR frequency
dependence with Fz, demonstrating a gate-addressable and
high-ﬁdelity qubit well away from the valley anticrossing
point, where the relaxation time dramatically drops[26]. The
electric ﬁeld creates a Stark shift of the electron g∗-factor
due to the small but ﬁnite spin-orbit coupling. Tight binding
simulations[18] and measurements on donors in silicon[28]
indicate a quadratic Stark shift in g∗. By ﬁtting our data we
ﬁnd a quadratic Stark coefﬁcient of η2 = 2.2 nm2/V2, compa-
rable to that calculated in Rahman et al. [18].
The results presented here demonstrate that a single elec-
tron spin conﬁned to a quantum dot in isotopically puriﬁed sil-
icon can serve as a robust qubit platform for solid-state quan-
tum computing. We have demonstrated long qubit coherence
times, high ﬁdelity control over the qubit, and the ability to
individually address qubits via electrostatic gate-voltage con-
trol, meeting key criteria for quantum computation[2]. The
relevant coherence times (T ∗
2 , T H
2
and T CP MG
2
) of our sys-
tem exceed by two orders of magnitude the times of previ-
ous quantum dot qubits[14, 15], while the fastest measured
Rabi period of 400 ns combined with our T CP MG
2
= 28 ms
enables more than 105 computational operations within the
qubit coherence time. A recent experiment[29] on a phos-
phorus donor qubit in 28Si found out that T CP MG
2
is lim-
ited by Johnson-Nyquist thermal noise delivered via the on-
chip ESR line, which is also the likely scenario for the quan-
tum dot qubit given the comparable coherence times. This
opens the possibility to increase coherence times even fur-
ther. Faster qubit operations could be achieved by operating
pairs of quantum dots as singlet-triplet qubits[9], with the po-
tential to further increase the number of coherent operations.
Such singlet-triplet qubits could not rely on a magnetic ﬁeld
gradient from lattice nuclear spins, since these are absent in
isotopically enriched silicon, however a ﬁeld gradient could
be realized via an on-chip nanomagnet. The voltage-tunable
Stark shift demonstrated here could also be exploited to create
different effective g∗-factors for the individual dots.
Direct gate addressability opens the prospect for many
qubits to be integrated on a single chip, with global ac mag-
netic ﬁelds applied via a cavity or on-chip transmission lines
to realize single qubit operations. Two-qubit operations could
then be achieved, for example, via gate-controlled exchange
coupling between pairs of quantum dots. A recent model,
applicable to our qubit system, predicts that 2-qubit gate op-
erations with high ﬁdelities are also possible[30]. Taken to-
gether with the high control ﬁdelities demonstrated for our 1-
qubit gate, this now places quantum dot spin qubits as a viable
candidate for fault-tolerant quantum computing. While scal-
ing qubits involves complex wiring and will be a formidable
