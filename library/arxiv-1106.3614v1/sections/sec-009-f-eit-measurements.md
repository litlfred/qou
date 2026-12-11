---
doc_id: arxiv-1106.3614v1
doc_title: "Laser cooling of a nanomechanical oscillator into its quantum ground state"
section_id: sec-009-f-eit-measurements
section_title: "F EIT Measurements"
section_number: null
pages: 12-13
source_pdf: 1106.3614v1.pdf
source_sha256: 89ec13e4235ae021
toc_source: outline
doc_brief: "Laser cooling of a nanomechanical oscillator into its quantum ground state — 17 sections: Front matter; Acknowledgements; A Classical Derivation of Transduc"
---
Here we will show how the amplitude modulation of the signal sideband ∆is used to measure the reﬂection (|r(ω)|2) of the
signal reﬂected from the cavity. The output of the EOM can be written as:
aout(t) = ain
h
1+β

1+mLI cos(ωLIt)

cos(∆t)
i
,
(F1)
where the input ﬁeld amplitude ain(t) = ao cos(ωlt), ao =
p
Pin/ℏωl, β is the EOM-modulation index, ωLI and mLI are, re-
spectively, the frequency and amplitude modulation index on the RF signal at ∆. For the measurements shown in the main text
mLI = 1. In this case one can write the ﬁeld of the EOM output (cavity input) in the time domain as:
aout(t) = ao
"
cos(ωlt)+ β
2
h
cos((ωl +∆)t)+cos((ωl −∆)t)
i
+β
4
h
cos((ωl +∆+ωLI)t)+cos((ωl +∆−ωLI)t)
+cos((ωl −∆+ωLI)t)+cos((ωl −∆−ωLI)t)
i#
.
(F2)
The reﬂected signal is ﬁltered by the cavity dispersion and considering the case where the pump is on the red-side of the cavity
(ωl < ωo) the reﬂected ﬁeld is:
aR(t) = r(ωs)aoβ
4
h
cos((ωl +∆)t)+cos((ωl +∆)t +(ωLIt −ϕ))+cos((ωl +∆)t −(ωLIt −ϕ))
i
(F3)
First we assume that r(ωs) is roughly constant over a range of ωLI which is true for ωLI < (γi + γOM)/2. This implies that the
smallest transparency window we could measure is on the order of the lock-in detection frequency. This limit on the transparency
window size is reﬂected on Fig. 4c, where only transparency windows larger 200 kHz are reported.
We can now write the time average detected power spectral density on the photoreceiver (D1 in Figure (5)) by taking the
absolute square value of the reﬂected ﬁeld and keeping only the terms with frequency smaller than the detector bandwidth. In
this case:
P|ωs = a2
oβ2RPDGPD
8RL
|r(ωs)|2

3+4cos(ωLIt −ϕ)+ 1
2 cos(2ωLIt −2ϕ)+O(2ωl)]

.
where RPD = 1 A/W is the detector responsivity, GPD = 40,000 V/A is the detector gain and RL = 50 Ωis the load resistance.
This signal is then sent to the lock-in which can measure independently the in-phase (X) and quadrature (Y) power spectral
densities at ωLI:
X|ωLI = a2
oβ2RPDGPD
4RL
|r(ωs)|2 cos(ϕ)
Y|ωLI = a2
oβ2RPDGPD
4RL
|r(ωs)|2 sin(ϕ)
(F4)
It is then easy to see the reﬂection amplitude and phase are given by
|r(ωs)|2 =
4RL
a2oβ2RPDGPD
q
X|2ωLI +Y|2ωLI
and
tan(ϕ) = Y|ωLI
X|ωLI
.
From the imparted change in the phase the signal delay is then calculated as:
τ(R) = ϕ
ωLI
where τ(R) > 0 (τ(R) < 0) represent a delay (advance) on the signal.
Here we have neglected the gain provided by the lock-in, which is important to determine the absolute value of r(ωs). To
account for that we calibrate the X channel by a normalized transmission curve taken with low input power. Our assumption is
that the cavity-taper coupling is not affected by the input power. A analogous result can be found for the case where the control
laser is on the blue side of the cavity (ωl > ωo). A more detailed description of the EIT experiment can be found in Ref. [26].
