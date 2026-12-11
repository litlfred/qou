---
doc_id: arxiv-1609.03550v3
doc_title: "MATHEMATICAL STUDY OF SCATTERING RESONANCES"
section_id: sec-001-11-motivation-from-quantum-mechanics
section_title: "Motivation from quantum mechanics"
section_number: 1.1
pages: 4-6
source_pdf: 1609.03550v3.pdf
source_sha256: d9b63faf88f4c84d
toc_source: outline
doc_brief: "MATHEMATICAL STUDY OF SCATTERING RESONANCES — 25 sections: Front matter; Introduction; Motivation from quantum mechanics"
---
described by a wave function ψ which is normalized in L2, ∥ψ∥L2 = 1. The probability
SCATTERING RESONANCES
5
of ﬁnding the particle in a region Ωis the given by the integral of |ψ(x)|2 over Ω. A
pure state is typically an eigenstate of a Hamiltonian P and hence the evolved state
is given by ψ(t) := e−itPψ = e−itE0ψ where Pψ = E0ψ. In particular the probability
density does not change when the state is propagated.
0
2
4
6
8
10
−1.2
−1
−0.8
−0.6
−0.4
−0.2
0
0
5
10
15
20
25
30
Figure 3. If U(t) is a propagator and f, g are states then the correlation
(the evolution of f measured by g) is given by ρf,g(t) = ⟨U(t)f, g⟩. For in-
stance the evolution could come from a ﬂow ϕt : M →M on a compact
manifold, U(t)f(x) = f(ϕ−t(x)). The power spectrum of correlations is given
by bρf,g(λ) :=
R ∞
0 ρf,g(t)eiλtdt. Resonances are the poles of bρf,g(λ) and are in-
dependent of f and g. The ﬁgure shows a schematic correspondence between
the power spectrum for diﬀerent states and these poles: the real part corre-
sponds to the location of a peak in the power spectrum and the imaginary to
its width; the x axis is the real part (frequency λ), y axis the imaginary (rate
of decay), z axis |ˆρf,g(λ)|. Unlike the power spectrum which depends on f
and g, the poles depend only on the system.
An example could be given by the Bloch electron in a molecular corral shown in
Figure 1. However the same ﬁgure also shows that the measured states have non-zero
“widths” – the peak is not a delta function at E0 – and hence can be more accurately
modeled by resonant states. Scattering or quantum resonances are given as complex
numbers E0 −iΓ/2 and the following standard argument of the physics literature
explains the meaning of the real and imaginary parts: a time dependent pure resonant
state propagates according to ψ(t) = e−itE0−tΓ/2ψ(0) so that the probability of survival
beyond time t is p(t) = |ψ(t)|2/|ψ(0)|2 = e−Γt. This explains why the convention for
the imaginary part of a resonance is Γ/2. Here we neglected the issue that ψ(0) /∈L2
6
MACIEJ ZWORSKI
which is remedied by taking the probabilities over a bounded interaction region. In
the energy representation the wave function is given
ϕ(E) := F−1ψ(E) =
1
√
2π
Z ∞
0
e−itE0−tΓ/2ψ(0)dt =
1
√
2πi
ψ(0)
E0 −iΓ/2 −E ,
which means that the probability density of the resonance with energy E is proportional
to the square of the absolute value of the right hand side. Consequently the probability
density is
1
2π
Γ
(E −E0)2 + (Γ/2)2dE,
(1.1)
and this Lorentzian is the famous Breit-Wigner distribution.
This derivation is of
course non-rigorous and there are many mathematical issues:
• the state ψ(0) is not in L2 – it has physical meaning only in the “interaction
region”; that is justiﬁed diﬀerently in Euclidean and non-Euclidean scattering
– see §§2.2,2.6 and §3.1 respectively.
• it is not clear why the evolution of a physical state should have an expansion in
terms of resonant states; that is justiﬁed using meromorphic continuation and
asymptotic control of Green’s function and – see §2.5;
• one needs to justify the passage from the Fourier transform t 7→E to the
probability distribution (1.1); that is done using the scattering matrix or spectral
measure – see the end of §2.5.
Returning to physical motivation, one should stress that in practice there are many
deviations from the simple formula (1.1), especially at high energies and in the presence
of overlapping resonances. In Figure 1 we see clear Lorentzian peaks and individual
resonances can be recovered. In the experiment shown in Figure 2 the resonances over-
lap and the peaks in scattering data do not have the simple interpretation using (1.1).
The density laws (Weyl laws) for counting of resonant states are more complicated and
richer as they involve both energy and rates of decay. Even the leading term can be
aﬀected by dynamical properties of the system – see §§2.3 and 3.4.
A more abstract version of Figure 1 is shown in Figure 3 where correlations of
evolved states and unevolved states are shown with peaks corresponding to poles of
their Fourier transforms (power spectra).
