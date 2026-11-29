---
doc_id: arxiv-2005.12667v1
doc_title: "Circuit Quantum Electrodynamics"
section_id: sec-007-c-3d-resonators
section_title: "C 3D resonators"
section_number: null
pages: 8-9
source_pdf: 2005.12667v1.pdf
source_sha256: abb05ed2a9b721fd
toc_source: outline
doc_brief: "Circuit Quantum Electrodynamics — 80 sections: Circuit Quantum Electrodynamics; Contents; I Introduction"
---
Although their physical origin is not yet fully under-
stood, dielectric losses at interfaces and surfaces are im-
portant limiting factors to the internal quality factor of
coplanar transmission line resonators and lumped element
LC oscillators, see Oliver and Welander (2013) for a re-
view. An approach to mitigate the eﬀect of these losses is
to lower the ratio of the ﬁeld energy stored at interfaces
and surfaces to the energy stored in vacuum. Indeed, it
has been observed that planar resonators with larger fea-
ture sizes (s and w), and hence weaker electric ﬁelds near
the interfaces and surfaces, typically have larger internal
quality factors (Sage et al., 2011).
This approach can be pushed further by using three-
dimensional microwave cavities rather than planar cir-
cuits (Paik et al., 2011). In 3D resonators formed by
a metallic cavity, a larger fraction of the ﬁeld energy is
stored in the vacuum inside the cavity rather than close to
the surface. As a result, the surface participation ratio can
be as small as 10−7 in 3D cavities, in comparison to 10−5
for typical planar geometries (Reagor, 2015). Another
potential advantage is the absence of dielectric substrate.
In practice, however, this does not lead to a major gain in
quality factor since, while coplanar resonators can have
air-substrate participation ratio as large as 0.9, the bulk
loss tangent of sapphire and silicon substrate is signiﬁ-
cantly smaller than that of the interface oxides and does
not appear to be the limiting factor (Wang et al., 2015).
In practice, three-dimensional resonators come in many
diﬀerent shapes and sizes, and can reach higher qual-
ity factors than lumped-element oscillators and 1D res-
onators.
Quality factors has high as 4.2 × 1010 have
been reported at 51 GHz and 0.8 K with Fabry-P´erot
cavities formed by two highly-polished cooper mirrors
coated with niobium (Kuhr et al., 2007). Corresponding
to single microwave photon lifetimes of 130 ms, these
cavities have been used in landmark cavity QED exper-
iments (Haroche and Raimond, 2006). Similar quality
factors have also been achieved with niobium micromaser
cavities at 22 GHz and 0.15 K (Varcoe et al., 2000). In
the context of circuit QED, commonly used geometries
include rectangular (Paik et al., 2011; Rigetti et al., 2012)
and coaxial λ/4 cavities (Reagor et al., 2016). The latter
-5
0
5
TE110
(b)
-5
0
5 (c)
-10
0
10
-5
0
5
TE210
(d)
-10
0
10
-5
0
5
TE220
(e)
10.68 GHz
17.14 GHz
17.47 GHz
TE120
21.88 GHz
λ/4
E
∼1 cm
(a)
Position y (mm) Position y (mm)
Position x (mm)
Position x (mm)
(f)
FIG. 4
(a) Photograph of a 3D rectangular superconduct-
ing cavity showing interior volume of the waveguide enclosure
housing a sapphire chip and transmon qubit, with two symmet-
ric coaxial connectors for coupling signals in and out. Credit:
IBM. (b-e) First four TEmnl modes of a 3D rectangular super-
conducting cavity obtained from COMSOL™. Credit: Dany
Lachance-Quirion. (f) Schematic representation of a coaxial
λ/4 cavity with electric ﬁeld (full line) pointing from the inner
conductor to the sidewalls and evanescent ﬁeld (dashed line)
rapidly decaying from the top of the inner conductor. Adapted
from Reagor et al. (2016).
have important practical advantages in that no current
ﬂows near any seams created in the assembly of the device.
As illustrated in Fig. 4(a) and in close analogy with
the coplanar waveguide resonator, rectangular cavities
are formed by a ﬁnite section of a rectangular waveguide
terminated by two metal walls acting as shorts. This three-
dimensional resonator is thus simply vacuum surrounded
on all sides by metal, typically aluminum to maximize
the internal quality factor or copper if magnetic ﬁeld
tuning of components placed inside the cavity is required.
The metallic walls impose boundary conditions on the
electromagnetic ﬁeld in the cavity, leading to a discrete set
of TE and TM cavity modes of frequency (Pozar, 2012)
ωmnl = c
smπ
a
2
+
nπ
b
2
+
lπ
d
2
,
(17)
labelled by the three integers (l, m, n) and where c is the
speed of light, and a, b and d are the cavity dimensions.
Dimensions of the order of a centimeter lead to resonance
frequencies in the GHz range for the ﬁrst modes. The
TE modes, to which superconducting artiﬁcial atoms cou-
ple, are illustrated in Fig. 4(b-e). Because these modes
are independent, once quantized, the cavity Hamiltonian
again takes the form of Eq. (16) corresponding to a sum of
independent harmonic oscillators. We return to the ques-
tion of quantizing the electromagnetic ﬁeld in arbitrary
geometries in Sec. III.D.
As already mentioned, a major advantage of 3D cav-
ities compared to their 1D or lumped-element analogs
is their high quality factor or, equivalently, long photon
lifetime. A typical internal Q factor for rectangular alu-
minum cavities is 5 × 106, corresponding to a photon
lifetime above 50 µs (Paik et al., 2011). These numbers
are even higher for coaxial cavities where Qint = 7 × 107,
or above a millisecond of photon storage time, has been
reported (Reagor et al., 2016). Moreover, this latter type
of cavity is more robust against imperfections which arise
when integrating 3D resonators with Josephson-junction-
based circuits. Lifetimes up to 2 s have also been reported
in niobium cavities that were initially developed for accel-
erators (Romanenko et al., 2020). At such long photon
lifetimes, microwave cavities are longer-lived quantum
memories than the transmon qubit which we will intro-
duce in the next section. This has led to a new paradigm
for quantum information processing where information
is stored in a cavity with the role of the qubit limited
to providing the essential nonlinearity (Mirrahimi et al.,
2014). We come back to these ideas in Sec. VII.C.
