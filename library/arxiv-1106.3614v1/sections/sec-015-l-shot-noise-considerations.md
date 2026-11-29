---
doc_id: arxiv-1106.3614v1
doc_title: "Laser cooling of a nanomechanical oscillator into its quantum ground state"
section_id: sec-015-l-shot-noise-considerations
section_title: "L Shot Noise Considerations"
section_number: null
pages: 16-18
source_pdf: 1106.3614v1.pdf
source_sha256: 89ec13e4235ae021
toc_source: outline
doc_brief: "Laser cooling of a nanomechanical oscillator into its quantum ground state — 17 sections: Front matter; Acknowledgements; A Classical Derivation of Transduc"
---
We consider here the impact of using a non-ideal ampliﬁer (EDFA) on the measured signal, and the deviation from quantum
limits. For a coherent optical beam with frequency ωl and power P incident on a photo detector, the single sided power spectral
density of the shot noise is simply
Sshot(ω) =
p
2ℏωlP,
(L1)
10
100
(γi,T + γi,FC)/2π (kHz)
Intracavity Photons
0
10
20
30
40
50
a
b
γi/2π (kHz)
10
100
1000
Intracavity Photons
−5
0
5
10
15
60
70
80
FIG. 8: a, excess loss as a function of nc, inferred from far-red-detuned (∆> 5.5 GHz) measurements of γcooled. b, breakdown showing the
individual contributions of γ(0)
i
(gray), γi,T (red), and γi,FC (blue) to the total γi (◦).
4
5
6
7
8
9
10
11
−10
0
10
20
101
102
103
104
105
× 104
Qm
∆λ (pm)
HeNe Power (nW)
FIG. 9: The Qm degradation as a function of 532 nm laser power. The purple line shows the expected Qm for the bath temperature rise inferred
from the wavelength shift data. The deviation of the data from this prediction suggests an additional loss channel related to the presence of
free carriers.
independent of frequency. As part of the calibration procedure, GEDFA is measured to characterize the gain provided by the
EDFA and Ge is measured to characterize the transimpedance gain and quantum efﬁciency of the photodetector. These values
can be used in conjunction with Equation (L1) to predict the expected spectral background assuming only the presence of shot
noise and noise-free gain. To wit,
S(ampliﬁed)
shot
=
q
2ℏωoG2
EDFAG2eP′
in,
(L2)
where the prime indicates the value has been adjusted to account for insertion loss from the cavity to the photodetector. The
difference between this predicted level and the measured background level, Sbackground, gives the non-ideality of the EDFA and is
attributed to an excess noise which also includes the ampliﬁed spontaneous emission (ASE) noise [35]. This deviation is shown
in Figure (10a). Deﬁning
S2
excess = S2
background −(S(ampliﬁed)
shot
)2
(L3)
this additional noise reduces the measured signal-to-noise ratio (SNR). We can predict the shot noise limited SNR, representing
the largest measurable SNR for the current experimental setup set assuming perfectly efﬁcient detection from the measured
a
b
Intracavity Photons
SNR (dB)
measured
noise-free gain
predicted
−140
−135
−130
−125
−120
Intracavity Photons
 
10
100
1000
10
100
1000
Background PSD (dBm/Hz)
measured
noise-free gain
−20
−15
−10
−5
0
5
10
15
20
FIG. 10: a, a comparison of the measured background spectrum against the shot noise level ampliﬁed by an ideal, noise-free ampliﬁer. b, a
comparison of the measured signal-to noise ratio (SNR) to the maximum achievable SNR for the experimental setup assuming an ideal, noise-
free ampliﬁer and perfect quantum detection; the predicted SNR uses only measured device and calibration parameters, along with S2excess
determined from (a); the purple dashed line shows SNR assuming an overcoupled system, where κe = κ, with noise-free gain and the black
line shows the same system without taper/insertion loss (representing the most ideal of ideal cases).
device and calibration parameters using Equation (H2) and (L1). This ratio is given by
SNRshot = 4P′
SB/(γi +γOM)
2ℏωoP′
in
.
(L4)
Similarly, the expected measurement SNR, using only device and calibration parameters, is given by
SNRpredicted = 4G2
EDFAG2
eP′
SB/(γi +γOM)
2ℏωoG2
EDFAG2eP′
in +S2excess
,
(L5)
which closely corresponds to the measured values, as seen in Figure (10b).
