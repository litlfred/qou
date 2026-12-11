---
doc_id: dyatlov-zworski2019
doc_title: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley"
section_id: sec-002-11-resonances-in-scattering-theory
section_title: "Resonances in scattering theory"
section_number: 1.1
pages: 11-17
source_pdf: dyatlov-zworski2019.pdf
source_sha256: 694d0542c6e2ce66
toc_source: outline
doc_brief: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley — 107 sections: Front matter; PREFACE; Chapter 1. Introductio"
---
1.2 Semiclassical study of resonances
1.3 Some examples
1.4 Overview
1.1. RESONANCES IN SCATTERING THEORY
Scattering resonances are the replacement of discrete spectral data for prob-
lems on non-compact domains. The possibility of escape to inﬁnity means
that in addition to initial energy (the eigenvalue in the compact setting) we
also have a rate of decay. It turns out that this information can be encoded
as a pole of the meromorphic continuation of the resolvent/Green function.
Figure 1.1.
The plot of u(t, 0) showing oscillations and decay of the
solution in the interaction region. The full u(t, x) is shown in Figure 1.2.
11
12
1. RESONANCES IN SCATTERING THEORY
Figure 1.2.
A solution of the wave equation ∂2
t u −∂2
xu + V (x)u = 0
where V is shown in Figure 1.3. The initial data is localized near 0. The
time axis points away from the viewer.
The simplest setting in which this can be seen is given by the operator
P = −∂2
x on the real line, R. The resolvent R0(λ) := (P −λ2)−1 : L2(R) →
L2(R) is a bounded operator for λ /∈R. It is given explicitly as follows:
R0(λ)f(x) =
Z
R
R0(λ, x, y)f(y) dy,
R0(λ, x, y) = i
2λeiλ|x−y|,
Im λ > 0.
For ﬁxed x, y, R0(λ, x, y) continues to a meromorphic function of λ with
one pole at λ = 0. This pole is the scattering resonance of P. Its dynamical
signiﬁcance is most easily seen in the context of the wave equation
(∂2
t −∂2
x)u(t, x) = 0,
u(0, x) = 0,
∂tu(0, x) = f(x),
u(t, x) = 1
2
Z x+t
x−t
f(y) dy.
If f(x) = 0 for |x| > R then
u(t, x) = 1
2
Z
R
f(y) dy
for t > |x| + R.
In terms of R0(λ, x, y) this can be reintepreted as follows:
u(t, x) = −i
Z
R
(Resλ=0 R0(λ, x, y)) f(y) dy,
Resλ=0 R0(λ, x, y) = i
2.
This means that the residue of R0 at the pole describes long time behaviour
(in t) of the wave in compact sets (in x).
1.1. RESONANCES IN SCATTERING THEORY
13
Figure 1.3.
A simple one dimensional potential used to see trapping
and tunneling of the wave in Figures 1.1 and 1.2.
Figure 1.4.
Scattering resonances of the potential shown in Figure 1.3.
They are computed using the code squarepot.m by David Bindel [BZ].
A more interesting mathematical example – studied in detail in Chap-
ter 2 – is given by scattering by a compactly supported potential, V , in
dimension one, see Figure 1.3 for an example. Scattering resonances are the
rates of oscillation and decay of solutions of the wave equation
(1.1.1)
(∂2
t −∂2
x + V (x))u = 0
with localized initial data. Figures 1.1–1.2 show such a solution: we see the
main wave escape and some trapped waves bounce in the well created by the
potential and leak out. Instead of the eigenfunction expansion (which would
hold if x took values in the circle R/Z) we have the resonance expansion
u(t, x) =
X
Im λj>−A
e−iλjtuj(x) + OK(e−tA),
x ∈K ⋐R.
Here scattering resonances λj are complex numbers with Im λj ≤0 which are
independent of the initial data – see Theorem 2.9 for the precise statement.
We clearly see that
14
1. RESONANCES IN SCATTERING THEORY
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
Figure 1.5. The power spectrum on the real line (Fourier transform)
of correlations ρf,g(t) = ⟨U(t)f, g⟩: the blue and black plots show λ 7→
|
R ∞
0
ρf,g(t)e−iλtdt| for two diﬀerent choices of f, g. Here U(t) could be
the propagator of the wave equation (1.1.1), or it could be for instance
the pullback by an Anosov ﬂow – see [Zw17, Chapter 4]. Resonances
are the poles of the meromorphic continuation of the power spectrum
to the complex plane and this ﬁgure shows a schematic correspondence
between resonances and the power spectrum: Re λj corresponds to the
location of a peak in the power spectrum and Im λj to its width.
Re λj = rate of oscillation,
−Im λj = rate of decay.
The terms uj(x) are calculated using the residues of the meromorphic con-
tinuation of RV (λ) = (P −λ2)−1, P := −∂2
x + V (x), just as we saw above
in the case of V ≡0. To explain why meromorphic continuation appears we
use the power spectrum which is the Fourier transform of u in time:
bu(λ, x) :=
Z ∞
0
eiλtu(t, x) dt,
Im λ > 0.
The resonance expansion implies that for all A
bu(λ, x) −i
X
Im λj>−A
uj(x)
λ −λj
extends holomorphically to {Im λ > −A}.
Thus bu(λ, x) extends meromorphically to λ ∈C with poles at λj. Writing
bu(λ, x) in terms of f and the scattering resolvent RV (λ) we obtain the
1.1. RESONANCES IN SCATTERING THEORY
15
deﬁnition of resonances used in this book:
resonances = poles of the scattering resolvent.
Harmonic inversion methods, the ﬁrst being the celebrated Prony algo-
rithm [Pr95], can then be used to extract scattering resonances (see for
instance [WMS88]) from the power spectrum bu(λ, x) for λ real. See Fig-
ures 1.4 and 1.5.
Although this book is intended for a mathematical audience and it con-
centrates on rigorous presentation, physical motivation plays an essential
role in the study of scattering resonances. Even when, as for instance in
scattering on the modular surface, the questions have purely mathematical
context, the origins lie in physics and it is easiest to relate them in the
setting of quantum mechanics.
In quantum mechanics a particle is described by a wave function ψ which
is normalized in L2, ∥ψ∥L2 = 1. The probability of ﬁnding the particle in a
region Ωis given by the integral of |ψ(x)|2 over Ω. If ψ = ψk is an eigenstate
of a quantum Hamiltonian P (here k is a quantum number or the index of
the discrete spectrum), the time evolved state is given by
(1.1.2)
ψk(t) := e−itP ψk = e−itEkψk
where
Pψk = Ekψk.
In particular the probability density does not change when the state is prop-
agated.
An example could be given by the Bloch electron in a quantum corral
shown in Figures 1.6 and 1.9. The graphs in these ﬁgures picture the de-
rivative of the density of states as a function of the voltage (which for us is
the energy E), which measures the response of the quantum system when
excited at energy E.
However the same ﬁgures also show that the measured states have non-
zero “widths” – the peak is not a delta function at Ek – and hence can be
more accurately modeled by resonances. The following standard argument of
the physics literature explains the meaning of the real and imaginary parts:
the time evolution of a pure resonant state corresponding to a resonance
λ2
k = Ek −iΓk/2 is given by the following modiﬁcation of (1.1.2)
ψk(t) = e−itEk−tΓk/2ψk.
Thus the probability of survival beyond time t is p(t) = |ψk(t)|2/|ψk(0)|2 =
e−Γkt. This explains why the convention for the imaginary part of a reso-
nance is Γk/2. Here we neglected the issue that ψk /∈L2 which is remedied
by taking the probabilities over a bounded interaction region. In the energy
16
1. RESONANCES IN SCATTERING THEORY
Figure 1.6. Experimental set-up and data in a scanning tunneling mi-
croscope experiment by Crommie et al [CLE93] from IBM’s Almaden
Research Center. The ﬁgure on the left shows a quantum corral formed
by 48 iron atoms on a copper Cu(111) surface. The plot on the right
shows measurements of dI/dV (I being the current) as functions of volt-
age V from diﬀerent positions of the microscope tip: outside the corral
(open terrace), the center and oﬀcenter. The peaks show resonances –
see Figure 1.5 for a schematic representation and Figure 2.6 for a simple
mathematical example. The new states visible with an oﬀ-center mea-
surement are shown with arrows.
representation the wave function is given by the Fourier transform in time
ϕk(E) :=
1
√
2π
Z ∞
0
eitEψk(t) dt
=
1
√
2πi
ψk
Ek −iΓk/2 −E ,
which means that the probability density of the time evolved resonant state
ψk(t) at energy E is proportional to the square of the absolute value of the
right hand side. Consequently this probability density is
(1.1.3)
1
2π
Γk
(E −Ek)2 + (Γk/2)2 dE,
and this Lorentzian is the famous Breit–Wigner distribution. To see how this
vague discussion works out mathematically see Theorem 2.20 and references
in §§3.13, 7.6.
In practice there are many deviations from the simple formula (1.1.3),
especially at high energies and in the presence of overlapping resonances. In
Figures 1.6 and 1.9 we see clear Lorentzian peaks and individual resonances
