---
doc_id: arxiv-1106.3614v1
doc_title: "Laser cooling of a nanomechanical oscillator into its quantum ground state"
section_id: sec-001-a-classical-derivation-of-transduced-signal
section_title: "A Classical Derivation of Transduced Signal"
section_number: null
pages: 6-7
source_pdf: 1106.3614v1.pdf
source_sha256: 89ec13e4235ae021
toc_source: outline
doc_brief: "Laser cooling of a nanomechanical oscillator into its quantum ground state — 17 sections: Front matter; Acknowledgements; A Classical Derivation of Transduc"
---
We begin by modeling the optomechanical system with the Hamiltonian
ˆH = ℏ∆ˆa† ˆa+ℏωmˆb†ˆb+ℏg(ˆb† + ˆb) ˆa† ˆa+iℏ
r
κe
2 αin,0( ˆa−ˆa†),
(A1)
where ∆= ωo −ωl, with laser frequency ωl, optical mode frequency ωo and mechanical mode frequency ωm. Here ˆa ( ˆa†) and
ˆb (ˆb†) are respectively the annihilation (creation) operators of photon and phonon resonator quanta, g is the optomechanical
coupling rate corresponding physically to the shift in the optical mode frequency due to the zero-point ﬂuctuations (xzpf =
p
ℏ/2mωm, m motional mass) of the phonon mode. By making the substitutions
ˆa →α = ∑
q
αqe−iqωmt,
ˆb →β0e−iωmt
(A2)
we can treat the system classically by representing the photon amplitudes as a Fourier decomposition of sidebands. Notice that
the inﬁnite summation over each sideband order q, can be relaxed to a few orders in the sideband resolved regime (κ ≪ωm). The
phonon amplitude, β0, is the classical mechanical excitation amplitude. For an oscillator undergoing thermal Brownian motion,
β0, is a stochastic process. We assert the stochastic nature of the variable, at the end of the derivation where the power spectral
density is calculated. The equation of motion for the slowly varying component is then
−iωm∑
q
qαqe−iqωmt = −

i∆+ κ
2

∑
q
αqe−iqωmt −igβ0∑
q
αq

e−i(q+1)ωmt +e−i(q−1)ωmt
−
r
κe
2 αin,0,
(A3)
where we introduce the cavity (optical) energy loss rate, κ, and the cavity coupling rate, κe. This can be written as a system of
equations M·⃗α = ain where
Mpq =

i(∆−pωm)+ κ
2

δpq +igβ0(δp,q+1 +δp,q−1),
(A4)
ain,p = −
r
κe
2 αin,0δp0.
(A5)
By truncating and inverting the coupling matrix M one can determine each one of the sidebands amplitude as αq = (M−1)qp ain,p
and therefore determine the steady state power leaving the cavity to be
αout = αin,0 +
r
κe
2 α
(A6)
where we assumed that the input pump is not depleted by the cavity, which is the frame of interest of this work. In this case the
total power measured at the photodetector will be proportional to
|αout|2 =

αin,0 +
r
κe
2 α

2
(A7)
= |αin,0|2 + κe
2 ∑
q ∑
p
αqα∗
pe−i(q−p)ωmt +2Re
(
αin,0
r
κe
2 ∑
q
αqeiqωmt
)
(A8)
