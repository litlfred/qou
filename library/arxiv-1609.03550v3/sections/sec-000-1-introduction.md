---
doc_id: arxiv-1609.03550v3
doc_title: "MATHEMATICAL STUDY OF SCATTERING RESONANCES"
section_id: sec-000-1-introduction
section_title: "Introduction"
section_number: 1
pages: 2-4
source_pdf: 1609.03550v3.pdf
source_sha256: d9b63faf88f4c84d
toc_source: outline
doc_brief: "MATHEMATICAL STUDY OF SCATTERING RESONANCES — 25 sections: Front matter; Introduction; Motivation from quantum mechanics"
---
Scattering resonances appear in many branches of mathematics, physics and en-
gineering. They generalize eigenvalues or bound states to systems in which energy
can scatter to inﬁnity. A typical state has then a rate of oscillation (just as a bound
state does) and a rate of decay. Although this notion is intrinsically dynamical, an
elegant mathematical formulation comes from considering meromorphic continuations
of Green’s functions or scattering matrices. The poles of these meromorphic contin-
uations capture the physical information by identifying the rate of oscillations with
the real part of a pole and the rate of decay with its imaginary part. The resonant
state, which is the corresponding wave function, then appears in the residue of the
SCATTERING RESONANCES
3
meromorphically continued operator. An example from pure mathematics is given by
the zeros of the Riemann zeta function: they are the resonances of the Laplacian on
the modular surface. The Riemann hypothesis then states that the decay rates for the
modular surface are all either 0 or 1
4. A standard example from physics is given by
shape resonances created when the interaction region is separated from free space by
a potential barrier. The decay rate is then exponentially small in a way depending on
the width of the barrier.
In this article we survey some foundational and some recent aspects of the subject
selected using the perspective and experience of the author. Proofs of many results
can be found in the monograph written in collaboration with Semyon Dyatlov [DZ] to
which we provide frequent references.
What we call scattering resonances appear under diﬀerent names in diﬀerent ﬁelds:
in quantum scattering theory they are called quantum resonances or resonance poles.
In obstacle scattering, or more generally wave scattering, they go by scattering poles. In
general relativity the corresponding complex modes of gravitational waves are known
as quasi-normal modes. The closely related poles of power spectra of correlations in
chaotic dynamics are called Pollicott–Ruelle resonances. We will discuss mathematical
results related to each of these settings stressing unifying features.
The survey is organized as follows:
• in the introduction we provide a basic physical motivation from quantum me-
chanics, discuss the case of the wave equation in one dimension, intuitions be-
hind semiclassical study of resonances and some examples from modern science
and engineering;
• in §2 we present scattering by bounded compactly supported potentials in three
dimensions and prove meromorphic continuation of the resolvent (Green func-
tion), an upper bound on the counting function, existence of resonance free
regions and expansions of waves; we also explain the method of complex scal-
ing in the elementary setting of one dimension; ﬁnally we discuss recent progress
and open problems in potential scattering;
• we devote §3 to a survey of recent results organized around topics introduced in
the special setting of §2: meromorphic continuation for asymptotically hyper-
bolic spaces, fractal upper bounds in physical and geometric settings, resonance
free strips in chaotic scattering and resonance expansions; we also provide some
references to recent progress in some of the topics not covered in this survey;
• §4 surveys the use of microlocal/scattering theory methods in the study of
chaotic dynamical systems. Their introduction by Faure–Sj¨ostrand [FS11] and
Tsujii [Ts12] led to rapid progress which included a microlocal proof of Smale’s
conjecture about dynamical zeta functions [DZ16a], ﬁrst proved shortly before
4
MACIEJ ZWORSKI
by Giulietti–Liverani–Pollicott [GLP13].
We review this and other results,
again related to upper bounds, resonance free strips and resonances expansions.
Figure 2. The experimental set-up for the study of the fractal Weyl law
[P∗12] and of the distribution of resonance widths [B∗13]. On the left panel
below the resonances for the aspect ration 5.5 in the complex k-plane are
shown as well as the distribution of the imaginary parts of k in the right
panel. The orange clouds correspond to all resonances resulting in a good
reconstruction as well as the orange histogram. Note that many orange dots
might overlay each other. Blue triangles and blue dashed-dotted histogram
describe the set belonging to the best reconstruction. Black crosses are the
numerically calculated poles and the solid black histogram the corresponding
distribution. The dotted red line in the right panel is P(1/2) , the red dashed
line half of the classical decay rate P(1)/2.
Here P(s) is the topological
pressure associated to the unstable Jacobian.
