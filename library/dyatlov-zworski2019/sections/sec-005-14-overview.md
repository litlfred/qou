---
doc_id: dyatlov-zworski2019
doc_title: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley"
section_id: sec-005-14-overview
section_title: "Overview"
section_number: 1.4
pages: 23-29
source_pdf: dyatlov-zworski2019.pdf
source_sha256: 694d0542c6e2ce66
toc_source: outline
doc_brief: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley — 107 sections: Front matter; PREFACE; Chapter 1. Introductio"
---
23
The general mathematical mechanism of trapping producing long living res-
onances is described in §7.3.
Figure 1.11 shows an experimental set-up for microwave cavities used
to study scattering resonances for chaotic systems. Density of resonances
was investigated in this setting in [P∗12] and that is related to semiclassi-
cal upper bounds in §§3.4,4.3,7.2. In [B∗13] dependence of resonance free
strips on dynamical quantities was conﬁrmed experimentally and Chapter 6
contains related mathematical results and references.
Figure 1.12 shows a MEMS (the acronym for the microelectromechanical
systems) resonator. The numerical calculations in that case are based on the
complex scaling technique, presented in §4.5, adapted to the ﬁnite element
methods, and known as the method of perfectly matched layers [Be94].
Figure 1.13 shows the proﬁle of gravitational waves recently detected
by the Laser Interferometer Gravitational-Wave Observatory (LIGO) and
originating from a binary black hole merger.
Resonances for such waves
are known by the name of quasi-normal modes in physics literature and
are the characteristic frequencies of the waves emitted during the ringdown
phase of the merger, when the resulting single black hole settles down to its
stationary state – see for instance [KS99],[Dy12],[DZ13] and §§5.7,6.3.
A survey [Zw17] presents recent mathematical results motivated by
other physical phenomena such as quantum corrals [BZH10],[Ga19], [GS15],
Helmholtz resonators [DGM18] (see also Figure 1.10), or dielectric cavities
(see [CW15] for a physics survey and [NS08] for some theoretical results).
There are many topics which still await mathematical treatment and one
example is long wavelength scattering (opposite to semiclassical or short
wavelength scattering discussed in Part 3 of the book). For instance, for
two closely placed scatterers, narrow proximity resonances (small imaginary
part) develop from broader resonances (large imaginary part) of the indi-
vidual scatterers – see Heller [He96]. Narrower resonances due to trapping
introduced by two scatterers occur in semiclassical regime (see §§6.6 and 7.3)
but the mechanism described in [He96] is diﬀerent.
1.4. OVERVIEW
To make the presentation more accessible we restrict ourselves to the sim-
plest setting in which the theory is physically and mathematically relevant:
compactly supported perturbations in odd dimensions. Many results, espe-
cially the ones based on complex scaling, are valid in all dimensions and for
suitable non-compact perturbations but for the clarity of presentation we
only provide pointers to the literature. The hope is that once the ideas are
grasped in the technically less challenging setting the references will become
24
1. OVERVIEW
PML region
Wafer (unmodeled)
Electrode
Resonating disk
Figure 1.12.
On top: a schematic representation of a MEMS (mi-
croelectromechanical systems) device: a disk attached by a stem to an
absorbing plate. Below, a computed resonant mode for this device: the
top is colored by the amount of displacement in the radial direction,
and the bottom is colored by the amount of displacement in the vertical
direction. The computation was done using the complex scaling/PML
(perfectly matched layer) methods by Bindel–Govindjee [BG05]. As ex-
plained there, for the resonance state shown in the ﬁgure, the coupling
between the radial and vertical displacements gives this state a large
imaginary part – in other words a signiﬁcant loss in oscillations.
accessible. In the case of scattering on asymptotically hyperbolic manifolds
(Chapter 5) we present a general theory as there are few advantages in
restricting our attention to the hyperbolic space alone.
We now present brief descriptions of the content of the chapters.
Chapter 2: We cover basic theory of resonances in dimension one. Many
fundamental concepts such as outgoing solutions, meromorphic continua-
tion of the resolvent, the relation of resonances to the scattering matrix,
1.4. OVERVIEW
25
Figure 1.13. Left: an aerial view of the LIGO laboratory in Livingston,
Louisiana, US. Right: the gravitational wave signal observed on Sep-
tember 14, 2015 simultaneously by LIGO Livingston (blue) and LIGO
Hanford (red); see [A∗16],[V*14].
The ringdown oscillations of the
kind shown in Figure 1.1 and connected to quasi-normal modes (which
is what scattering resonances are called in general relativity) have not
been observed yet. What is shown here are oscillations due to a much
stonger eﬀect of black hole merger.
trace formulas, and resonance expansions of waves, appear later in more
complicated settings.
Chapter 3: Here the theory of scattering by compactly supported poten-
tials in odd dimensions is presented in detail. This chapter can be used
as the introduction to the study of more general settings (for instance, in
the theory of zero resonances) and to the open problems in scattering by
compactly supported potentials.
Chapter 4: This chapter is devoted to black box scattering which allows
a uniﬁed treatment of many diﬀerent operators ranging from Laplacians
on surfaces with constant curvature cusp ends to obstacle scattering in the
Euclidean space.
Chapter 5: One of the recent advances in geometric scattering is Vasy’s ap-
proach to meromorphic continuation of resolvents for (even) asymptotically
hyperbolic manifolds. The method was motivated by the study of scattering
for black holes and that connection is also explained.
Chapter 6: Resonance free regions have been investigated in mathemati-
cal scattering theory since the seminal work of Lax–Phillips and Va˘ınberg
(see §4.6). Semiclassical scattering with its connection to classical/quantum
correspondence is the natural setting for investigating resonance free regions.
Chapter 7: This last chapter is concerned with resonances generated by
strong trapping phenomena such as the presence of barriers or singularities of
E 7→
R
V (x)≥E dx. We conclude with expansions of waves for strong trapping.
26
1. OVERVIEW
Appendices: We present notational conventions and references to basis
techniques. Proofs of various results which are crucial in the text (such as
Fredholm theory or propagation of singularities in the semiclassical setting)
are presented in detail.
Acknowledgments for Figures:
• Figure 1.6 comes from [CLE93] and is reprinted with permission
from The American Association for the Advancement of Science.
The authors are grateful to Mike Crommie for allowing us to use
this ﬁgure.
• Figure 1.9 comes from [M∗08] and is reprinted with permission
from The American Association for the Advancement of Science.
The authors are grateful to Hari Manoharan for oﬀering us this
ﬁgure as an illustration of quantum resonances in a complex STM
setting.
• Figure 1.10 comes from https://ejheller.jalbum.net and we
are grateful to Eric Heller for the permission to include it here.
• Figure 1.11 was provided to us by Ulrich Kuhl and represents an ex-
perimental set-up at his lab http://lpmc.unice.fr/Kuhl-Ulrich.
html. We are grateful to him and to Hans-J¨urgen St¨ockmann for
giving us access to their microwave experiments [B∗13],[P∗12].
• Figure 1.12 is an original ﬁgure produced by David Bindel. The
authors are grateful to him for providing the ﬁgure and the cap-
tion explaining the connection to [BG05]. We are also grateful to
Sanjay Govindjee for discussions related to [BG05].
• Figure 1.13 comes from [V*14] and made use of ﬁgures obtained
from the LIGO Open Science Center https://losc.ligo.org, a
service of LIGO Laboratory, the LIGO Scientiﬁc Collaboration and
the Virgo Collaboration. LIGO is funded by the U.S. National Sci-
ence Foundation. Virgo is funded by the French Centre National de
Recherche Scientiﬁque (CNRS), the Italian Istituto Nazionale della
Fisica Nucleare (INFN) and the Dutch Nikhef, with contributions
by Polish and Hungarian institutes.
1.4. OVERVIEW
27
Dependence graph of sections
2.1
2.2
2.3
2.4
2.5
2.6
2.7
2.8
3.1
3.2
3.3
3.4
3.5
3.6
3.7
3.8
3.9
3.10
3.11
3.12
4.1
4.2
4.3
4.4
4.6
4.5
5.1
5.2
5.3
5.4
5.5
5.6
5.7
6.1
6.2
6.3
6.4
6.5
7.1
7.2
7.3
7.4
7.5
Appendix B
2.4
3.4
4.3
Appendix C
2.2
2.7
4.2
5.6
Appendix D
2.5
3.4
4.3
7.3
Appendix E
3.9
5.5
6.2
6.4
7.1
Part 1
