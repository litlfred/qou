---
doc_id: arxiv-cond-mat-0703002v2
doc_title: "Charge insensitive qubit design derived from the Cooper pair box"
section_id: page-015
section_title: "Page 15"
section_number: null
pages: 15-15
source_pdf: 0703002v2.pdf
source_sha256: d46c9a6a9e5a1c09
toc_source: undetermined
doc_brief: "Charge insensitive qubit design derived from the Cooper pair box — 21 sections: Page 1; Page 2; Page 3"
---
which yields [15, 48],
ρ01(t) = eiω01t exp

−1
2
Z ∞
−∞
dω
2π Sv(ω)sin2(ωt/2)
(ω/2)2

.
(5.5)
As a consequence, the resulting dephasing critically de-
pends on the magnitude of the autocorrelation time tc of
the noise. For correlation times small compared to the
typical acquisition time, tc ≪t, the dephasing follows an
exponential law
ρ01(t) ≃eiω01t exp

−1
2 |t| Sv(ω = 0)

.
(5.6)
The corresponding lineshape is Lorentzian (homogeneous
broadening) and the dephasing time T2 ≃2/Sv(ω = 0).
Note that this expression is valid for noise spectra with
a regular low-frequency behavior. For spectra singular
at ω = 0, the full equation (5.5) has to be invoked. In
particular, this applies to the case of 1/f noise,
Sλi(ω) = 2πA2
|ω|µ ,
(5.7)
which has been identiﬁed as the typical noise spectrum
for various noise channels. In experiments, the scaling
exponent µ in ω−µ is typically in a range 0.8 < µ <
1.3. For simplicity, we assume µ = 1 in the following.
The parameter A determines the overall amplitude of the
ﬂuctuations and will be speciﬁed for the various noise
sources below; see also Table I. Denoting the infrared
and ultraviolet cutoﬀs by ωi and ωu, this leads to
ρ01(t) ≃eiω01t exp
"
−A2
ℏ2
 ∂h
∂λi
2
t2 |ln ωit|
#
,
(5.8)
valid for ωit ≪1 and ωut ≫1, see e.g. Refs. [15, 48, 49].
A.
Charge noise
We now relate the diﬀerential charge dispersion
∂E01/∂ng to the sensitivity of the qubit with respect to
charge noise. The charge noise observed for transmon de-
vices in experiments [50] indicates that large ﬂuctuations
of the oﬀset charge only occur on time scales exceeding
the typical acquisition time of a single experiment. Addi-
tionally, small ﬂuctuations may persist within each single
shot. Both aspects contribute to dephasing and are in-
vestigated in the following.
Small ﬂuctuations can be treated in terms of Eq. (5.8)
with the external parameter given by λi →ng. A rough
estimate of the resulting dephasing time T2 is obtained by
substituting the logarithmic contribution by a constant,
such that
T2 ∼ℏ
A

∂E01
∂ng

−1
≃
ℏ
Aπ |ǫ1|.
(5.9)
Using Eq. (2.8), we indeed ﬁnd an exponential increase of
T2 for large EJ/EC. Hence, the qubit becomes essentially
immune to charge noise in this limit. Using realistic pa-
rameter values [EJ = 30 GHz, EC = 0.35 GHz, A = 10−4
[51]] we obtain a dephasing time of the order of T2 ∼8 s.
We now turn to the investigation of slow charge ﬂuc-
tuations with large amplitudes, which cannot be treated
within a perturbative scheme. In this case, we explicitly
write the qubit Hamiltonian as
ˆHq ≈1
2
h
ℏω01 + ǫ1
2 cos(2πng + 2πδng(t))
i
ˆσz.
(5.10)
The corresponding decay law of the oﬀ-diagonal density
matrix element then reads
ρ01(t)
(5.11)
≃eiω01t

exp

−i ǫ1
2ℏ
Z t
0
dt′ cos[2π(ng + δng(t′))]
 
.
For variations slow compared to the typical measurement
time, the eﬀective oﬀset charge will vary for diﬀerent
runs but remain constant within each single run, and
we can substitute ng + δng(t) by a single constant. As
the worst-case scenario, we will assume that the eﬀective
oﬀset charge randomly switches according to a uniform
probability distribution on [0, 1]. This results in
ρ01(t) ≃eiω01t
Z 1
0
dng exp [−iǫ1t cos(2πng)/2ℏ]
= eiω01t J0(|ǫ1| t/2ℏ).
(5.12)
The envelope of the Bessel function J0(z) asymptotically
falls oﬀas
p
2/πz. Thus, using the 1/e threshold as a
measure for the dephasing time, we obtain T2 ≃
4ℏ
e2π|ǫ1|,
which again increases exponentially with EJ/EC. For the
parameter values used above, we ﬁnd a T2 of the order
of 0.4 ms. Hence, we ﬁnd that the increase in the ratio
EJ/EC featured by the transmon leads to an exponential
immunization of the device against charge noise.
For a full appreciation of these numbers, it is useful to
contrast our results with the charge dephasing in a regu-
lar CPB operated at the charge sweet spot. In this case,
noise is eliminated to linear order and second-order con-
tributions dominate. Taking these into account, Eq. (5.9)
can be generalized and the CPB dephasing time due to
charge noise may be expressed as [15]
T2 ≃

π2A2
ℏ
∂2E01
∂n2g

−1
ng=1/2
=
ℏ
A2π2
EJ
64E2
C
,
(5.13)
which for parameter values realized in experiments on
CPBs [21] leads to dephasing times of the order of T2 ∼
1 µs.
B.
Flux noise
Noise in the externally applied ﬂux translates into ﬂuc-
tuations of the eﬀective Josephson coupling energy EJ.
