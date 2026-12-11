---
doc_id: arxiv-1106.3614v1
doc_title: "Laser cooling of a nanomechanical oscillator into its quantum ground state"
section_id: sec-011-h-measurement-of-phonon-number-and-error-analysi
section_title: "H Measurement of Phonon Number and Error Analysis"
section_number: null
pages: 14-15
source_pdf: 1106.3614v1.pdf
source_sha256: 89ec13e4235ae021
toc_source: outline
doc_brief: "Laser cooling of a nanomechanical oscillator into its quantum ground state — 17 sections: Front matter; Acknowledgements; A Classical Derivation of Transduc"
---
Equation (A13) shows an explicit form for the sideband power amplitude seen by a photodetector for a red detuned pump
laser. More speciﬁcally we can ﬁnd a relation between the number of phonons inside the cavity and the power spectrum for our
experimental setup. As shown before, the RF-spectra are detected via a RSA which displays the power spectral density of the
voltage coming from the photodetector (with gain Ge and GEDFA). The single sided power spectral density at the detector is given
by Equation (A13), and denoted SPP(ω). Since the power is related to voltage by an electronic gain Ge, then SVV(ω) = G2
eSPP(ω).
When the EDFA is used, there is an additional gain factor, and SVV(ω) = G2
EDFAG2
eSPP(ω). Finally, the RSA reports power as
opposed to squared voltages, and so the ﬁnal spectral density measured is S(ω) = SVV(ω)/2RL, where RL = 50 Ωis the input
impedance of the RSA and the factor of two in the denominator comes from the conversion of peak-to-peak voltage to RMS
voltage. Then, in terms of integrated power, the power detected in the sideband on the RSA, Pωm is related to the heterodyne
detected integrated spectral density by the relation
Pωm = (GeGEDFA)2
2RL
PSB.
(H1)
We would like to write this equation as a function of all the independent variables measured for the system, and from that
estimate the error on the measured number of phonons.
From the DC transmission spectra, the optical components κ, κe and ω0 can be determined. Both GEDFA and Ge are measured
and latter compensates for any discrepancy in the value of RL. From the RF-spectra one can determine the total mechanical
linewidth γ = γi + γOM, the mechanical frequency ωm and the total RF-power PRSA. The EIT spectra give the true detuning ∆
between the pump laser and the cavity and, as shown before, can be used to determine the power at the cavity Pin.
Using Equations (A24) and (A9) we can rewrite the integrated form of Equation (A13) as:
PSB = (ℏω0)2
(κe/2)Nin
(∆−ωm)2 +(κ/2)2 κ(γ−γi)¯n
(H2)
From Equation (H2) we can write the expression that relates the number of phonons, ¯n, and all the system parameters as:
¯n =

2RL
G2eG2
EDFA
Pωm
ℏω0

1
κ(γ−γi)
(∆−ωm)2 +(κ/2)2
(κe/2)Pin

(H3)
We can calculate the cumulative error for the number of measured phonons on the cavity using this equation and based upon
on the measurable variables which gives:
∆¯n
¯n
=
"
δω2
0
ω2
0
+ δκ2
e
κ2e
+ δP2
in
P2
in
+ δP2
RSA
P2
RSA
+
δγ2
i
(γ−γi)2 +
δγ2
γ−γi)2 +...
(H4)
+

κ/2
(κ/2)2 +(∆−ωm)2 −1
κ
2
δκ2 +

2(∆−ωm)
(κ/2)2 +(∆−ωm)2
2
δ∆2 +

2(∆−ωm)
(κ/2)2 +(∆−ωm)2
2
δω2
m
#1/2
Here we neglected the error on Ge and GEDFA which are much smaller than any other error quantity. To determine the variation
for κ, κe and ω0, we measured the DC optical spectrum for every single data point in Figure (4a) of the main text and determined
δκ, δκe and δω0 from the normalized standard deviations of each of the values. The measurement uncertainty of these values
are below 0.7%. The mechanical properties δγ, δPRSA and δωm, were determined from the deviation on the spectra ﬁts using
a 95% conﬁdence interval, which produces percent errors below 0.6%. The pump laser detuning from the cavity is controlled
by the EIT reﬂection spectra. To ﬁnd the variation of the detuning δ∆we once again computed the standard deviation of all the
measured detunings, which results in a deviation of less than 0.3%.
Finally, the two main sources of error in our data are the determination of the intrinsic mechanical quality factor (reﬂected in
γi) and the input power, Pin. The uncertainty in the mechanical linewidth, δγi, is found by repeatedly measuring it at a single
power level and computing its standard deviation (found to be ∼1.6%). Using the calibration procedure discussed above for
Pin, the error lies in the determination of losses L0 and L1. In the worst case the calibration would be off by the ratio between the
input loss, L0 in the present experiment, and the square root of total loss √L0L1 producing a percentage error of ∼4.0% to the
input power.
Taking all of these factors into account produces an overall uncertainty of ∼4.5% in the measured absolute phonon number.
