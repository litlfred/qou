---
doc_id: arxiv-1609.03550v3
doc_title: "MATHEMATICAL STUDY OF SCATTERING RESONANCES"
section_id: sec-002-12-scattering-of-waves-in-one-dimension
section_title: "Scattering of waves in one dimension"
section_number: 1.2
pages: 6-8
source_pdf: 1609.03550v3.pdf
source_sha256: d9b63faf88f4c84d
toc_source: outline
doc_brief: "MATHEMATICAL STUDY OF SCATTERING RESONANCES — 25 sections: Front matter; Introduction; Motivation from quantum mechanics"
---
given by scattering by compactly supported potentials in dimension one, see Figure
4 for an example of such potential. Scattering resonances are the rates of oscillations
and decay of the solution of the wave equation and Figure 6 shows such a solution.
We see the main wave escape and some trapped waves bounce in the well created
by the potential and leak out. Figure 7 shows the values of the solution at one point.
SCATTERING RESONANCES
7
Figure 4.
A simple one dimensional potential with resonances shown in
Figure 5. Same potential is used to see propagation, trapping and tunneling
of a wave in Figure 6.
Figure 5.
Scattering poles of the potential shown in Figure 4. They are
computed very accurately using a Matlab code [BZ].
Figure 6.
A solution of the wave equation ∂2
t u −∂2
xu + V u = 0 where V is
shown in Figure 4. The initial data is localized near 0 and the time variable
t points away from the viewer.
8
MACIEJ ZWORSKI
Roughly speaking if u(t, x) is a solution of the wave equation (∂2
t −∂2
x + V (x))u = 0
with localized initial data then
u(t, x) ∼
X
Im λj>−A
e−iλjtuj(x) + OK(e−tA),
x ∈K ⋐R,
(1.2)
where λj are complex numbers with Im λj < 0. They are independent of the initial
data and are precisely the scattering resonances – see §2.5 for the precise statement.
The expansion (1.2) is formally related to the Breit–Wigner distribution (1.1) via the
Fourier transform – see Figure 3.
Figure 7.
The plot of u(0, t) showing oscillations and decay of the solution
from Figure 6 in the interaction region. The principal decay rate of the wave
is determined by the resonance(s) closest to the real axis. For that we need
to justify the expansion (1.2) – see Theorem 5.
Harmonic inversion methods, the ﬁrst being the celebrated Prony algorithm [Pr95],
can then be used to extract scattering resonances from solutions of the wave equation
(as shown in Figure 7; see for instance [WMS88]). The resulting complex numbers,
that is the resonances for the potential in Figure 4 are shown in Figure 5.
