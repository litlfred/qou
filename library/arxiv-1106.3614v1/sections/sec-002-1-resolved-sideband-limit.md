---
doc_id: arxiv-1106.3614v1
doc_title: "Laser cooling of a nanomechanical oscillator into its quantum ground state"
section_id: sec-002-1-resolved-sideband-limit
section_title: "Resolved Sideband Limit"
section_number: 1
pages: 7-8
source_pdf: 1106.3614v1.pdf
source_sha256: 89ec13e4235ae021
toc_source: outline
doc_brief: "Laser cooling of a nanomechanical oscillator into its quantum ground state — 17 sections: Front matter; Acknowledgements; A Classical Derivation of Transduc"
---
Resolved Sideband Limit
The equations presented in the previous section are exact and therefore can be solved for any case. However our interests
lie in the so-called resolved sideband limit, ωm > κ/2, where further simpliﬁcation can be done. Speciﬁcally for our system,
ωm/2π = 3.68 GHz, κ/2π = 500 MHz putting us well within this limiting case.
Additionally, in the cavities studied, the optomechanical phase-modulation factor (proportional to gxzpf/ωm), is much less
than 10−3. As such, only the ω = ωl ± ωm sidebands (q = ±1) are signiﬁcant and α0 ≫α±. Truncating the matrix equations
appropriately, we ﬁnd
α0 = −
p
κe/2αin,0
i∆+κ/2
(A9)
α± =
−igβ0α0
i(∆∓ωm)+κ/2
(A10)
where αin,0 = √Nin, Nin = Pin/ℏω0 and Pin the input power at the cavity.
In the sideband resolved limit, we have |αin,0| > |
p
κe/2α0| > |
p
κe/2α±|. Therefore the photodetector signal is predomi-
nantly composed of the mixing between sidebands with the input pump beam and terms containing |α0|2, and can be written
as [10]:
|αout|2 = |αin,0|2 +
r
κe
2 αin,0(α0 +α∗
0)+ κe
2 |α0|2 +...
r
κe
2 αin,0(α−e−iωmt +α∗
−eiωmt)+...
r
κe
2 αin,0(α+eiωmt +α∗
+e−iωmt)+O(|α0||α±|)
(A11)
≈|αin,0|2

1−
κe/2
i∆+κ/2

2
+...
cos(ωmt)
h
|A+|cos(ϕ+)+|A−|cos(ϕ−)
i
+...
sin(ωmt)
h
|A+|sin(ϕ+)−|A−|sin(ϕ−)
i
(A12)
where A± ≡2
p
κe/2 αin,0α± = |A±|exp(−iϕ±). We can easily recognize the ﬁrst term in Equation (A12) as the DC cavity trans-
mission spectra. The remaining two terms compose the total power at the mechanical frequency PSB(ωm) = ℏω0
q
A2cos +A2
sin,
where Acos = |A+|cos(ϕ+)+|A−|cos(ϕ−) and Asin = |A+|sin(ϕ+)−|A−|sin(ϕ−).
Given a mechanical system which is oscillating coherently at a frequency ωm (β0 is simply a complex number) the single
sided spectral density of the power at the detector, as a function of the laser detuning ∆, and frequency ω, will be given by
SPP(ω,∆) = ℏ2ω2
0κ2
e

αin,0

4 ×

igβ0
(i∆+κ/2)(i(∆−ωm)+κ/2)

2
×δ(ω−ωm)
(A13)
= ℏ2ω2
0
g2|β0|2κ2
e

αin,0

4
(∆2 +(κ/2)2)((∆−ωm)2 +(κ/2)2) ×δ(ω−ωm).
For mechanical systems undergoing random oscillations, the important quantity is the power spectral density of the detected
signal. Since this is calculated from the autocorrelation functions, it will contain products of the form β∗
0(t)β0(t′). Classically,
these averages may be calculated from the Boltzmann distribution, and can be replaced with ¯nT = kBTb/ℏωm, with kB the
Boltzmann constant, and Tb the bath temperature. Additionally, since the measured sideband is blue of the pump frequency
(ωl +ωm), from the quantum theory [23, 24], and the derivation below, the proper ordering to be used is the normal one (b†b),
and thus the expectation values may be replaced with ¯n, the number of phonons occupying the mechanical mode. As such, we
can effectively use the derivations shown above, in both the classical and quantum cases, substituting β0 by √¯n, and replacing
the delta functions δ(ω−ωm) with unit-area Lorentzian functions. A fully quantum mechanical derivation of this result is shown
below.
