---
doc_id: arxiv-1106.3614v1
doc_title: "Laser cooling of a nanomechanical oscillator into its quantum ground state"
section_id: sec-003-2-quantum-mechanical-derivation-of-observed-spec
section_title: "Quantum Mechanical Derivation of Observed Spectra"
section_number: 2
pages: 8-9
source_pdf: 1106.3614v1.pdf
source_sha256: 89ec13e4235ae021
toc_source: outline
doc_brief: "Laser cooling of a nanomechanical oscillator into its quantum ground state — 17 sections: Front matter; Acknowledgements; A Classical Derivation of Transduc"
---
Quantum Mechanical Derivation of Observed Spectra
In this section we use the following conventions for Fourier transforms and spectral densities. Given an operator A, we take
ˆA(t) =
1
√
2π
Z ∞
−∞dω e−iωt ˆA(ω),
ˆA(ω) =
1
√
2π
Z ∞
−∞dt eiωt ˆA(t),
SAA(ω) =
Z ∞
−∞dτ eiωτ⟨ˆA†(t +τ) ˆA(t)⟩.
Additionally we deﬁne the symmetrized spectral density as ¯SAA(ω) = 1
2(SAA(ω) + SAA(−ω)), and one-sided spectral densities
which are those measured by the spectrum analyzer as ¯SA(ω) = 2 ¯SAA(ω). Starting from the quantum-optical Langevin equations
for the mechanical (ˆb) and optical ( ˆa) annihilation operators,
˙ˆb(t) = −

iωm + γi
2

ˆb −ig ˆa† ˆa −√γiˆbin
and
(A14)
˙ˆa(t) = −

i∆+ κ
2

ˆa −ig ˆa(ˆb† + ˆb)−
p
κe/2 ˆain(t)−
√
κ′ ˆain,i(t),
(A15)
we linearize the equations about a large optical ﬁeld intensity by displacing ˆa →α0 + ˆa. Then in Fourier domain the ﬂuctuations
are then given by
ˆb(ω) =
−√γiˆbin(ω)
i(ωm −ω)+γi/2 −iG( ˆa(ω)+ ˆa†(ω))
i(ωm −ω)+γi/2 ,
(A16)
ˆa(ω) = −
p
κe/2 ˆain(ω)−
√
κ′ ˆain,i −iG(ˆb(ω)+ ˆb†(ω))
i(∆−ω)+κ/2
,
(A17)
where κ′ = κ −κe/2 denotes all the optical loss channels which go undetected (i.e. information is lost) and G = gα0. For an
ideal measurement, κe/2 = κ, and κ′ = 0, so the intrinsic vacuum ﬂuctuations ( ˆain,i) never enter the optical cavity. For a double
sided coupling scheme, such as the one with a ﬁber taper, κ = κi +κe, and so κ′ = κe/2 at best, due to the back reﬂection from
the cavity, which contains information about the mechanics which is lost.
We account for all the ﬂuctuations (vacuum and thermal) incident on the photodetector, and calculating the spectra of each
term, we ﬁnd the heterodyne detected signal. Using Equations (A16) and (A17) we arrive at the operator for the mechanical
ﬂuctuations,
ˆb(ω) =
−√γiˆbin(ω)
i(ωm −ω)+γ/2
+
iG
i(∆−ω)+κ/2
p
κe/2 ˆain(ω)+
√
κ′ ˆain,1(ω)
i(ωm −ω)+γ/2
+
iG
−i(∆+ω)+κ/2
p
κe/2 ˆa†
in(ω)+
√
κ′ ˆa†
in,i(ω)
i(ωm −ω)+γ/2
(A18)
where ωm is now the optical-spring shifted mechanical frequency, and γ = γi +γOM, the optically damped mechanical loss-rate.
a.
